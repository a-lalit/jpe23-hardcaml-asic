open Hardcaml
open Signal

let reg_spec_active_low ~clock ~rst_n ?reset_to () =
  let base = Reg_spec.create ~clock ~reset:rst_n () in
  let s = Reg_spec.override base ~reset_edge:Falling in
  match reset_to with
  | None -> s
  | Some v -> Reg_spec.override s ~reset_to:v
;;

let hex_const ~width hex =
  of_constant (Constant.of_hex_string ~signedness:Unsigned ~width hex)
;;

module I = struct
  type 'a t =
    { clk : 'a
    ; rst_n : 'a
    ; crc_init : 'a
    ; crc_step : 'a
    ; stuff_step : 'a
    ; bit_in : 'a
    ; stuff_en : 'a
    ; stuff_clr : 'a
    ; crc_width : 'a [@bits 2]
    ; poly : 'a [@bits 32]
    ; seed : 'a [@bits 32]
    }
  [@@deriving sexp_of, hardcaml]
end

module O = struct
  type 'a t =
    { crc_val : 'a [@bits 32]
    ; stuff_hit : 'a
    }
  [@@deriving sexp_of, hardcaml]
end

let create _scope (i : _ I.t) =
  let spec_crc =
    reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n ~reset_to:(ones 32) ()
  in
  let spec_zero = reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in

  let crc_val = Always.Variable.reg ~width:32 spec_crc in
  let ones_cnt = Always.Variable.reg ~width:3 spec_zero in

  let stuff_hit = i.stuff_en &: (ones_cnt.value ==:. 6) in

  let crc_mask =
    mux i.crc_width
      [ hex_const ~width:32 "FFFFFFFF"
      ; hex_const ~width:32 "0000FFFF"
      ; hex_const ~width:32 "0000001F"
      ; hex_const ~width:32 "FFFFFFFF"
      ]
  in

  let masked_crc = crc_val.value &: crc_mask in
  let masked_poly = i.poly &: crc_mask in
  let feedback = lsb masked_crc ^: i.bit_in in
  let shifted = gnd @: select masked_crc 31 1 in
  let next_crc =
    mux2 feedback ((shifted ^: masked_poly) &: crc_mask) shifted
  in

  Always.(
    compile
      [ if_ i.crc_init
          [ crc_val <-- (i.seed &: crc_mask) ]
          [ when_ (i.crc_step &: ~:stuff_hit) [ crc_val <-- next_crc ] ]
      ; if_ (i.stuff_clr |: i.crc_init)
          [ ones_cnt <--. 0 ]
          [ when_ i.stuff_step
              [ if_ stuff_hit
                  [ ones_cnt <--. 0 ]
                  [ if_ i.bit_in
                      [ ones_cnt <-- (ones_cnt.value +:. 1) ]
                      [ ones_cnt <--. 0 ]
                  ]
              ]
          ]
      ]);

  { O.crc_val = crc_val.value; stuff_hit }
;;

let hierarchical scope =
  let module Scoped = Hierarchy.In_scope (I) (O) in
  Scoped.hierarchical ~scope ~name:"jpe_crc" create
;;
