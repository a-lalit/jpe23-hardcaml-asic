open Base
open Hardcaml
open Jpe23_lib

module Top_asic = Tt_um_jpe23.Make (Jpe_sram.Ihp_hard_macro)
module Circuit_top = Circuit.With_interface (Tt_um_jpe23.I) (Tt_um_jpe23.O)

let () =
  let out_path =
    match Sys.get_argv () with
    | [| _; p |] -> p
    | _ -> "../repo/src_hardcaml/tt_um_jpe23_hardcaml.v"
  in
  let scope = Scope.create ~flatten_design:false () in
  let circuit =
    Circuit_top.create_exn
      ~config:Circuit.Config.default
      ~name:"tt_um_jpe23"
      (Top_asic.create scope)
  in
  Rtl.output
    ~output_mode:(To_file out_path)
    ~database:(Scope.circuit_database scope)
    Verilog
    circuit;
  Stdio.printf "Generated Hardcaml Verilog RTL -> %s\n" out_path
;;
