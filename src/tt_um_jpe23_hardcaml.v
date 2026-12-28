/* verilator lint_off COMBDLY */
/* verilator lint_off UNUSEDSIGNAL */
/* verilator lint_off DECLFILENAME */
/* verilator lint_off PINCONNECTEMPTY */
module jpe_crc (
    seed,
    poly,
    crc_width,
    rst_n,
    clk,
    bit_in,
    stuff_step,
    stuff_clr,
    stuff_en,
    crc_step,
    crc_init,
    crc_val,
    stuff_hit
);

    input [31:0] seed;
    input [31:0] poly;
    input [1:0] crc_width;
    input rst_n;
    input clk;
    input bit_in;
    input stuff_step;
    input stuff_clr;
    input stuff_en;
    input crc_step;
    input crc_init;
    output [31:0] crc_val;
    output stuff_hit;

    /* signal declarations */
    wire [31:0] _47 = 32'b00000000000000000000000000000000;
    wire [31:0] _46 = 32'b11111111111111111111111111111111;
    wire [31:0] _3;
    wire [31:0] _65;
    wire [31:0] _5;
    wire [31:0] _60;
    wire [31:0] _61;
    wire [31:0] _62;
    wire [30:0] _58;
    wire gnd = 1'b0;
    wire [31:0] _59;
    wire [31:0] _52 = 32'b11111111111111111111111111111111;
    wire [31:0] _51 = 32'b00000000000000000000000000011111;
    wire [31:0] _50 = 32'b00000000000000001111111111111111;
    wire [31:0] _49 = 32'b11111111111111111111111111111111;
    wire [1:0] _7;
    reg [31:0] _53;
    wire [31:0] _54;
    wire _55;
    wire _56;
    wire [31:0] _63;
    wire [2:0] _31 = 3'b110;
    wire vdd = 1'b1;
    wire [2:0] _28 = 3'b000;
    wire [2:0] _27 = 3'b000;
    wire _9;
    wire _11;
    wire [2:0] _42 = 3'b000;
    wire [2:0] _39 = 3'b000;
    wire [2:0] _36 = 3'b001;
    wire [2:0] _37;
    wire [2:0] _35 = 3'b000;
    wire _13;
    wire [2:0] _38;
    wire [2:0] _40;
    wire _15;
    wire [2:0] _41;
    wire _17;
    wire _34;
    wire [2:0] _43;
    wire [2:0] _18;
    reg [2:0] _30;
    wire _32;
    wire _20;
    wire _33;
    wire _44;
    wire _22;
    wire _45;
    wire [31:0] _64;
    wire _24;
    wire [31:0] _66;
    wire [31:0] _25;
    reg [31:0] _48;

    /* logic */
    assign _3 = seed;
    assign _65 = _3 & _53;
    assign _5 = poly;
    assign _60 = _5 & _53;
    assign _61 = _59 ^ _60;
    assign _62 = _61 & _53;
    assign _58 = _54[31:1];
    assign _59 = { gnd, _58 };
    assign _7 = crc_width;
    always @* begin
        case (_7)
        0: _53 <= _49;
        1: _53 <= _50;
        2: _53 <= _51;
        default: _53 <= _52;
        endcase
    end
    assign _54 = _48 & _53;
    assign _55 = _54[0:0];
    assign _56 = _55 ^ _13;
    assign _63 = _56 ? _62 : _59;
    assign _9 = rst_n;
    assign _11 = clk;
    assign _37 = _30 + _36;
    assign _13 = bit_in;
    assign _38 = _13 ? _37 : _35;
    assign _40 = _33 ? _39 : _38;
    assign _15 = stuff_step;
    assign _41 = _15 ? _40 : _30;
    assign _17 = stuff_clr;
    assign _34 = _17 | _24;
    assign _43 = _34 ? _42 : _41;
    assign _18 = _43;
    always @(posedge _11 or negedge _9) begin
        if (_9 == 0)
            _30 <= _27;
        else
            _30 <= _18;
    end
    assign _32 = _30 == _31;
    assign _20 = stuff_en;
    assign _33 = _20 & _32;
    assign _44 = ~ _33;
    assign _22 = crc_step;
    assign _45 = _22 & _44;
    assign _64 = _45 ? _63 : _48;
    assign _24 = crc_init;
    assign _66 = _24 ? _65 : _64;
    assign _25 = _66;
    always @(posedge _11 or negedge _9) begin
        if (_9 == 0)
            _48 <= _46;
        else
            _48 <= _25;
    end

    /* aliases */

    /* output assignments */
    assign crc_val = _48;
    assign stuff_hit = _33;

endmodule
module jpe_pee (
    clkdiv_inc,
    bus_collision,
    rx_hist_pair,
    tx_fifo_dout,
    mbox_in,
    crc_seed,
    crc_poly,
    tx_fifo_empty,
    rx_fifo_full,
    se0_detect,
    rst_n,
    clk,
    pins_in,
    sram_dout,
    cfg_reg,
    soft_rst,
    run_en,
    sram_ren,
    sram_addr,
    pins_out,
    pins_oe,
    tx_fifo_pop,
    rx_fifo_din,
    rx_fifo_push,
    mbox_out,
    irq_out,
    stack_ovf,
    pc_dbg
);

    input [15:0] clkdiv_inc;
    input bus_collision;
    input [1:0] rx_hist_pair;
    input [7:0] tx_fifo_dout;
    input [7:0] mbox_in;
    input [31:0] crc_seed;
    input [31:0] crc_poly;
    input tx_fifo_empty;
    input rx_fifo_full;
    input se0_detect;
    input rst_n;
    input clk;
    input [7:0] pins_in;
    input [15:0] sram_dout;
    input [15:0] cfg_reg;
    input soft_rst;
    input run_en;
    output sram_ren;
    output [8:0] sram_addr;
    output [5:0] pins_out;
    output [1:0] pins_oe;
    output tx_fifo_pop;
    output [7:0] rx_fifo_din;
    output rx_fifo_push;
    output [7:0] mbox_out;
    output irq_out;
    output stack_ovf;
    output [8:0] pc_dbg;

    /* signal declarations */
    wire _177 = 1'b0;
    wire _176 = 1'b0;
    wire _214 = 1'b0;
    wire _206 = 1'b1;
    wire _207;
    wire _208;
    wire _175;
    wire _209;
    wire _210;
    wire _211;
    wire _212;
    wire _213;
    wire _215;
    wire _2;
    reg _178;
    wire _219 = 1'b0;
    wire _218 = 1'b0;
    wire _231 = 1'b0;
    wire _224;
    wire [2:0] _222 = 3'b100;
    wire _223;
    wire _225;
    wire _217;
    wire _226;
    wire _227;
    wire _228;
    wire _229;
    wire _230;
    wire _232;
    wire _4;
    reg _220;
    wire [7:0] _236 = 8'b00000000;
    wire [7:0] _235 = 8'b00000000;
    wire [2:0] _240 = 3'b001;
    wire [2:0] _239;
    wire _241;
    wire [7:0] _245;
    wire [7:0] _246;
    wire _234;
    wire [7:0] _247;
    wire [7:0] _248;
    wire [7:0] _249;
    wire [7:0] _250;
    wire [7:0] _251;
    wire [7:0] _252;
    wire [7:0] _6;
    reg [7:0] _237;
    wire _272;
    wire [2:0] _269 = 3'b000;
    wire [2:0] _268;
    wire _270;
    wire _265;
    wire _266;
    wire [2:0] _262 = 3'b100;
    wire _263;
    wire _264;
    wire _267;
    wire _271;
    wire _273;
    wire _283;
    wire [2:0] _280 = 3'b000;
    wire [2:0] _279;
    wire _281;
    wire _277;
    wire [2:0] _274 = 3'b100;
    wire _275;
    wire _276;
    wire _278;
    wire _282;
    wire _284;
    wire [1:0] _361 = 2'b00;
    wire [1:0] _359 = 2'b11;
    wire _289 = 1'b0;
    wire _288 = 1'b0;
    wire _326 = 1'b0;
    wire _318 = 1'b1;
    wire _319;
    wire _316;
    wire [2:0] _307 = 3'b001;
    wire _308;
    wire _317;
    wire _306;
    wire _320;
    wire _300 = 1'b1;
    wire _301;
    wire _296;
    wire _297;
    wire _294;
    wire _298;
    wire _292;
    wire _302;
    wire _287;
    wire _303;
    wire _286;
    wire _321;
    wire _322;
    wire _323;
    wire _324;
    wire _325;
    wire _327;
    wire _11;
    reg _290;
    wire _331 = 1'b0;
    wire _330 = 1'b0;
    wire _352 = 1'b0;
    wire _344 = 1'b1;
    wire _345;
    wire _343;
    wire _346;
    wire _339 = 1'b1;
    wire _340;
    wire _336;
    wire _335;
    wire _295;
    wire _337;
    wire [2:0] _293 = 3'b001;
    wire _334;
    wire _338;
    wire _333;
    wire _341;
    wire _329;
    wire _342;
    wire _328;
    wire _347;
    wire _348;
    wire _349;
    wire _350;
    wire _351;
    wire _353;
    wire _12;
    reg _332;
    wire [1:0] _358;
    wire [1:0] _360;
    wire _354;
    wire [1:0] _362;
    wire [3:0] _646;
    wire [1:0] _645 = 2'b00;
    wire [5:0] _647;
    wire _366 = 1'b0;
    wire _365 = 1'b0;
    wire _463 = 1'b0;
    wire _383;
    wire _381;
    wire _379;
    wire _378;
    wire _380;
    wire _376;
    wire _382;
    wire _374;
    wire _384;
    wire _372;
    wire _457;
    wire _369;
    wire _368;
    wire _370;
    wire _364;
    wire _371;
    wire _363;
    wire _458;
    wire _459;
    wire _460;
    wire _461;
    wire _462;
    wire _464;
    wire _14;
    reg _367;
    wire _471 = 1'b0;
    wire _470 = 1'b0;
    wire _506 = 1'b0;
    wire _499;
    wire _497;
    wire _495;
    wire _494;
    wire _496;
    wire _493;
    wire _498;
    wire _492;
    wire _500;
    wire _489;
    wire _488;
    wire _490;
    wire _485;
    wire _483;
    wire _481;
    wire _479;
    wire _482;
    wire _477;
    wire _484;
    wire [1:0] _474 = 2'b01;
    wire _475;
    wire _486;
    wire _487;
    wire _466;
    wire _491;
    wire _465;
    wire _501;
    wire _502;
    wire _503;
    wire _504;
    wire _505;
    wire _507;
    wire _15;
    reg _472;
    wire _511 = 1'b0;
    wire _510 = 1'b0;
    wire _538 = 1'b0;
    wire _531;
    wire _529;
    wire _527;
    wire _526;
    wire _528;
    wire _525;
    wire _530;
    wire _524;
    wire _532;
    wire _521;
    wire _520;
    wire _522;
    wire _517;
    wire _515;
    wire _514;
    wire _516;
    wire [1:0] _476 = 2'b10;
    wire _513;
    wire _518;
    wire _519;
    wire _509;
    wire _523;
    wire _508;
    wire _533;
    wire _534;
    wire _535;
    wire _536;
    wire _537;
    wire _539;
    wire _16;
    reg _512;
    wire _543 = 1'b0;
    wire _542 = 1'b0;
    wire _567 = 1'b0;
    wire _560;
    wire _558;
    wire _556;
    wire _555;
    wire _557;
    wire _554;
    wire _559;
    wire _553;
    wire _561;
    wire _550;
    wire _549;
    wire _551;
    wire _546;
    wire [1:0] _478 = 2'b11;
    wire _545;
    wire _547;
    wire [2:0] _467 = 3'b000;
    wire _468;
    wire _469;
    wire _548;
    wire _541;
    wire _552;
    wire _540;
    wire _562;
    wire _563;
    wire _564;
    wire _565;
    wire _566;
    wire _568;
    wire _17;
    reg _544;
    wire _572 = 1'b0;
    wire _571 = 1'b0;
    wire _606 = 1'b0;
    wire _599;
    wire _597;
    wire _595;
    wire _593;
    wire _592;
    wire _594;
    wire _591;
    wire _596;
    wire _590;
    wire _598;
    wire _589;
    wire _600;
    wire _584 = 1'b0;
    wire _583;
    wire _585;
    wire _579;
    wire _586;
    wire _577;
    wire _576;
    wire _578;
    wire _574;
    wire _587;
    wire _570;
    wire _588;
    wire _569;
    wire _601;
    wire _602;
    wire _603;
    wire _604;
    wire _605;
    wire _607;
    wire _18;
    reg _573;
    wire _611 = 1'b0;
    wire _610 = 1'b0;
    wire _642 = 1'b0;
    wire _453;
    wire _454;
    wire _455;
    wire _385;
    wire _456;
    wire _634;
    wire _635;
    wire _632;
    wire _630;
    wire _628;
    wire [2:0] _377 = 3'b111;
    wire _627;
    wire _629;
    wire [2:0] _375 = 3'b110;
    wire _626;
    wire _631;
    wire [2:0] _373 = 3'b101;
    wire _625;
    wire _633;
    wire [2:0] _305 = 3'b000;
    wire _624;
    wire _636;
    wire _619 = 1'b0;
    wire _617;
    wire _618;
    wire [4:0] _581 = 5'b00000;
    wire [4:0] _580;
    wire _582;
    wire _620;
    wire _621;
    wire _615;
    wire [2:0] _575 = 3'b101;
    wire _614;
    wire _616;
    wire [2:0] _291 = 3'b000;
    wire _613;
    wire _622;
    wire _609;
    wire _623;
    wire _608;
    wire _637;
    wire _638;
    wire _639;
    wire _640;
    wire _641;
    wire _643;
    wire _19;
    reg _612;
    wire [5:0] _644;
    wire _356;
    wire _299;
    wire _355;
    wire _357;
    wire [5:0] _648;
    wire [8:0] _74 = 9'b000000000;
    wire [8:0] _73 = 9'b000000000;
    wire [8:0] _722 = 9'b000000000;
    wire [8:0] _717 = 9'b000000001;
    wire [8:0] _718;
    wire [8:0] _712;
    wire [8:0] _713;
    wire [8:0] _714;
    wire [8:0] _709;
    wire _708;
    wire [8:0] _710;
    wire [8:0] _655 = 9'b000000000;
    wire [8:0] _654 = 9'b000000000;
    wire [8:0] _678;
    wire [8:0] _679;
    wire [8:0] _680;
    wire [8:0] _651 = 9'b000000000;
    wire [8:0] _650 = 9'b000000000;
    wire [8:0] _657;
    wire [8:0] _658;
    wire [8:0] _659;
    wire _649;
    wire [8:0] _660;
    wire [8:0] _661;
    wire [8:0] _662;
    wire [8:0] _663;
    wire [8:0] _664;
    wire [8:0] _665;
    wire [8:0] _21;
    reg [8:0] _652;
    wire [8:0] _675;
    wire _671;
    wire [8:0] _676;
    wire _668;
    wire [8:0] _677;
    wire _666;
    wire [8:0] _681;
    wire [8:0] _682;
    wire [8:0] _683;
    wire [8:0] _684;
    wire [8:0] _685;
    wire [8:0] _686;
    wire [8:0] _22;
    reg [8:0] _656;
    wire [8:0] _704;
    wire _703;
    wire [8:0] _705;
    wire [8:0] _700 = 9'b000000001;
    wire [8:0] _701;
    wire _699;
    wire [8:0] _702;
    wire _689;
    wire [8:0] _706;
    wire _688;
    wire [8:0] _711;
    wire _687;
    wire [8:0] _715;
    wire [8:0] _716;
    wire [8:0] _719;
    wire [8:0] _720;
    wire [8:0] _721;
    wire [8:0] _723;
    wire [8:0] _23;
    reg [8:0] _76;
    wire _1082;
    wire [2:0] _254 = 3'b000;
    wire [2:0] _88 = 3'b000;
    wire [2:0] _87 = 3'b000;
    wire [2:0] _1078 = 3'b000;
    wire [2:0] _1074 = 3'b001;
    wire [2:0] _1075;
    wire [2:0] _1070 = 3'b000;
    wire [2:0] _1068 = 3'b000;
    wire _1066;
    wire [1:0] _1065 = 2'b00;
    wire [2:0] _1067;
    wire [1:0] _1063;
    wire [2:0] _1064;
    wire [2:0] _480;
    wire [1:0] _473;
    reg [2:0] _1069;
    wire [2:0] _1061 = 3'b000;
    wire _1062;
    wire [2:0] _1071;
    wire [2:0] _1072;
    wire [2:0] _1073;
    wire [2:0] _1076;
    wire [16:0] _82 = 17'b00000000000000000;
    wire [16:0] _81 = 17'b00000000000000000;
    wire [16:0] _1059 = 17'b00000000000000000;
    wire [16:0] _1052 = 17'b01000000000000000;
    wire [2:0] _1050 = 3'b001;
    wire _1051;
    wire [16:0] _1053;
    wire [16:0] _1048 = 17'b01000000000000000;
    wire [15:0] _26;
    wire [16:0] _1046;
    wire [15:0] _1044;
    wire [16:0] _1045;
    wire [16:0] _1047;
    wire _1040;
    wire _1039;
    wire _1041;
    wire _1037;
    wire _1036;
    wire _1038;
    wire _1042;
    wire _1035;
    wire _1043;
    wire [16:0] _1049;
    wire _1034;
    wire [16:0] _1054;
    wire [16:0] _1055;
    wire _94 = 1'b0;
    wire _93 = 1'b0;
    wire _1032 = 1'b0;
    wire _1028 = 1'b1;
    wire _1023 = 1'b0;
    wire _1024;
    wire _1025;
    wire _1020 = 1'b0;
    wire [2:0] _707 = 3'b100;
    wire _1019;
    wire _1021;
    wire _1015 = 1'b0;
    wire [1:0] _672 = 2'b00;
    wire [1:0] _201 = 2'b00;
    wire [1:0] _200 = 2'b00;
    wire [1:0] _994 = 2'b00;
    wire [1:0] _984 = 2'b01;
    wire [1:0] _985;
    wire _653;
    wire [1:0] _986;
    wire [1:0] _203 = 2'b10;
    wire _204;
    wire _199;
    wire _205;
    wire [1:0] _987;
    wire _28;
    wire [2:0] _196;
    reg _197;
    wire [7:0] _193 = 8'b00000000;
    wire _194;
    wire _195;
    wire [7:0] _191 = 8'b00000000;
    wire _192;
    wire [7:0] _185 = 8'b00000000;
    wire _186;
    wire _187;
    wire [7:0] _183 = 8'b00000000;
    wire [7:0] _181 = 8'b00000000;
    wire [7:0] _180 = 8'b00000000;
    wire [7:0] _967 = 8'b00000001;
    wire [7:0] _968;
    wire [7:0] _963 = 8'b00000000;
    wire _964;
    wire _965;
    wire [2:0] _961 = 3'b010;
    wire _962;
    wire _966;
    wire [7:0] _969;
    wire [2:0] _957 = 3'b010;
    wire _958;
    wire [7:0] _959;
    wire _749;
    wire _748;
    wire _747;
    wire _746;
    wire _745;
    wire _744;
    wire _743;
    wire _742;
    wire [7:0] _750;
    wire [7:0] _740 = 8'b00000001;
    wire [7:0] _741;
    wire [7:0] _738 = 8'b00000001;
    wire [7:0] _739;
    wire [7:0] _737;
    wire [7:0] _736;
    wire [7:0] _735;
    wire [7:0] _733 = 8'b00000000;
    wire [7:0] _732;
    wire [7:0] _243 = 8'b00000000;
    wire [7:0] _242 = 8'b00000000;
    wire [6:0] _794;
    wire [7:0] _795;
    wire [6:0] _792;
    wire [7:0] _793;
    wire [7:0] _796;
    wire [7:0] _788;
    wire [1:0] _30;
    wire [5:0] _785;
    wire [7:0] _786;
    wire [6:0] _781;
    wire _780;
    wire [7:0] _782;
    wire _778;
    wire [6:0] _777;
    wire [7:0] _779;
    wire [7:0] _783;
    wire [2:0] _773 = 3'b111;
    wire _774;
    wire [7:0] _775;
    wire [2:0] _771 = 3'b110;
    wire _772;
    wire [7:0] _776;
    wire [2:0] _769 = 3'b101;
    wire _770;
    wire [7:0] _784;
    wire [2:0] _767 = 3'b100;
    wire _768;
    wire [7:0] _787;
    wire [2:0] _765 = 3'b011;
    wire _766;
    wire [7:0] _789;
    wire [2:0] _763 = 3'b010;
    wire _764;
    wire [7:0] _790;
    wire [2:0] _761 = 3'b001;
    wire _762;
    wire [7:0] _791;
    wire [2:0] _759 = 3'b000;
    wire [2:0] _758;
    wire _760;
    wire [7:0] _797;
    wire _755;
    wire _754;
    wire _756;
    wire _757;
    wire [7:0] _798;
    wire [2:0] _727 = 3'b010;
    wire _728;
    wire [7:0] _752;
    wire _726;
    wire [7:0] _753;
    wire _725;
    wire [7:0] _799;
    wire [7:0] _800;
    wire [7:0] _801;
    wire [7:0] _802;
    wire [7:0] _803;
    wire [7:0] _804;
    wire [7:0] _31;
    reg [7:0] _244;
    wire [7:0] _189 = 8'b00000000;
    wire [7:0] _188 = 8'b00000000;
    wire [7:0] _933 = 8'b00000001;
    wire [7:0] _934;
    wire [7:0] _929 = 8'b00000000;
    wire _930;
    wire _931;
    wire [2:0] _927 = 3'b100;
    wire _928;
    wire _932;
    wire [7:0] _935;
    wire [7:0] _311 = 8'b00000000;
    wire [7:0] _310 = 8'b00000000;
    wire [6:0] _898;
    wire [7:0] _899;
    wire [6:0] _896;
    wire [7:0] _897;
    wire [7:0] _900;
    wire _892;
    wire _890;
    wire _891;
    wire _893;
    wire _697;
    wire _695;
    wire [2:0] _690 = 3'b011;
    wire _691;
    wire _692;
    wire _693;
    wire _694;
    wire _696;
    wire _698;
    wire _894;
    wire _895;
    wire [7:0] _901;
    wire [7:0] _33;
    wire _885;
    wire [7:0] _886;
    wire [7:0] _35;
    wire [7:0] _882;
    wire [7:0] _880;
    wire [7:0] _878;
    wire [31:0] _37;
    wire [31:0] _39;
    wire [1:0] _442;
    wire [2:0] _439 = 3'b010;
    wire [2:0] _438;
    wire _440;
    wire _441;
    wire _433;
    wire _434;
    wire _429 = 1'b0;
    wire _428 = 1'b0;
    wire _820;
    wire _451;
    wire gnd = 1'b0;
    wire _447;
    wire _445;
    wire _446;
    wire _448;
    wire _450;
    wire _452;
    wire _816;
    wire _817;
    wire _812;
    wire [2:0] _810 = 3'b011;
    wire _811;
    wire _813;
    wire _808;
    wire _814;
    wire _806;
    wire _818;
    wire _805;
    wire _821;
    wire _822;
    wire _823;
    wire _824;
    wire _825;
    wire _826;
    wire _40;
    reg _430;
    wire _431;
    wire _432;
    wire _435;
    wire _427;
    wire _426;
    wire _436;
    wire _314;
    wire _313;
    wire _309;
    wire _315;
    wire _437;
    wire _422;
    wire _420;
    wire _421;
    wire _423;
    wire _424;
    wire _387;
    wire _417;
    wire _415;
    wire _416;
    wire _418;
    wire _419;
    wire _425;
    wire _412;
    wire [2:0] _409 = 3'b010;
    wire _410;
    wire _411;
    wire _413;
    wire _405 = 1'b0;
    wire _404 = 1'b0;
    wire _846 = 1'b0;
    wire _839;
    wire _819;
    wire _840;
    wire _835;
    wire _836;
    wire _815;
    wire _837;
    wire _832;
    wire [2:0] _830 = 3'b100;
    wire [2:0] _809;
    wire _831;
    wire _833;
    wire [2:0] _807 = 3'b111;
    wire _829;
    wire _834;
    wire _828;
    wire _838;
    wire [2:0] _724 = 3'b010;
    wire _827;
    wire _841;
    wire _842;
    wire _843;
    wire _844;
    wire _845;
    wire _847;
    wire _41;
    reg _406;
    wire _386;
    wire _402;
    wire _400;
    wire _401;
    wire _403;
    wire _407;
    wire _398;
    wire [2:0] _395 = 3'b011;
    wire _396;
    wire _397;
    wire _399;
    wire _408;
    wire _414;
    wire [2:0] _392 = 3'b000;
    wire [2:0] _391;
    wire _393;
    wire [2:0] _388 = 3'b111;
    wire _389;
    wire _260;
    wire _253;
    wire _261;
    wire _390;
    wire _394;
    wire [32:0] _444;
    wire [31:0] _731;
    wire [7:0] _876;
    wire [7:0] _874 = 8'b00000000;
    wire [7:0] _872 = 8'b00000000;
    wire [2:0] _870 = 3'b111;
    wire _871;
    wire [7:0] _873;
    wire [2:0] _868 = 3'b110;
    wire _869;
    wire [7:0] _875;
    wire [2:0] _866 = 3'b101;
    wire _867;
    wire [7:0] _877;
    wire [2:0] _864 = 3'b100;
    wire _865;
    wire [7:0] _879;
    wire [2:0] _862 = 3'b011;
    wire _863;
    wire [7:0] _881;
    wire [2:0] _860 = 3'b010;
    wire _861;
    wire [7:0] _883;
    wire [2:0] _858 = 3'b001;
    wire _859;
    wire [7:0] _884;
    wire [2:0] _856 = 3'b000;
    wire [2:0] _855;
    wire _857;
    wire [7:0] _887;
    wire _238;
    wire [7:0] _888;
    wire [2:0] _851 = 3'b011;
    wire _852;
    wire [7:0] _853;
    wire _850;
    wire [7:0] _854;
    wire [2:0] _233 = 3'b100;
    wire _849;
    wire [7:0] _889;
    wire _848;
    wire [7:0] _902;
    wire [7:0] _903;
    wire [7:0] _904;
    wire [7:0] _905;
    wire [7:0] _906;
    wire [7:0] _907;
    wire [7:0] _42;
    reg [7:0] _312;
    wire [2:0] _923 = 3'b011;
    wire [2:0] _304;
    wire _924;
    wire [7:0] _925;
    wire [2:0] _919 = 3'b001;
    wire _920;
    wire [7:0] _921;
    wire [4:0] _915;
    wire [2:0] _914 = 3'b000;
    wire [7:0] _916;
    wire [2:0] _912 = 3'b011;
    wire _913;
    wire [7:0] _917;
    wire _911;
    wire [7:0] _918;
    wire _910;
    wire [7:0] _922;
    wire _909;
    wire [7:0] _926;
    wire _908;
    wire [7:0] _936;
    wire [7:0] _937;
    wire [7:0] _938;
    wire [7:0] _939;
    wire [7:0] _940;
    wire [7:0] _941;
    wire [7:0] _43;
    reg [7:0] _190;
    wire [2:0] _730;
    reg [7:0] _734;
    wire [2:0] _729;
    reg [7:0] _751;
    wire [2:0] _953 = 3'b000;
    wire _954;
    wire [7:0] _955;
    wire [4:0] _949;
    wire [2:0] _948 = 3'b000;
    wire [7:0] _950;
    wire [2:0] _946 = 3'b010;
    wire [2:0] _221;
    wire _947;
    wire [7:0] _951;
    wire [2:0] _216 = 3'b110;
    wire _945;
    wire [7:0] _952;
    wire _944;
    wire [7:0] _956;
    wire _943;
    wire [7:0] _960;
    wire _942;
    wire [7:0] _970;
    wire [7:0] _971;
    wire [7:0] _972;
    wire [7:0] _973;
    wire [7:0] _974;
    wire [7:0] _975;
    wire [7:0] _44;
    reg [7:0] _182;
    wire _184;
    wire [2:0] _179;
    reg _198;
    wire [1:0] _988;
    wire [1:0] _979 = 2'b01;
    wire [1:0] _980;
    wire [1:0] _981;
    wire _978;
    wire [1:0] _982;
    wire _977;
    wire [1:0] _983;
    wire _976;
    wire [1:0] _989;
    wire [1:0] _990;
    wire [1:0] _991;
    wire [1:0] _992;
    wire [1:0] _993;
    wire [1:0] _995;
    wire [1:0] _45;
    reg [1:0] _202;
    wire _673;
    wire _674;
    wire _1016;
    wire [2:0] _670 = 3'b100;
    wire [2:0] _669;
    wire _1014;
    wire _1017;
    wire [2:0] _667 = 3'b101;
    wire _1013;
    wire _1018;
    wire [2:0] _285 = 3'b011;
    wire _1012;
    wire _1022;
    wire [2:0] _174 = 3'b000;
    wire _1011;
    wire _1026;
    wire _47;
    wire _49;
    wire _170;
    wire _171;
    wire [2:0] _167 = 3'b000;
    wire [2:0] _166;
    wire _168;
    wire _164;
    wire [2:0] _161 = 3'b100;
    wire _162;
    wire _163;
    wire _165;
    wire _169;
    wire _172;
    wire _51;
    wire _157;
    wire _153;
    wire _152;
    wire _151;
    wire _150;
    wire _149;
    wire _148;
    wire _147;
    wire [7:0] _144 = 8'b00000000;
    wire [7:0] _143 = 8'b00000000;
    wire [7:0] _1001 = 8'b00000000;
    wire [7:0] _997;
    wire [7:0] _998;
    wire [7:0] _999;
    wire [7:0] _996 = 8'b00000000;
    wire [7:0] _1000;
    wire [7:0] _1002;
    wire [7:0] _52;
    reg [7:0] _145;
    wire _146;
    reg _154;
    wire _141;
    wire _142;
    wire _155;
    wire _138;
    wire _137;
    wire _136;
    wire _135;
    wire _134;
    wire _133;
    wire _132;
    wire [7:0] _129 = 8'b00000000;
    wire [7:0] _128 = 8'b00000000;
    wire [7:0] _1008 = 8'b00000000;
    wire [7:0] _1004;
    wire [7:0] _1005;
    wire [7:0] _1006;
    wire [7:0] _1003 = 8'b00000000;
    wire [7:0] _1007;
    wire [7:0] _1009;
    wire [7:0] _53;
    reg [7:0] _130;
    wire _131;
    reg _139;
    wire _125;
    wire _124;
    wire _123;
    wire _122;
    wire _121;
    wire _120;
    wire _119;
    wire vdd = 1'b1;
    wire [7:0] _116 = 8'b00000000;
    wire [7:0] _115 = 8'b00000000;
    wire _55;
    wire _57;
    wire [7:0] _1010;
    wire [7:0] _58;
    reg [7:0] _117;
    wire _118;
    reg _126;
    wire _114;
    wire _127;
    wire _140;
    wire _156;
    wire _112;
    wire _110;
    wire _109;
    wire _108;
    wire _107;
    wire _106;
    wire _105;
    wire _104;
    wire [7:0] _60;
    wire _103;
    wire [2:0] _102;
    reg _111;
    wire _113;
    wire [1:0] _101;
    reg _158;
    wire _159;
    wire [2:0] _98 = 3'b001;
    wire [15:0] _62;
    wire [2:0] _97;
    wire _99;
    wire _100;
    wire _160;
    wire _173;
    wire _1027;
    wire _1029;
    wire _1030;
    wire _1031;
    wire _1033;
    wire _63;
    reg _95;
    wire _96;
    wire [16:0] _1056;
    wire [2:0] _90 = 3'b000;
    wire _91;
    wire _92;
    wire [16:0] _1057;
    wire [16:0] _1058;
    wire [16:0] _1060;
    wire [16:0] _64;
    reg [16:0] _83;
    wire _84;
    wire _85;
    wire [15:0] _66;
    wire _80;
    wire _86;
    wire [2:0] _1077;
    wire _79;
    wire [2:0] _1079;
    wire [2:0] _67;
    reg [2:0] _89;
    wire _255;
    wire _256;
    wire _257;
    wire _258;
    wire _259;
    wire _1080;
    wire _69;
    wire _77;
    wire _71;
    wire _78;
    wire _1081;
    wire _1083;

    /* logic */
    assign _207 = _205 ? _206 : _178;
    assign _208 = _198 ? _207 : _178;
    assign _175 = _97 == _174;
    assign _209 = _175 ? _208 : _178;
    assign _210 = _173 ? _178 : _209;
    assign _211 = _96 ? _178 : _210;
    assign _212 = _92 ? _178 : _211;
    assign _213 = _86 ? _178 : _212;
    assign _215 = _79 ? _214 : _213;
    assign _2 = _215;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _178 <= _176;
        else
            _178 <= _2;
    end
    assign _224 = _62[2:2];
    assign _223 = _221 == _222;
    assign _225 = _223 ? _224 : _220;
    assign _217 = _97 == _216;
    assign _226 = _217 ? _225 : _220;
    assign _227 = _173 ? _220 : _226;
    assign _228 = _96 ? _220 : _227;
    assign _229 = _92 ? _220 : _228;
    assign _230 = _86 ? _220 : _229;
    assign _232 = _79 ? _231 : _230;
    assign _4 = _232;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _220 <= _218;
        else
            _220 <= _4;
    end
    assign _239 = _62[6:4];
    assign _241 = _239 == _240;
    assign _245 = _241 ? _244 : _237;
    assign _246 = _238 ? _237 : _245;
    assign _234 = _97 == _233;
    assign _247 = _234 ? _246 : _237;
    assign _248 = _173 ? _237 : _247;
    assign _249 = _96 ? _237 : _248;
    assign _250 = _92 ? _237 : _249;
    assign _251 = _86 ? _237 : _250;
    assign _252 = _79 ? _237 : _251;
    assign _6 = _252;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _237 <= _235;
        else
            _237 <= _6;
    end
    assign _272 = ~ _49;
    assign _268 = _62[6:4];
    assign _270 = _268 == _269;
    assign _265 = _62[9:9];
    assign _266 = ~ _265;
    assign _263 = _97 == _262;
    assign _264 = _261 & _263;
    assign _267 = _264 & _266;
    assign _271 = _267 & _270;
    assign _273 = _271 & _272;
    assign _283 = ~ _47;
    assign _279 = _62[6:4];
    assign _281 = _279 == _280;
    assign _277 = _62[9:9];
    assign _275 = _97 == _274;
    assign _276 = _261 & _275;
    assign _278 = _276 & _277;
    assign _282 = _278 & _281;
    assign _284 = _282 & _283;
    assign _319 = _299 ? _318 : _290;
    assign _316 = ~ _315;
    assign _308 = _304 == _307;
    assign _317 = _308 ? _316 : _290;
    assign _306 = _304 == _305;
    assign _320 = _306 ? _319 : _317;
    assign _301 = _299 ? _300 : _290;
    assign _296 = _62[2:2];
    assign _297 = _295 ? _290 : _296;
    assign _294 = _221 == _293;
    assign _298 = _294 ? _297 : _290;
    assign _292 = _221 == _291;
    assign _302 = _292 ? _301 : _298;
    assign _287 = _97 == _216;
    assign _303 = _287 ? _302 : _290;
    assign _286 = _97 == _285;
    assign _321 = _286 ? _320 : _303;
    assign _322 = _173 ? _290 : _321;
    assign _323 = _96 ? _290 : _322;
    assign _324 = _92 ? _290 : _323;
    assign _325 = _86 ? _290 : _324;
    assign _327 = _79 ? _326 : _325;
    assign _11 = _327;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _290 <= _288;
        else
            _290 <= _11;
    end
    assign _345 = _299 ? _344 : _332;
    assign _343 = _304 == _305;
    assign _346 = _343 ? _345 : _332;
    assign _340 = _299 ? _339 : _332;
    assign _336 = _62[3:3];
    assign _335 = _62[3:3];
    assign _295 = _62[4:4];
    assign _337 = _295 ? _336 : _335;
    assign _334 = _221 == _293;
    assign _338 = _334 ? _337 : _332;
    assign _333 = _221 == _291;
    assign _341 = _333 ? _340 : _338;
    assign _329 = _97 == _216;
    assign _342 = _329 ? _341 : _332;
    assign _328 = _97 == _285;
    assign _347 = _328 ? _346 : _342;
    assign _348 = _173 ? _332 : _347;
    assign _349 = _96 ? _332 : _348;
    assign _350 = _92 ? _332 : _349;
    assign _351 = _86 ? _332 : _350;
    assign _353 = _79 ? _352 : _351;
    assign _12 = _353;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _332 <= _330;
        else
            _332 <= _12;
    end
    assign _358 = { _332, _290 };
    assign _360 = _357 ? _359 : _358;
    assign _354 = ~ _78;
    assign _362 = _354 ? _361 : _360;
    assign _646 = _644[3:0];
    assign _647 = { _645, _646 };
    assign _383 = _312[0:0];
    assign _381 = _312[0:0];
    assign _379 = _312[0:0];
    assign _378 = _304 == _377;
    assign _380 = _378 ? _379 : _367;
    assign _376 = _304 == _375;
    assign _382 = _376 ? _381 : _380;
    assign _374 = _304 == _373;
    assign _384 = _374 ? _383 : _382;
    assign _372 = _304 == _305;
    assign _457 = _372 ? _456 : _384;
    assign _369 = _62[2:2];
    assign _368 = _221 == _291;
    assign _370 = _368 ? _369 : _367;
    assign _364 = _97 == _216;
    assign _371 = _364 ? _370 : _367;
    assign _363 = _97 == _285;
    assign _458 = _363 ? _457 : _371;
    assign _459 = _173 ? _367 : _458;
    assign _460 = _96 ? _367 : _459;
    assign _461 = _92 ? _367 : _460;
    assign _462 = _86 ? _367 : _461;
    assign _464 = _79 ? _463 : _462;
    assign _14 = _464;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _367 <= _365;
        else
            _367 <= _14;
    end
    assign _499 = _312[1:1];
    assign _497 = _312[1:1];
    assign _495 = _312[1:1];
    assign _494 = _304 == _377;
    assign _496 = _494 ? _495 : _487;
    assign _493 = _304 == _375;
    assign _498 = _493 ? _497 : _496;
    assign _492 = _304 == _373;
    assign _500 = _492 ? _499 : _498;
    assign _489 = _62[3:3];
    assign _488 = _221 == _291;
    assign _490 = _488 ? _489 : _487;
    assign _485 = _480[2:2];
    assign _483 = _480[1:1];
    assign _481 = _480[0:0];
    assign _479 = _473 == _478;
    assign _482 = _479 ? _481 : _472;
    assign _477 = _473 == _476;
    assign _484 = _477 ? _483 : _482;
    assign _475 = _473 == _474;
    assign _486 = _475 ? _485 : _484;
    assign _487 = _469 ? _486 : _472;
    assign _466 = _97 == _216;
    assign _491 = _466 ? _490 : _487;
    assign _465 = _97 == _285;
    assign _501 = _465 ? _500 : _491;
    assign _502 = _173 ? _472 : _501;
    assign _503 = _96 ? _472 : _502;
    assign _504 = _92 ? _472 : _503;
    assign _505 = _86 ? _472 : _504;
    assign _507 = _79 ? _506 : _505;
    assign _15 = _507;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _472 <= _470;
        else
            _472 <= _15;
    end
    assign _531 = _312[2:2];
    assign _529 = _312[2:2];
    assign _527 = _312[2:2];
    assign _526 = _304 == _377;
    assign _528 = _526 ? _527 : _519;
    assign _525 = _304 == _375;
    assign _530 = _525 ? _529 : _528;
    assign _524 = _304 == _373;
    assign _532 = _524 ? _531 : _530;
    assign _521 = _62[4:4];
    assign _520 = _221 == _291;
    assign _522 = _520 ? _521 : _519;
    assign _517 = _480[2:2];
    assign _515 = _480[1:1];
    assign _514 = _473 == _478;
    assign _516 = _514 ? _515 : _512;
    assign _513 = _473 == _476;
    assign _518 = _513 ? _517 : _516;
    assign _519 = _469 ? _518 : _512;
    assign _509 = _97 == _216;
    assign _523 = _509 ? _522 : _519;
    assign _508 = _97 == _285;
    assign _533 = _508 ? _532 : _523;
    assign _534 = _173 ? _512 : _533;
    assign _535 = _96 ? _512 : _534;
    assign _536 = _92 ? _512 : _535;
    assign _537 = _86 ? _512 : _536;
    assign _539 = _79 ? _538 : _537;
    assign _16 = _539;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _512 <= _510;
        else
            _512 <= _16;
    end
    assign _560 = _312[3:3];
    assign _558 = _312[3:3];
    assign _556 = _312[3:3];
    assign _555 = _304 == _377;
    assign _557 = _555 ? _556 : _548;
    assign _554 = _304 == _375;
    assign _559 = _554 ? _558 : _557;
    assign _553 = _304 == _373;
    assign _561 = _553 ? _560 : _559;
    assign _550 = _62[5:5];
    assign _549 = _221 == _291;
    assign _551 = _549 ? _550 : _548;
    assign _546 = _480[2:2];
    assign _545 = _473 == _478;
    assign _547 = _545 ? _546 : _544;
    assign _468 = _97 == _467;
    assign _469 = ~ _468;
    assign _548 = _469 ? _547 : _544;
    assign _541 = _97 == _216;
    assign _552 = _541 ? _551 : _548;
    assign _540 = _97 == _285;
    assign _562 = _540 ? _561 : _552;
    assign _563 = _173 ? _544 : _562;
    assign _564 = _96 ? _544 : _563;
    assign _565 = _92 ? _544 : _564;
    assign _566 = _86 ? _544 : _565;
    assign _568 = _79 ? _567 : _566;
    assign _17 = _568;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _544 <= _542;
        else
            _544 <= _17;
    end
    assign _599 = _299 ? _456 : _573;
    assign _597 = _312[4:4];
    assign _595 = _312[4:4];
    assign _593 = _312[4:4];
    assign _592 = _304 == _377;
    assign _594 = _592 ? _593 : _573;
    assign _591 = _304 == _375;
    assign _596 = _591 ? _595 : _594;
    assign _590 = _304 == _373;
    assign _598 = _590 ? _597 : _596;
    assign _589 = _304 == _305;
    assign _600 = _589 ? _599 : _598;
    assign _583 = _62[2:2];
    assign _585 = _582 ? _584 : _583;
    assign _579 = _62[6:6];
    assign _586 = _299 ? _585 : _579;
    assign _577 = _62[2:2];
    assign _576 = _221 == _575;
    assign _578 = _576 ? _577 : _573;
    assign _574 = _221 == _291;
    assign _587 = _574 ? _586 : _578;
    assign _570 = _97 == _216;
    assign _588 = _570 ? _587 : _573;
    assign _569 = _97 == _285;
    assign _601 = _569 ? _600 : _588;
    assign _602 = _173 ? _573 : _601;
    assign _603 = _96 ? _573 : _602;
    assign _604 = _92 ? _573 : _603;
    assign _605 = _86 ? _573 : _604;
    assign _607 = _79 ? _606 : _605;
    assign _18 = _607;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _573 <= _571;
        else
            _573 <= _18;
    end
    assign _453 = ~ _406;
    assign _454 = _315 ^ _453;
    assign _455 = _386 ? _454 : _452;
    assign _385 = _62[0:0];
    assign _456 = _385 ? _455 : _315;
    assign _634 = ~ _456;
    assign _635 = _299 ? _634 : _612;
    assign _632 = _312[5:5];
    assign _630 = _312[5:5];
    assign _628 = _312[5:5];
    assign _627 = _304 == _377;
    assign _629 = _627 ? _628 : _612;
    assign _626 = _304 == _375;
    assign _631 = _626 ? _630 : _629;
    assign _625 = _304 == _373;
    assign _633 = _625 ? _632 : _631;
    assign _624 = _304 == _305;
    assign _636 = _624 ? _635 : _633;
    assign _617 = _62[2:2];
    assign _618 = ~ _617;
    assign _580 = _62[6:2];
    assign _582 = _580 == _581;
    assign _620 = _582 ? _619 : _618;
    assign _621 = _299 ? _620 : _612;
    assign _615 = _62[3:3];
    assign _614 = _221 == _575;
    assign _616 = _614 ? _615 : _612;
    assign _613 = _221 == _291;
    assign _622 = _613 ? _621 : _616;
    assign _609 = _97 == _216;
    assign _623 = _609 ? _622 : _612;
    assign _608 = _97 == _285;
    assign _637 = _608 ? _636 : _623;
    assign _638 = _173 ? _612 : _637;
    assign _639 = _96 ? _612 : _638;
    assign _640 = _92 ? _612 : _639;
    assign _641 = _86 ? _612 : _640;
    assign _643 = _79 ? _642 : _641;
    assign _19 = _643;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _612 <= _610;
        else
            _612 <= _19;
    end
    assign _644 = { _612, _573, _544, _512, _472, _367 };
    assign _356 = _66[10:10];
    assign _299 = _66[9:9];
    assign _355 = _78 & _299;
    assign _357 = _355 & _356;
    assign _648 = _357 ? _647 : _644;
    assign _718 = _76 + _717;
    assign _712 = _62[8:0];
    assign _713 = _205 ? _702 : _712;
    assign _714 = _198 ? _713 : _702;
    assign _709 = { gnd, _312 };
    assign _708 = _304 == _707;
    assign _710 = _708 ? _709 : _702;
    assign _678 = _653 ? _76 : _656;
    assign _679 = _205 ? _656 : _678;
    assign _680 = _198 ? _679 : _656;
    assign _657 = _653 ? _656 : _652;
    assign _658 = _205 ? _652 : _657;
    assign _659 = _198 ? _658 : _652;
    assign _649 = _97 == _174;
    assign _660 = _649 ? _659 : _652;
    assign _661 = _173 ? _652 : _660;
    assign _662 = _96 ? _652 : _661;
    assign _663 = _92 ? _652 : _662;
    assign _664 = _86 ? _652 : _663;
    assign _665 = _79 ? _652 : _664;
    assign _21 = _665;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _652 <= _650;
        else
            _652 <= _21;
    end
    assign _675 = _674 ? _652 : _656;
    assign _671 = _669 == _670;
    assign _676 = _671 ? _675 : _656;
    assign _668 = _97 == _667;
    assign _677 = _668 ? _676 : _656;
    assign _666 = _97 == _174;
    assign _681 = _666 ? _680 : _677;
    assign _682 = _173 ? _656 : _681;
    assign _683 = _96 ? _656 : _682;
    assign _684 = _92 ? _656 : _683;
    assign _685 = _86 ? _656 : _684;
    assign _686 = _79 ? _656 : _685;
    assign _22 = _686;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _656 <= _654;
        else
            _656 <= _22;
    end
    assign _704 = _674 ? _656 : _702;
    assign _703 = _669 == _670;
    assign _705 = _703 ? _704 : _702;
    assign _701 = _76 + _700;
    assign _699 = ~ _698;
    assign _702 = _699 ? _701 : _76;
    assign _689 = _97 == _667;
    assign _706 = _689 ? _705 : _702;
    assign _688 = _97 == _285;
    assign _711 = _688 ? _710 : _706;
    assign _687 = _97 == _174;
    assign _715 = _687 ? _714 : _711;
    assign _716 = _173 ? _76 : _715;
    assign _719 = _96 ? _718 : _716;
    assign _720 = _92 ? _76 : _719;
    assign _721 = _86 ? _76 : _720;
    assign _723 = _79 ? _722 : _721;
    assign _23 = _723;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _76 <= _73;
        else
            _76 <= _23;
    end
    assign _1082 = ~ _698;
    assign _1075 = _89 - _1074;
    assign _1066 = _480[0:0];
    assign _1067 = { _1065, _1066 };
    assign _1063 = _480[1:0];
    assign _1064 = { gnd, _1063 };
    assign _480 = _62[12:10];
    assign _473 = _66[1:0];
    always @* begin
        case (_473)
        0: _1069 <= _480;
        1: _1069 <= _1064;
        2: _1069 <= _1067;
        default: _1069 <= _1068;
        endcase
    end
    assign _1062 = _97 == _1061;
    assign _1071 = _1062 ? _1070 : _1069;
    assign _1072 = _173 ? _89 : _1071;
    assign _1073 = _96 ? _89 : _1072;
    assign _1076 = _92 ? _1075 : _1073;
    assign _1051 = _809 == _1050;
    assign _1053 = _1051 ? _1052 : _1049;
    assign _26 = clkdiv_inc;
    assign _1046 = { gnd, _26 };
    assign _1044 = _83[15:0];
    assign _1045 = { gnd, _1044 };
    assign _1047 = _1045 + _1046;
    assign _1040 = _30[1:1];
    assign _1039 = _30[0:0];
    assign _1041 = _1039 ^ _1040;
    assign _1037 = _117[0:0];
    assign _1036 = _60[0:0];
    assign _1038 = _1036 ^ _1037;
    assign _1042 = _1038 | _1041;
    assign _1035 = _66[5:5];
    assign _1043 = _1035 & _1042;
    assign _1049 = _1043 ? _1048 : _1047;
    assign _1034 = _97 == _807;
    assign _1054 = _1034 ? _1053 : _1049;
    assign _1055 = _173 ? _1049 : _1054;
    assign _1024 = _205 ? _95 : _1023;
    assign _1025 = _198 ? _1024 : _95;
    assign _1019 = _304 == _707;
    assign _1021 = _1019 ? _1020 : _95;
    assign _985 = _202 + _984;
    assign _653 = _62[12:12];
    assign _986 = _653 ? _985 : _202;
    assign _204 = _202 == _203;
    assign _199 = _62[12:12];
    assign _205 = _199 & _204;
    assign _987 = _205 ? _202 : _986;
    assign _28 = bus_collision;
    assign _196 = _66[8:6];
    always @* begin
        case (_196)
        0: _197 <= _103;
        1: _197 <= _104;
        2: _197 <= _105;
        3: _197 <= _106;
        4: _197 <= _107;
        5: _197 <= _108;
        6: _197 <= _109;
        default: _197 <= _110;
        endcase
    end
    assign _194 = _190 == _193;
    assign _195 = ~ _194;
    assign _192 = _190 == _191;
    assign _186 = _182 == _185;
    assign _187 = ~ _186;
    assign _968 = _182 - _967;
    assign _964 = _182 == _963;
    assign _965 = ~ _964;
    assign _962 = _179 == _961;
    assign _966 = _962 & _965;
    assign _969 = _966 ? _968 : _182;
    assign _958 = _304 == _957;
    assign _959 = _958 ? _312 : _182;
    assign _749 = _734[7:7];
    assign _748 = _734[6:6];
    assign _747 = _734[5:5];
    assign _746 = _734[4:4];
    assign _745 = _734[3:3];
    assign _744 = _734[2:2];
    assign _743 = _734[1:1];
    assign _742 = _734[0:0];
    assign _750 = { _742, _743, _744, _745, _746, _747, _748, _749 };
    assign _741 = _734 - _740;
    assign _739 = _734 + _738;
    assign _737 = _182 & _734;
    assign _736 = _182 ^ _734;
    assign _735 = ~ _734;
    assign _732 = _731[7:0];
    assign _794 = _244[7:1];
    assign _795 = { _436, _794 };
    assign _792 = _244[6:0];
    assign _793 = { _792, _436 };
    assign _796 = _309 ? _795 : _793;
    assign _788 = _731[7:0];
    assign _30 = rx_hist_pair;
    assign _785 = _244[5:0];
    assign _786 = { _785, _30 };
    assign _781 = _244[7:1];
    assign _780 = _60[6:6];
    assign _782 = { _780, _781 };
    assign _778 = _60[6:6];
    assign _777 = _244[6:0];
    assign _779 = { _777, _778 };
    assign _783 = _309 ? _782 : _779;
    assign _774 = _758 == _773;
    assign _775 = _774 ? _60 : _244;
    assign _772 = _758 == _771;
    assign _776 = _772 ? _60 : _775;
    assign _770 = _758 == _769;
    assign _784 = _770 ? _783 : _776;
    assign _768 = _758 == _767;
    assign _787 = _768 ? _786 : _784;
    assign _766 = _758 == _765;
    assign _789 = _766 ? _788 : _787;
    assign _764 = _758 == _763;
    assign _790 = _764 ? _190 : _789;
    assign _762 = _758 == _761;
    assign _791 = _762 ? _182 : _790;
    assign _758 = _62[9:7];
    assign _760 = _758 == _759;
    assign _797 = _760 ? _796 : _791;
    assign _755 = _62[0:0];
    assign _754 = _387 & _445;
    assign _756 = _754 & _755;
    assign _757 = ~ _756;
    assign _798 = _757 ? _797 : _244;
    assign _728 = _669 == _727;
    assign _752 = _728 ? _751 : _244;
    assign _726 = _97 == _667;
    assign _753 = _726 ? _752 : _244;
    assign _725 = _97 == _724;
    assign _799 = _725 ? _798 : _753;
    assign _800 = _173 ? _244 : _799;
    assign _801 = _96 ? _244 : _800;
    assign _802 = _92 ? _244 : _801;
    assign _803 = _86 ? _244 : _802;
    assign _804 = _79 ? _244 : _803;
    assign _31 = _804;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _244 <= _242;
        else
            _244 <= _31;
    end
    assign _934 = _190 - _933;
    assign _930 = _190 == _929;
    assign _931 = ~ _930;
    assign _928 = _179 == _927;
    assign _932 = _928 & _931;
    assign _935 = _932 ? _934 : _190;
    assign _898 = _312[7:1];
    assign _899 = { gnd, _898 };
    assign _896 = _312[6:0];
    assign _897 = { _896, gnd };
    assign _900 = _309 ? _899 : _897;
    assign _892 = ~ _406;
    assign _890 = _62[0:0];
    assign _891 = _890 & _386;
    assign _893 = _891 & _892;
    assign _697 = ~ _386;
    assign _695 = _62[0:0];
    assign _691 = _97 == _690;
    assign _692 = _95 & _691;
    assign _693 = _692 & _387;
    assign _694 = _693 & _445;
    assign _696 = _694 & _695;
    assign _698 = _696 & _697;
    assign _894 = _698 | _893;
    assign _895 = ~ _894;
    assign _901 = _895 ? _900 : _312;
    assign _33 = tx_fifo_dout;
    assign _885 = ~ _47;
    assign _886 = _885 ? _33 : _312;
    assign _35 = mbox_in;
    assign _882 = _731[7:0];
    assign _880 = _731[15:8];
    assign _878 = _731[23:16];
    assign _37 = crc_seed;
    assign _39 = crc_poly;
    assign _442 = _66[12:11];
    assign _438 = _62[9:7];
    assign _440 = _438 == _439;
    assign _441 = _390 & _440;
    assign _433 = ~ _406;
    assign _434 = _427 ^ _433;
    assign _820 = _819 ? _427 : _430;
    assign _451 = ~ _430;
    assign _447 = ~ _386;
    assign _445 = _444[32:32];
    assign _446 = _387 & _445;
    assign _448 = _446 & _447;
    assign _450 = _448 ? gnd : _315;
    assign _452 = _450 ? _430 : _451;
    assign _816 = _386 ? _430 : _452;
    assign _817 = _815 ? _816 : _430;
    assign _812 = _62[0:0];
    assign _811 = _809 == _810;
    assign _813 = _811 ? _812 : _430;
    assign _808 = _97 == _807;
    assign _814 = _808 ? _813 : _430;
    assign _806 = _97 == _285;
    assign _818 = _806 ? _817 : _814;
    assign _805 = _97 == _724;
    assign _821 = _805 ? _820 : _818;
    assign _822 = _173 ? _430 : _821;
    assign _823 = _96 ? _430 : _822;
    assign _824 = _92 ? _430 : _823;
    assign _825 = _86 ? _430 : _824;
    assign _826 = _79 ? _430 : _825;
    assign _40 = _826;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _430 <= _428;
        else
            _430 <= _40;
    end
    assign _431 = _427 ^ _430;
    assign _432 = ~ _431;
    assign _435 = _386 ? _434 : _432;
    assign _427 = _60[0:0];
    assign _426 = _62[0:0];
    assign _436 = _426 ? _435 : _427;
    assign _314 = _312[0:0];
    assign _313 = _312[7:7];
    assign _309 = _66[2:2];
    assign _315 = _309 ? _314 : _313;
    assign _437 = _411 ? _436 : _315;
    assign _422 = ~ _386;
    assign _420 = _62[0:0];
    assign _421 = _411 & _420;
    assign _423 = _421 & _422;
    assign _424 = _423 & _387;
    assign _387 = _66[4:4];
    assign _417 = ~ _386;
    assign _415 = _62[0:0];
    assign _416 = _397 & _415;
    assign _418 = _416 & _417;
    assign _419 = _418 & _387;
    assign _425 = _419 | _424;
    assign _412 = _62[1:1];
    assign _410 = _97 == _409;
    assign _411 = _261 & _410;
    assign _413 = _411 & _412;
    assign _839 = ~ _406;
    assign _819 = _62[0:0];
    assign _840 = _819 ? _839 : _406;
    assign _835 = ~ _406;
    assign _836 = _386 ? _835 : _406;
    assign _815 = _62[0:0];
    assign _837 = _815 ? _836 : _406;
    assign _832 = _62[0:0];
    assign _809 = _62[9:7];
    assign _831 = _809 == _830;
    assign _833 = _831 ? _832 : _406;
    assign _829 = _97 == _807;
    assign _834 = _829 ? _833 : _406;
    assign _828 = _97 == _285;
    assign _838 = _828 ? _837 : _834;
    assign _827 = _97 == _724;
    assign _841 = _827 ? _840 : _838;
    assign _842 = _173 ? _406 : _841;
    assign _843 = _96 ? _406 : _842;
    assign _844 = _92 ? _406 : _843;
    assign _845 = _86 ? _406 : _844;
    assign _847 = _79 ? _846 : _845;
    assign _41 = _847;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _406 <= _404;
        else
            _406 <= _41;
    end
    assign _386 = _66[3:3];
    assign _402 = ~ _386;
    assign _400 = _62[0:0];
    assign _401 = ~ _400;
    assign _403 = _401 | _402;
    assign _407 = _403 | _406;
    assign _398 = _62[1:1];
    assign _396 = _97 == _395;
    assign _397 = _261 & _396;
    assign _399 = _397 & _398;
    assign _408 = _399 & _407;
    assign _414 = _408 | _413;
    assign _391 = _62[9:7];
    assign _393 = _391 == _392;
    assign _389 = _97 == _388;
    assign _260 = ~ _259;
    assign _253 = _78 & _95;
    assign _261 = _253 & _260;
    assign _390 = _261 & _389;
    assign _394 = _390 & _393;
    jpe_crc
        jpe_crc
        ( .clk(_57), .rst_n(_55), .crc_init(_394), .crc_step(_414), .stuff_step(_425), .bit_in(_437), .stuff_en(_387), .stuff_clr(_441), .crc_width(_442), .poly(_39), .seed(_37), .stuff_hit(_444[32:32]), .crc_val(_444[31:0]) );
    assign _731 = _444[31:0];
    assign _876 = _731[31:24];
    assign _871 = _855 == _870;
    assign _873 = _871 ? _872 : _312;
    assign _869 = _855 == _868;
    assign _875 = _869 ? _874 : _873;
    assign _867 = _855 == _866;
    assign _877 = _867 ? _876 : _875;
    assign _865 = _855 == _864;
    assign _879 = _865 ? _878 : _877;
    assign _863 = _855 == _862;
    assign _881 = _863 ? _880 : _879;
    assign _861 = _855 == _860;
    assign _883 = _861 ? _882 : _881;
    assign _859 = _855 == _858;
    assign _884 = _859 ? _35 : _883;
    assign _855 = _62[6:4];
    assign _857 = _855 == _856;
    assign _887 = _857 ? _886 : _884;
    assign _238 = _62[9:9];
    assign _888 = _238 ? _887 : _312;
    assign _852 = _669 == _851;
    assign _853 = _852 ? _751 : _312;
    assign _850 = _97 == _667;
    assign _854 = _850 ? _853 : _312;
    assign _849 = _97 == _233;
    assign _889 = _849 ? _888 : _854;
    assign _848 = _97 == _285;
    assign _902 = _848 ? _901 : _889;
    assign _903 = _173 ? _312 : _902;
    assign _904 = _96 ? _312 : _903;
    assign _905 = _92 ? _312 : _904;
    assign _906 = _86 ? _312 : _905;
    assign _907 = _79 ? _312 : _906;
    assign _42 = _907;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _312 <= _310;
        else
            _312 <= _42;
    end
    assign _304 = _62[9:7];
    assign _924 = _304 == _923;
    assign _925 = _924 ? _312 : _190;
    assign _920 = _669 == _919;
    assign _921 = _920 ? _751 : _190;
    assign _915 = _62[6:2];
    assign _916 = { _914, _915 };
    assign _913 = _221 == _912;
    assign _917 = _913 ? _916 : _190;
    assign _911 = _97 == _216;
    assign _918 = _911 ? _917 : _190;
    assign _910 = _97 == _667;
    assign _922 = _910 ? _921 : _918;
    assign _909 = _97 == _285;
    assign _926 = _909 ? _925 : _922;
    assign _908 = _97 == _174;
    assign _936 = _908 ? _935 : _926;
    assign _937 = _173 ? _190 : _936;
    assign _938 = _96 ? _190 : _937;
    assign _939 = _92 ? _190 : _938;
    assign _940 = _86 ? _190 : _939;
    assign _941 = _79 ? _190 : _940;
    assign _43 = _941;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _190 <= _188;
        else
            _190 <= _43;
    end
    assign _730 = _62[3:1];
    always @* begin
        case (_730)
        0: _734 <= _182;
        1: _734 <= _190;
        2: _734 <= _244;
        3: _734 <= _312;
        4: _734 <= _60;
        5: _734 <= _732;
        6: _734 <= _35;
        default: _734 <= _733;
        endcase
    end
    assign _729 = _62[6:4];
    always @* begin
        case (_729)
        0: _751 <= _734;
        1: _751 <= _735;
        2: _751 <= _736;
        3: _751 <= _737;
        4: _751 <= _739;
        5: _751 <= _741;
        6: _751 <= _750;
        default: _751 <= _734;
        endcase
    end
    assign _954 = _669 == _953;
    assign _955 = _954 ? _751 : _182;
    assign _949 = _62[6:2];
    assign _950 = { _948, _949 };
    assign _221 = _62[9:7];
    assign _947 = _221 == _946;
    assign _951 = _947 ? _950 : _182;
    assign _945 = _97 == _216;
    assign _952 = _945 ? _951 : _182;
    assign _944 = _97 == _667;
    assign _956 = _944 ? _955 : _952;
    assign _943 = _97 == _285;
    assign _960 = _943 ? _959 : _956;
    assign _942 = _97 == _174;
    assign _970 = _942 ? _969 : _960;
    assign _971 = _173 ? _182 : _970;
    assign _972 = _96 ? _182 : _971;
    assign _973 = _92 ? _182 : _972;
    assign _974 = _86 ? _182 : _973;
    assign _975 = _79 ? _182 : _974;
    assign _44 = _975;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _182 <= _180;
        else
            _182 <= _44;
    end
    assign _184 = _182 == _183;
    assign _179 = _62[11:9];
    always @* begin
        case (_179)
        0: _198 <= vdd;
        1: _198 <= _184;
        2: _198 <= _187;
        3: _198 <= _192;
        4: _198 <= _195;
        5: _198 <= _197;
        6: _198 <= _51;
        default: _198 <= _28;
        endcase
    end
    assign _988 = _198 ? _987 : _202;
    assign _980 = _202 - _979;
    assign _981 = _674 ? _980 : _202;
    assign _978 = _669 == _670;
    assign _982 = _978 ? _981 : _202;
    assign _977 = _97 == _667;
    assign _983 = _977 ? _982 : _202;
    assign _976 = _97 == _174;
    assign _989 = _976 ? _988 : _983;
    assign _990 = _173 ? _202 : _989;
    assign _991 = _96 ? _202 : _990;
    assign _992 = _92 ? _202 : _991;
    assign _993 = _86 ? _202 : _992;
    assign _995 = _79 ? _994 : _993;
    assign _45 = _995;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _202 <= _200;
        else
            _202 <= _45;
    end
    assign _673 = _202 == _672;
    assign _674 = ~ _673;
    assign _1016 = _674 ? _1015 : _95;
    assign _669 = _62[9:7];
    assign _1014 = _669 == _670;
    assign _1017 = _1014 ? _1016 : _95;
    assign _1013 = _97 == _667;
    assign _1018 = _1013 ? _1017 : _95;
    assign _1012 = _97 == _285;
    assign _1022 = _1012 ? _1021 : _1018;
    assign _1011 = _97 == _174;
    assign _1026 = _1011 ? _1025 : _1022;
    assign _47 = tx_fifo_empty;
    assign _49 = rx_fifo_full;
    assign _170 = _62[9:9];
    assign _171 = _170 ? _47 : _49;
    assign _166 = _62[6:4];
    assign _168 = _166 == _167;
    assign _164 = _62[8:8];
    assign _162 = _97 == _161;
    assign _163 = _95 & _162;
    assign _165 = _163 & _164;
    assign _169 = _165 & _168;
    assign _172 = _169 & _171;
    assign _51 = se0_detect;
    assign _157 = _51 == _112;
    assign _153 = _145[7:7];
    assign _152 = _145[6:6];
    assign _151 = _145[5:5];
    assign _150 = _145[4:4];
    assign _149 = _145[3:3];
    assign _148 = _145[2:2];
    assign _147 = _145[1:1];
    assign _997 = ~ _117;
    assign _998 = _60 & _997;
    assign _999 = _145 | _998;
    assign _1000 = _86 ? _999 : _996;
    assign _1002 = _79 ? _1001 : _1000;
    assign _52 = _1002;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _145 <= _143;
        else
            _145 <= _52;
    end
    assign _146 = _145[0:0];
    always @* begin
        case (_102)
        0: _154 <= _146;
        1: _154 <= _147;
        2: _154 <= _148;
        3: _154 <= _149;
        4: _154 <= _150;
        5: _154 <= _151;
        6: _154 <= _152;
        default: _154 <= _153;
        endcase
    end
    assign _141 = ~ _126;
    assign _142 = _111 & _141;
    assign _155 = _142 | _154;
    assign _138 = _130[7:7];
    assign _137 = _130[6:6];
    assign _136 = _130[5:5];
    assign _135 = _130[4:4];
    assign _134 = _130[3:3];
    assign _133 = _130[2:2];
    assign _132 = _130[1:1];
    assign _1004 = ~ _60;
    assign _1005 = _1004 & _117;
    assign _1006 = _130 | _1005;
    assign _1007 = _86 ? _1006 : _1003;
    assign _1009 = _79 ? _1008 : _1007;
    assign _53 = _1009;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _130 <= _128;
        else
            _130 <= _53;
    end
    assign _131 = _130[0:0];
    always @* begin
        case (_102)
        0: _139 <= _131;
        1: _139 <= _132;
        2: _139 <= _133;
        3: _139 <= _134;
        4: _139 <= _135;
        5: _139 <= _136;
        6: _139 <= _137;
        default: _139 <= _138;
        endcase
    end
    assign _125 = _117[7:7];
    assign _124 = _117[6:6];
    assign _123 = _117[5:5];
    assign _122 = _117[4:4];
    assign _121 = _117[3:3];
    assign _120 = _117[2:2];
    assign _119 = _117[1:1];
    assign _55 = rst_n;
    assign _57 = clk;
    assign _1010 = _79 ? _60 : _60;
    assign _58 = _1010;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _117 <= _115;
        else
            _117 <= _58;
    end
    assign _118 = _117[0:0];
    always @* begin
        case (_102)
        0: _126 <= _118;
        1: _126 <= _119;
        2: _126 <= _120;
        3: _126 <= _121;
        4: _126 <= _122;
        5: _126 <= _123;
        6: _126 <= _124;
        default: _126 <= _125;
        endcase
    end
    assign _114 = ~ _111;
    assign _127 = _114 & _126;
    assign _140 = _127 | _139;
    assign _156 = _112 ? _155 : _140;
    assign _112 = _62[9:9];
    assign _110 = _60[7:7];
    assign _109 = _60[6:6];
    assign _108 = _60[5:5];
    assign _107 = _60[4:4];
    assign _106 = _60[3:3];
    assign _105 = _60[2:2];
    assign _104 = _60[1:1];
    assign _60 = pins_in;
    assign _103 = _60[0:0];
    assign _102 = _62[6:4];
    always @* begin
        case (_102)
        0: _111 <= _103;
        1: _111 <= _104;
        2: _111 <= _105;
        3: _111 <= _106;
        4: _111 <= _107;
        5: _111 <= _108;
        6: _111 <= _109;
        default: _111 <= _110;
        endcase
    end
    assign _113 = _111 == _112;
    assign _101 = _62[8:7];
    always @* begin
        case (_101)
        0: _158 <= _113;
        1: _158 <= _156;
        2: _158 <= _84;
        default: _158 <= _157;
        endcase
    end
    assign _159 = ~ _158;
    assign _62 = sram_dout;
    assign _97 = _62[15:13];
    assign _99 = _97 == _98;
    assign _100 = _95 & _99;
    assign _160 = _100 & _159;
    assign _173 = _160 | _172;
    assign _1027 = _173 ? _95 : _1026;
    assign _1029 = _96 ? _1028 : _1027;
    assign _1030 = _92 ? _95 : _1029;
    assign _1031 = _86 ? _95 : _1030;
    assign _1033 = _79 ? _1032 : _1031;
    assign _63 = _1033;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _95 <= _93;
        else
            _95 <= _63;
    end
    assign _96 = ~ _95;
    assign _1056 = _96 ? _1049 : _1055;
    assign _91 = _89 == _90;
    assign _92 = ~ _91;
    assign _1057 = _92 ? _1049 : _1056;
    assign _1058 = _86 ? _1049 : _1057;
    assign _1060 = _79 ? _1059 : _1058;
    assign _64 = _1060;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _83 <= _81;
        else
            _83 <= _64;
    end
    assign _84 = _83[16:16];
    assign _85 = ~ _84;
    assign _66 = cfg_reg;
    assign _80 = _66[13:13];
    assign _86 = _80 & _85;
    assign _1077 = _86 ? _89 : _1076;
    assign _79 = ~ _78;
    assign _1079 = _79 ? _1078 : _1077;
    assign _67 = _1079;
    always @(posedge _57 or negedge _55) begin
        if (_55 == 0)
            _89 <= _87;
        else
            _89 <= _67;
    end
    assign _255 = _89 == _254;
    assign _256 = ~ _255;
    assign _257 = _256 | _160;
    assign _258 = _257 | _172;
    assign _259 = _258 | _86;
    assign _1080 = ~ _259;
    assign _69 = soft_rst;
    assign _77 = ~ _69;
    assign _71 = run_en;
    assign _78 = _71 & _77;
    assign _1081 = _78 & _1080;
    assign _1083 = _1081 & _1082;

    /* aliases */

    /* output assignments */
    assign sram_ren = _1083;
    assign sram_addr = _76;
    assign pins_out = _648;
    assign pins_oe = _362;
    assign tx_fifo_pop = _284;
    assign rx_fifo_din = _244;
    assign rx_fifo_push = _273;
    assign mbox_out = _237;
    assign irq_out = _220;
    assign stack_ovf = _178;
    assign pc_dbg = _76;

endmodule
module jpe_host (
    sys_status,
    sram1_rdata,
    sram0_rdata,
    pee0_pc,
    pee1_pc,
    pee0_rx_dout,
    pee1_rx_dout,
    host_io_in,
    host_sclk,
    rst_n,
    clk,
    host_cs_n,
    host_io_out,
    host_io_oe,
    sys_ctrl,
    sram_addr,
    sram_wdata,
    sram0_we,
    sram1_we,
    sram0_re,
    sram1_re,
    pee0_cfg,
    pee0_clkdiv,
    pee0_crc_poly,
    pee0_crc_seed,
    pee0_tx_din,
    pee0_tx_push,
    pee0_rx_pop,
    pee1_cfg,
    pee1_clkdiv,
    pee1_crc_poly,
    pee1_crc_seed,
    pee1_tx_din,
    pee1_tx_push,
    pee1_rx_pop
);

    input [7:0] sys_status;
    input [15:0] sram1_rdata;
    input [15:0] sram0_rdata;
    input [8:0] pee0_pc;
    input [8:0] pee1_pc;
    input [7:0] pee0_rx_dout;
    input [7:0] pee1_rx_dout;
    input [3:0] host_io_in;
    input host_sclk;
    input rst_n;
    input clk;
    input host_cs_n;
    output [3:0] host_io_out;
    output [3:0] host_io_oe;
    output [7:0] sys_ctrl;
    output [8:0] sram_addr;
    output [15:0] sram_wdata;
    output sram0_we;
    output sram1_we;
    output sram0_re;
    output sram1_re;
    output [15:0] pee0_cfg;
    output [15:0] pee0_clkdiv;
    output [31:0] pee0_crc_poly;
    output [31:0] pee0_crc_seed;
    output [7:0] pee0_tx_din;
    output pee0_tx_push;
    output pee0_rx_pop;
    output [15:0] pee1_cfg;
    output [15:0] pee1_clkdiv;
    output [31:0] pee1_crc_poly;
    output [31:0] pee1_crc_seed;
    output [7:0] pee1_tx_din;
    output pee1_tx_push;
    output pee1_rx_pop;

    /* signal declarations */
    wire _143 = 1'b0;
    wire _142 = 1'b0;
    wire _135 = 1'b1;
    wire [6:0] _133 = 7'b1000100;
    wire _134;
    wire _136;
    wire _137;
    wire _138;
    wire _139;
    wire _101 = 1'b0;
    wire _140;
    wire _141;
    wire _1;
    reg _144;
    wire _162 = 1'b0;
    wire _161 = 1'b0;
    wire _154 = 1'b1;
    wire _153;
    wire _155;
    wire _156;
    wire _157;
    wire _158;
    wire _145 = 1'b0;
    wire _159;
    wire _160;
    wire _3;
    reg _163;
    wire [7:0] _165 = 8'b00000000;
    wire [7:0] _164 = 8'b00000000;
    wire [6:0] _152 = 7'b1000000;
    wire _167;
    wire [7:0] _168;
    wire [7:0] _169;
    wire [7:0] _170;
    wire [7:0] _171;
    wire [7:0] _172;
    wire [7:0] _173;
    wire [7:0] _5;
    reg [7:0] _166;
    wire [31:0] _175 = 32'b00000000000000000000000000000000;
    wire [7:0] _202;
    wire [7:0] _201;
    wire [7:0] _200;
    wire [31:0] _203;
    wire [7:0] _197;
    wire [7:0] _196;
    wire [7:0] _195;
    wire [31:0] _198;
    wire [7:0] _192;
    wire [7:0] _191;
    wire [7:0] _190;
    wire [31:0] _193;
    wire [7:0] _187;
    wire [7:0] _186;
    wire [7:0] _185;
    wire [31:0] _188;
    wire [6:0] _183 = 7'b0111111;
    wire _184;
    wire [31:0] _189;
    wire [6:0] _181 = 7'b0111110;
    wire _182;
    wire [31:0] _194;
    wire [6:0] _179 = 7'b0111101;
    wire _180;
    wire [31:0] _199;
    wire [6:0] _177 = 7'b0111100;
    wire _178;
    wire [31:0] _204;
    wire [31:0] _205;
    wire [31:0] _206;
    wire [31:0] _207;
    wire [31:0] _208;
    wire [31:0] _209;
    wire [31:0] _7;
    reg [31:0] _176;
    wire [31:0] _211 = 32'b00000000000000000000000000000000;
    wire [7:0] _238;
    wire [7:0] _237;
    wire [7:0] _236;
    wire [31:0] _239;
    wire [7:0] _233;
    wire [7:0] _232;
    wire [7:0] _231;
    wire [31:0] _234;
    wire [7:0] _228;
    wire [7:0] _227;
    wire [7:0] _226;
    wire [31:0] _229;
    wire [7:0] _223;
    wire [7:0] _222;
    wire [7:0] _221;
    wire [31:0] _224;
    wire [6:0] _219 = 7'b0111011;
    wire _220;
    wire [31:0] _225;
    wire [6:0] _217 = 7'b0111010;
    wire _218;
    wire [31:0] _230;
    wire [6:0] _215 = 7'b0111001;
    wire _216;
    wire [31:0] _235;
    wire [6:0] _213 = 7'b0111000;
    wire _214;
    wire [31:0] _240;
    wire [31:0] _241;
    wire [31:0] _242;
    wire [31:0] _243;
    wire [31:0] _244;
    wire [31:0] _245;
    wire [31:0] _9;
    reg [31:0] _212;
    wire [15:0] _247 = 16'b0000000000000000;
    wire [7:0] _256;
    wire [15:0] _257;
    wire [7:0] _253;
    wire [15:0] _254;
    wire [6:0] _251 = 7'b0110101;
    wire _252;
    wire [15:0] _255;
    wire [6:0] _249 = 7'b0110100;
    wire _250;
    wire [15:0] _258;
    wire [15:0] _259;
    wire [15:0] _260;
    wire [15:0] _261;
    wire [15:0] _262;
    wire [15:0] _263;
    wire [15:0] _11;
    reg [15:0] _248;
    wire [15:0] _265 = 16'b0000000000000000;
    wire [15:0] _264 = 16'b0000000000000000;
    wire [7:0] _274;
    wire [15:0] _275;
    wire [7:0] _271;
    wire [15:0] _272;
    wire [6:0] _269 = 7'b0110001;
    wire _270;
    wire [15:0] _273;
    wire [6:0] _267 = 7'b0110000;
    wire _268;
    wire [15:0] _276;
    wire [15:0] _277;
    wire [15:0] _278;
    wire [15:0] _279;
    wire [15:0] _280;
    wire [15:0] _281;
    wire [15:0] _13;
    reg [15:0] _266;
    wire _293 = 1'b0;
    wire _292 = 1'b0;
    wire _285 = 1'b1;
    wire [6:0] _283 = 7'b0100100;
    wire _284;
    wire _286;
    wire _287;
    wire _288;
    wire _289;
    wire _282 = 1'b0;
    wire _290;
    wire _291;
    wire _15;
    reg _294;
    wire _306 = 1'b0;
    wire _305 = 1'b0;
    wire _298 = 1'b1;
    wire _297;
    wire _299;
    wire _300;
    wire _301;
    wire _302;
    wire _295 = 1'b0;
    wire _303;
    wire _304;
    wire _17;
    reg _307;
    wire [7:0] _309 = 8'b00000000;
    wire [7:0] _308 = 8'b00000000;
    wire [6:0] _296 = 7'b0100000;
    wire _311;
    wire [7:0] _312;
    wire [7:0] _313;
    wire [7:0] _314;
    wire [7:0] _315;
    wire [7:0] _316;
    wire [7:0] _317;
    wire [7:0] _19;
    reg [7:0] _310;
    wire [31:0] _318 = 32'b00000000000000000000000000000000;
    wire [31:0] _174 = 32'b11111111111111111111111111111111;
    wire [7:0] _345;
    wire [7:0] _344;
    wire [7:0] _343;
    wire [31:0] _346;
    wire [7:0] _340;
    wire [7:0] _339;
    wire [7:0] _338;
    wire [31:0] _341;
    wire [7:0] _335;
    wire [7:0] _334;
    wire [7:0] _333;
    wire [31:0] _336;
    wire [7:0] _330;
    wire [7:0] _329;
    wire [7:0] _328;
    wire [31:0] _331;
    wire [6:0] _326 = 7'b0011111;
    wire _327;
    wire [31:0] _332;
    wire [6:0] _324 = 7'b0011110;
    wire _325;
    wire [31:0] _337;
    wire [6:0] _322 = 7'b0011101;
    wire _323;
    wire [31:0] _342;
    wire [6:0] _320 = 7'b0011100;
    wire _321;
    wire [31:0] _347;
    wire [31:0] _348;
    wire [31:0] _349;
    wire [31:0] _350;
    wire [31:0] _351;
    wire [31:0] _352;
    wire [31:0] _21;
    reg [31:0] _319;
    wire [31:0] _353 = 32'b00000000000000000000000000000000;
    wire [31:0] _210 = 32'b11101101101110001000001100100000;
    wire [7:0] _380;
    wire [7:0] _379;
    wire [7:0] _378;
    wire [31:0] _381;
    wire [7:0] _375;
    wire [7:0] _374;
    wire [7:0] _373;
    wire [31:0] _376;
    wire [7:0] _370;
    wire [7:0] _369;
    wire [7:0] _368;
    wire [31:0] _371;
    wire [7:0] _365;
    wire [7:0] _364;
    wire [7:0] _363;
    wire [31:0] _366;
    wire [6:0] _361 = 7'b0011011;
    wire _362;
    wire [31:0] _367;
    wire [6:0] _359 = 7'b0011010;
    wire _360;
    wire [31:0] _372;
    wire [6:0] _357 = 7'b0011001;
    wire _358;
    wire [31:0] _377;
    wire [6:0] _355 = 7'b0011000;
    wire _356;
    wire [31:0] _382;
    wire [31:0] _383;
    wire [31:0] _384;
    wire [31:0] _385;
    wire [31:0] _386;
    wire [31:0] _387;
    wire [31:0] _23;
    reg [31:0] _354;
    wire [15:0] _388 = 16'b0000000000000000;
    wire [15:0] _246 = 16'b0000000100000000;
    wire [7:0] _397;
    wire [15:0] _398;
    wire [7:0] _394;
    wire [15:0] _395;
    wire [6:0] _392 = 7'b0010101;
    wire _393;
    wire [15:0] _396;
    wire [6:0] _390 = 7'b0010100;
    wire _391;
    wire [15:0] _399;
    wire [15:0] _400;
    wire [15:0] _401;
    wire [15:0] _402;
    wire [15:0] _403;
    wire [15:0] _404;
    wire [15:0] _25;
    reg [15:0] _389;
    wire [15:0] _406 = 16'b0000000000000000;
    wire [15:0] _405 = 16'b0000000000000000;
    wire [7:0] _415;
    wire [15:0] _416;
    wire [7:0] _412;
    wire [15:0] _413;
    wire [6:0] _410 = 7'b0010001;
    wire _411;
    wire [15:0] _414;
    wire [6:0] _408 = 7'b0010000;
    wire _409;
    wire [15:0] _417;
    wire [15:0] _418;
    wire [15:0] _419;
    wire [15:0] _420;
    wire [15:0] _421;
    wire [15:0] _422;
    wire [15:0] _27;
    reg [15:0] _407;
    wire [15:0] _452 = 16'b0000000000000000;
    wire [15:0] _451 = 16'b0000000000000000;
    wire [7:0] _436 = 8'b00000000;
    wire [7:0] _435 = 8'b00000000;
    wire [7:0] _444;
    wire _439;
    wire [7:0] _445;
    wire [7:0] _446;
    wire [7:0] _447;
    wire [7:0] _448;
    wire [7:0] _449;
    wire [7:0] _450;
    wire [7:0] _33;
    reg [7:0] _437;
    wire [15:0] _455;
    wire [15:0] _456;
    wire _454;
    wire [15:0] _457;
    wire [15:0] _458;
    wire [15:0] _459;
    wire [15:0] _460;
    wire [15:0] _461;
    wire [15:0] _462;
    wire [15:0] _34;
    reg [15:0] _453;
    wire [8:0] _506 = 9'b000000000;
    wire [8:0] _505 = 9'b000000000;
    wire _517;
    wire [8:0] _518;
    wire [7:0] _514;
    wire _513;
    wire [8:0] _515;
    wire _512;
    wire [8:0] _516;
    wire _511;
    wire [8:0] _519;
    wire [8:0] _520;
    wire [8:0] _521;
    wire [8:0] _522;
    wire [8:0] _508 = 9'b000000001;
    wire [8:0] _509;
    wire _430 = 1'b0;
    wire _429 = 1'b0;
    wire _468;
    wire _464;
    wire _469;
    wire _470;
    wire _471;
    wire _472;
    wire _463 = 1'b0;
    wire _473;
    wire _474;
    wire _36;
    reg _431;
    wire _433 = 1'b0;
    wire _432 = 1'b0;
    wire _496;
    wire _441 = 1'b0;
    wire _440 = 1'b0;
    wire _492 = 1'b0;
    wire _486 = 1'b0;
    wire _484 = 1'b0;
    wire _481 = 1'b1;
    wire _480 = 1'b0;
    wire _482;
    wire _479;
    wire _483;
    wire _478;
    wire _485;
    wire [6:0] _475 = 7'b0001000;
    wire _476;
    wire _487;
    wire _488;
    wire _489;
    wire _490;
    wire _491;
    wire _493;
    wire _37;
    reg _442;
    wire _443;
    wire _497;
    wire [6:0] _438 = 7'b0001100;
    wire _495;
    wire _498;
    wire _499;
    wire _500;
    wire _501;
    wire _494 = 1'b0;
    wire _502;
    wire _503;
    wire _38;
    reg _434;
    wire _504;
    wire [8:0] _510;
    wire [8:0] _523;
    wire [8:0] _524;
    wire [8:0] _39;
    reg [8:0] _507;
    wire [3:0] _526 = 4'b0000;
    wire [3:0] _525 = 4'b0000;
    wire [3:0] _536 = 4'b0000;
    wire [3:0] _530 = 4'b1111;
    wire [3:0] _529 = 4'b0010;
    wire [3:0] _531;
    wire [3:0] _528 = 4'b0000;
    wire [3:0] _532;
    wire [3:0] _533;
    wire [3:0] _534;
    wire [3:0] _535;
    wire [3:0] _537;
    wire [3:0] _42;
    reg [3:0] _527;
    wire [3:0] _698 = 4'b0000;
    wire [3:0] _697 = 4'b0000;
    wire [3:0] _703;
    wire [7:0] _642 = 8'b00000000;
    wire [7:0] _641 = 8'b00000000;
    wire [3:0] _653 = 4'b0000;
    wire [3:0] _652;
    wire [7:0] _654;
    wire gnd = 1'b0;
    wire [6:0] _649;
    wire [7:0] _651;
    wire [7:0] _655;
    wire [7:0] _566;
    wire [7:0] _564;
    wire [7:0] _559;
    wire [7:0] _557;
    wire [7:0] _554 = 8'b10100101;
    wire [6:0] _552 = 7'b1000100;
    wire _553;
    wire [7:0] _555;
    wire [6:0] _550 = 7'b0100100;
    wire _551;
    wire [7:0] _556;
    wire [6:0] _548 = 7'b0001111;
    wire _549;
    wire [7:0] _558;
    wire [6:0] _546 = 7'b0001110;
    wire _547;
    wire [7:0] _560;
    wire [6:0] _544 = 7'b0001011;
    wire _545;
    wire [7:0] _565;
    wire [6:0] _542 = 7'b0001010;
    wire _543;
    wire [7:0] _567;
    wire [6:0] _540 = 7'b0000100;
    wire _541;
    wire [7:0] _568;
    wire [6:0] _538 = 7'b0000000;
    wire _539;
    wire [7:0] _569;
    wire [7:0] _44;
    wire _130;
    wire _131;
    wire [7:0] _645;
    wire [7:0] _46;
    wire [7:0] _631;
    wire [15:0] _562 = 16'b0000000000000000;
    wire [15:0] _561 = 16'b0000000000000000;
    wire [15:0] _48;
    wire [15:0] _50;
    wire _466 = 1'b0;
    wire _465 = 1'b0;
    wire _571;
    wire _570;
    wire _572;
    wire _573;
    wire _574;
    wire _575;
    wire _576;
    wire _577;
    wire _51;
    reg _467;
    wire [15:0] _604;
    wire _602 = 1'b0;
    wire _601 = 1'b0;
    wire _424 = 1'b0;
    wire _423 = 1'b0;
    wire _581;
    wire _582;
    wire _579;
    wire _583;
    wire _584;
    wire _585;
    wire _586;
    wire _578 = 1'b0;
    wire _587;
    wire _588;
    wire _52;
    reg _425;
    wire _427 = 1'b0;
    wire _426 = 1'b0;
    wire _591;
    wire _592;
    wire _580;
    wire _593;
    wire [6:0] _477 = 7'b0001001;
    wire _590;
    wire _594;
    wire _595;
    wire _596;
    wire _597;
    wire _589 = 1'b0;
    wire _598;
    wire _599;
    wire _53;
    reg _428;
    wire _600;
    wire _54;
    reg _603;
    wire [15:0] _605;
    wire [15:0] _55;
    reg [15:0] _563;
    wire [7:0] _629;
    wire [8:0] _57;
    wire [7:0] _627;
    wire [8:0] _59;
    wire [7:0] _625;
    wire [7:0] _61;
    wire [7:0] _63;
    wire [7:0] _622 = 8'b10100101;
    wire [6:0] _620 = 7'b1000100;
    wire _621;
    wire [7:0] _623;
    wire [6:0] _618 = 7'b0100100;
    wire _619;
    wire [7:0] _624;
    wire [6:0] _616 = 7'b0001111;
    wire _617;
    wire [7:0] _626;
    wire [6:0] _614 = 7'b0001110;
    wire _615;
    wire [7:0] _628;
    wire [6:0] _612 = 7'b0001011;
    wire _613;
    wire [7:0] _630;
    wire [6:0] _610 = 7'b0001010;
    wire _611;
    wire [7:0] _632;
    wire [6:0] _608 = 7'b0000100;
    wire _609;
    wire [7:0] _633;
    wire [6:0] _606 = 7'b0000000;
    wire _607;
    wire [7:0] _634;
    wire [7:0] _64;
    wire [7:0] _644;
    wire [7:0] _646;
    wire [7:0] _647;
    wire [7:0] _648;
    wire [7:0] _656;
    wire [7:0] _657;
    wire [7:0] _65;
    reg [7:0] _643;
    wire _701;
    wire [1:0] _700 = 2'b00;
    wire [3:0] _702;
    wire [3:0] _704;
    wire _639;
    wire _115 = 1'b0;
    wire _114 = 1'b0;
    wire _691 = 1'b0;
    wire _687 = 1'b1;
    wire _688;
    wire [2:0] _111 = 3'b001;
    wire _112;
    wire [2:0] _109 = 3'b111;
    wire [2:0] _107 = 3'b000;
    wire [2:0] _106 = 3'b000;
    wire [2:0] _663 = 3'b000;
    wire [2:0] _660 = 3'b000;
    wire [2:0] _658 = 3'b001;
    wire [2:0] _659;
    wire [2:0] _661;
    wire [2:0] _662;
    wire [2:0] _664;
    wire [2:0] _66;
    reg [2:0] _108;
    wire _110;
    wire [7:0] _103 = 8'b00000000;
    wire [7:0] _102 = 8'b00000000;
    wire [6:0] _679 = 7'b0000000;
    wire [6:0] _150 = 7'b0000000;
    wire [6:0] _149 = 7'b0000000;
    wire [6:0] _132;
    wire [6:0] _665;
    wire [6:0] _666;
    wire [6:0] _667;
    wire [6:0] _668;
    wire [6:0] _67;
    reg [6:0] _151;
    wire _680;
    wire [7:0] _681;
    wire _147 = 1'b0;
    wire _146 = 1'b0;
    wire [3:0] _127;
    wire [7:0] _128;
    wire [3:0] _123 = 4'b0000;
    wire [3:0] _122 = 4'b0000;
    wire [3:0] _670 = 4'b0000;
    wire [3:0] _669 = 4'b0000;
    wire [3:0] _69;
    wire [3:0] _70;
    reg [3:0] _671;
    wire [3:0] _71;
    reg [3:0] _124;
    wire _125;
    wire [7:0] _119 = 8'b00000000;
    wire [7:0] _118 = 8'b00000000;
    wire [7:0] _672;
    wire [7:0] _673;
    wire [7:0] _72;
    reg [7:0] _120;
    wire [6:0] _121;
    wire [7:0] _126;
    wire [7:0] _129;
    wire _674;
    wire _675;
    wire _676;
    wire _677;
    wire _678;
    wire _73;
    reg _148;
    wire [7:0] _682;
    wire _117;
    wire [7:0] _683;
    wire [7:0] _684;
    wire [7:0] _685;
    wire [7:0] _686;
    wire [7:0] _74;
    reg [7:0] _104;
    wire _105;
    wire _113;
    wire _689;
    wire [1:0] _99 = 2'b01;
    wire [1:0] _98;
    wire _100;
    wire _690;
    wire _692;
    wire _75;
    reg _116;
    wire [1:0] _636 = 2'b10;
    wire [2:0] _96 = 3'b000;
    wire [2:0] _95 = 3'b000;
    wire _77;
    wire [1:0] _693;
    wire [2:0] _694;
    wire [2:0] _78;
    reg [2:0] _97;
    wire [1:0] _635;
    wire _637;
    wire _638;
    wire _640;
    wire [3:0] _705;
    wire vdd = 1'b1;
    wire [1:0] _89 = 2'b00;
    wire [1:0] _88 = 2'b11;
    wire _80;
    wire _82;
    wire _84;
    wire _695;
    wire [1:0] _696;
    wire [1:0] _85;
    reg [1:0] _91;
    wire _92;
    wire _93;
    wire _94;
    wire [3:0] _706;
    wire [3:0] _86;
    reg [3:0] _699;

    /* logic */
    assign _134 = _132 == _133;
    assign _136 = _134 ? _135 : _101;
    assign _137 = _131 ? _136 : _101;
    assign _138 = _117 ? _137 : _101;
    assign _139 = _113 ? _138 : _101;
    assign _140 = _100 ? _139 : _101;
    assign _141 = _94 ? _101 : _140;
    assign _1 = _141;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _144 <= _142;
        else
            _144 <= _1;
    end
    assign _153 = _151 == _152;
    assign _155 = _153 ? _154 : _145;
    assign _156 = _148 ? _155 : _145;
    assign _157 = _117 ? _145 : _156;
    assign _158 = _113 ? _157 : _145;
    assign _159 = _100 ? _158 : _145;
    assign _160 = _94 ? _145 : _159;
    assign _3 = _160;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _163 <= _161;
        else
            _163 <= _3;
    end
    assign _167 = _151 == _152;
    assign _168 = _167 ? _129 : _166;
    assign _169 = _148 ? _168 : _166;
    assign _170 = _117 ? _166 : _169;
    assign _171 = _113 ? _170 : _166;
    assign _172 = _100 ? _171 : _166;
    assign _173 = _94 ? _166 : _172;
    assign _5 = _173;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _166 <= _164;
        else
            _166 <= _5;
    end
    assign _202 = _176[15:8];
    assign _201 = _176[23:16];
    assign _200 = _176[31:24];
    assign _203 = { _200, _201, _202, _129 };
    assign _197 = _176[7:0];
    assign _196 = _176[23:16];
    assign _195 = _176[31:24];
    assign _198 = { _195, _196, _129, _197 };
    assign _192 = _176[7:0];
    assign _191 = _176[15:8];
    assign _190 = _176[31:24];
    assign _193 = { _190, _129, _191, _192 };
    assign _187 = _176[7:0];
    assign _186 = _176[15:8];
    assign _185 = _176[23:16];
    assign _188 = { _129, _185, _186, _187 };
    assign _184 = _151 == _183;
    assign _189 = _184 ? _188 : _176;
    assign _182 = _151 == _181;
    assign _194 = _182 ? _193 : _189;
    assign _180 = _151 == _179;
    assign _199 = _180 ? _198 : _194;
    assign _178 = _151 == _177;
    assign _204 = _178 ? _203 : _199;
    assign _205 = _148 ? _204 : _176;
    assign _206 = _117 ? _176 : _205;
    assign _207 = _113 ? _206 : _176;
    assign _208 = _100 ? _207 : _176;
    assign _209 = _94 ? _176 : _208;
    assign _7 = _209;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _176 <= _174;
        else
            _176 <= _7;
    end
    assign _238 = _212[15:8];
    assign _237 = _212[23:16];
    assign _236 = _212[31:24];
    assign _239 = { _236, _237, _238, _129 };
    assign _233 = _212[7:0];
    assign _232 = _212[23:16];
    assign _231 = _212[31:24];
    assign _234 = { _231, _232, _129, _233 };
    assign _228 = _212[7:0];
    assign _227 = _212[15:8];
    assign _226 = _212[31:24];
    assign _229 = { _226, _129, _227, _228 };
    assign _223 = _212[7:0];
    assign _222 = _212[15:8];
    assign _221 = _212[23:16];
    assign _224 = { _129, _221, _222, _223 };
    assign _220 = _151 == _219;
    assign _225 = _220 ? _224 : _212;
    assign _218 = _151 == _217;
    assign _230 = _218 ? _229 : _225;
    assign _216 = _151 == _215;
    assign _235 = _216 ? _234 : _230;
    assign _214 = _151 == _213;
    assign _240 = _214 ? _239 : _235;
    assign _241 = _148 ? _240 : _212;
    assign _242 = _117 ? _212 : _241;
    assign _243 = _113 ? _242 : _212;
    assign _244 = _100 ? _243 : _212;
    assign _245 = _94 ? _212 : _244;
    assign _9 = _245;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _212 <= _210;
        else
            _212 <= _9;
    end
    assign _256 = _248[15:8];
    assign _257 = { _256, _129 };
    assign _253 = _248[7:0];
    assign _254 = { _129, _253 };
    assign _252 = _151 == _251;
    assign _255 = _252 ? _254 : _248;
    assign _250 = _151 == _249;
    assign _258 = _250 ? _257 : _255;
    assign _259 = _148 ? _258 : _248;
    assign _260 = _117 ? _248 : _259;
    assign _261 = _113 ? _260 : _248;
    assign _262 = _100 ? _261 : _248;
    assign _263 = _94 ? _248 : _262;
    assign _11 = _263;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _248 <= _246;
        else
            _248 <= _11;
    end
    assign _274 = _266[15:8];
    assign _275 = { _274, _129 };
    assign _271 = _266[7:0];
    assign _272 = { _129, _271 };
    assign _270 = _151 == _269;
    assign _273 = _270 ? _272 : _266;
    assign _268 = _151 == _267;
    assign _276 = _268 ? _275 : _273;
    assign _277 = _148 ? _276 : _266;
    assign _278 = _117 ? _266 : _277;
    assign _279 = _113 ? _278 : _266;
    assign _280 = _100 ? _279 : _266;
    assign _281 = _94 ? _266 : _280;
    assign _13 = _281;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _266 <= _264;
        else
            _266 <= _13;
    end
    assign _284 = _132 == _283;
    assign _286 = _284 ? _285 : _282;
    assign _287 = _131 ? _286 : _282;
    assign _288 = _117 ? _287 : _282;
    assign _289 = _113 ? _288 : _282;
    assign _290 = _100 ? _289 : _282;
    assign _291 = _94 ? _282 : _290;
    assign _15 = _291;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _294 <= _292;
        else
            _294 <= _15;
    end
    assign _297 = _151 == _296;
    assign _299 = _297 ? _298 : _295;
    assign _300 = _148 ? _299 : _295;
    assign _301 = _117 ? _295 : _300;
    assign _302 = _113 ? _301 : _295;
    assign _303 = _100 ? _302 : _295;
    assign _304 = _94 ? _295 : _303;
    assign _17 = _304;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _307 <= _305;
        else
            _307 <= _17;
    end
    assign _311 = _151 == _296;
    assign _312 = _311 ? _129 : _310;
    assign _313 = _148 ? _312 : _310;
    assign _314 = _117 ? _310 : _313;
    assign _315 = _113 ? _314 : _310;
    assign _316 = _100 ? _315 : _310;
    assign _317 = _94 ? _310 : _316;
    assign _19 = _317;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _310 <= _308;
        else
            _310 <= _19;
    end
    assign _345 = _319[15:8];
    assign _344 = _319[23:16];
    assign _343 = _319[31:24];
    assign _346 = { _343, _344, _345, _129 };
    assign _340 = _319[7:0];
    assign _339 = _319[23:16];
    assign _338 = _319[31:24];
    assign _341 = { _338, _339, _129, _340 };
    assign _335 = _319[7:0];
    assign _334 = _319[15:8];
    assign _333 = _319[31:24];
    assign _336 = { _333, _129, _334, _335 };
    assign _330 = _319[7:0];
    assign _329 = _319[15:8];
    assign _328 = _319[23:16];
    assign _331 = { _129, _328, _329, _330 };
    assign _327 = _151 == _326;
    assign _332 = _327 ? _331 : _319;
    assign _325 = _151 == _324;
    assign _337 = _325 ? _336 : _332;
    assign _323 = _151 == _322;
    assign _342 = _323 ? _341 : _337;
    assign _321 = _151 == _320;
    assign _347 = _321 ? _346 : _342;
    assign _348 = _148 ? _347 : _319;
    assign _349 = _117 ? _319 : _348;
    assign _350 = _113 ? _349 : _319;
    assign _351 = _100 ? _350 : _319;
    assign _352 = _94 ? _319 : _351;
    assign _21 = _352;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _319 <= _174;
        else
            _319 <= _21;
    end
    assign _380 = _354[15:8];
    assign _379 = _354[23:16];
    assign _378 = _354[31:24];
    assign _381 = { _378, _379, _380, _129 };
    assign _375 = _354[7:0];
    assign _374 = _354[23:16];
    assign _373 = _354[31:24];
    assign _376 = { _373, _374, _129, _375 };
    assign _370 = _354[7:0];
    assign _369 = _354[15:8];
    assign _368 = _354[31:24];
    assign _371 = { _368, _129, _369, _370 };
    assign _365 = _354[7:0];
    assign _364 = _354[15:8];
    assign _363 = _354[23:16];
    assign _366 = { _129, _363, _364, _365 };
    assign _362 = _151 == _361;
    assign _367 = _362 ? _366 : _354;
    assign _360 = _151 == _359;
    assign _372 = _360 ? _371 : _367;
    assign _358 = _151 == _357;
    assign _377 = _358 ? _376 : _372;
    assign _356 = _151 == _355;
    assign _382 = _356 ? _381 : _377;
    assign _383 = _148 ? _382 : _354;
    assign _384 = _117 ? _354 : _383;
    assign _385 = _113 ? _384 : _354;
    assign _386 = _100 ? _385 : _354;
    assign _387 = _94 ? _354 : _386;
    assign _23 = _387;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _354 <= _210;
        else
            _354 <= _23;
    end
    assign _397 = _389[15:8];
    assign _398 = { _397, _129 };
    assign _394 = _389[7:0];
    assign _395 = { _129, _394 };
    assign _393 = _151 == _392;
    assign _396 = _393 ? _395 : _389;
    assign _391 = _151 == _390;
    assign _399 = _391 ? _398 : _396;
    assign _400 = _148 ? _399 : _389;
    assign _401 = _117 ? _389 : _400;
    assign _402 = _113 ? _401 : _389;
    assign _403 = _100 ? _402 : _389;
    assign _404 = _94 ? _389 : _403;
    assign _25 = _404;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _389 <= _246;
        else
            _389 <= _25;
    end
    assign _415 = _407[15:8];
    assign _416 = { _415, _129 };
    assign _412 = _407[7:0];
    assign _413 = { _129, _412 };
    assign _411 = _151 == _410;
    assign _414 = _411 ? _413 : _407;
    assign _409 = _151 == _408;
    assign _417 = _409 ? _416 : _414;
    assign _418 = _148 ? _417 : _407;
    assign _419 = _117 ? _407 : _418;
    assign _420 = _113 ? _419 : _407;
    assign _421 = _100 ? _420 : _407;
    assign _422 = _94 ? _407 : _421;
    assign _27 = _422;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _407 <= _405;
        else
            _407 <= _27;
    end
    assign _444 = _443 ? _129 : _437;
    assign _439 = _151 == _438;
    assign _445 = _439 ? _444 : _437;
    assign _446 = _148 ? _445 : _437;
    assign _447 = _117 ? _437 : _446;
    assign _448 = _113 ? _447 : _437;
    assign _449 = _100 ? _448 : _437;
    assign _450 = _94 ? _437 : _449;
    assign _33 = _450;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _437 <= _435;
        else
            _437 <= _33;
    end
    assign _455 = { _129, _437 };
    assign _456 = _443 ? _453 : _455;
    assign _454 = _151 == _438;
    assign _457 = _454 ? _456 : _453;
    assign _458 = _148 ? _457 : _453;
    assign _459 = _117 ? _453 : _458;
    assign _460 = _113 ? _459 : _453;
    assign _461 = _100 ? _460 : _453;
    assign _462 = _94 ? _453 : _461;
    assign _34 = _462;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _453 <= _451;
        else
            _453 <= _34;
    end
    assign _517 = _507[8:8];
    assign _518 = { _517, _129 };
    assign _514 = _507[7:0];
    assign _513 = _129[0:0];
    assign _515 = { _513, _514 };
    assign _512 = _151 == _477;
    assign _516 = _512 ? _515 : _510;
    assign _511 = _151 == _475;
    assign _519 = _511 ? _518 : _516;
    assign _520 = _148 ? _519 : _510;
    assign _521 = _117 ? _510 : _520;
    assign _522 = _113 ? _521 : _510;
    assign _509 = _507 + _508;
    assign _468 = _443 ? _463 : _467;
    assign _464 = _151 == _438;
    assign _469 = _464 ? _468 : _463;
    assign _470 = _148 ? _469 : _463;
    assign _471 = _117 ? _463 : _470;
    assign _472 = _113 ? _471 : _463;
    assign _473 = _100 ? _472 : _463;
    assign _474 = _94 ? _463 : _473;
    assign _36 = _474;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _431 <= _429;
        else
            _431 <= _36;
    end
    assign _496 = ~ _467;
    assign _482 = _443 ? _481 : _480;
    assign _479 = _151 == _438;
    assign _483 = _479 ? _482 : _442;
    assign _478 = _151 == _477;
    assign _485 = _478 ? _484 : _483;
    assign _476 = _151 == _475;
    assign _487 = _476 ? _486 : _485;
    assign _488 = _148 ? _487 : _442;
    assign _489 = _117 ? _442 : _488;
    assign _490 = _113 ? _489 : _442;
    assign _491 = _100 ? _490 : _442;
    assign _493 = _94 ? _492 : _491;
    assign _37 = _493;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _442 <= _440;
        else
            _442 <= _37;
    end
    assign _443 = ~ _442;
    assign _497 = _443 ? _494 : _496;
    assign _495 = _151 == _438;
    assign _498 = _495 ? _497 : _494;
    assign _499 = _148 ? _498 : _494;
    assign _500 = _117 ? _494 : _499;
    assign _501 = _113 ? _500 : _494;
    assign _502 = _100 ? _501 : _494;
    assign _503 = _94 ? _494 : _502;
    assign _38 = _503;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _434 <= _432;
        else
            _434 <= _38;
    end
    assign _504 = _434 | _431;
    assign _510 = _504 ? _509 : _507;
    assign _523 = _100 ? _522 : _510;
    assign _524 = _94 ? _510 : _523;
    assign _39 = _524;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _507 <= _505;
        else
            _507 <= _39;
    end
    assign _531 = _105 ? _530 : _529;
    assign _532 = _131 ? _531 : _528;
    assign _533 = _117 ? _532 : _527;
    assign _534 = _113 ? _533 : _527;
    assign _535 = _100 ? _534 : _527;
    assign _537 = _94 ? _536 : _535;
    assign _42 = _537;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _527 <= _525;
        else
            _527 <= _42;
    end
    assign _703 = _643[7:4];
    assign _652 = _643[3:0];
    assign _654 = { _652, _653 };
    assign _649 = _643[6:0];
    assign _651 = { _649, gnd };
    assign _655 = _105 ? _654 : _651;
    assign _566 = _563[7:0];
    assign _564 = _563[15:8];
    assign _559 = _57[7:0];
    assign _557 = _59[7:0];
    assign _553 = _132 == _552;
    assign _555 = _553 ? _63 : _554;
    assign _551 = _132 == _550;
    assign _556 = _551 ? _61 : _555;
    assign _549 = _132 == _548;
    assign _558 = _549 ? _557 : _556;
    assign _547 = _132 == _546;
    assign _560 = _547 ? _559 : _558;
    assign _545 = _132 == _544;
    assign _565 = _545 ? _564 : _560;
    assign _543 = _132 == _542;
    assign _567 = _543 ? _566 : _565;
    assign _541 = _132 == _540;
    assign _568 = _541 ? _46 : _567;
    assign _539 = _132 == _538;
    assign _569 = _539 ? _104 : _568;
    assign _44 = _569;
    assign _130 = _129[7:7];
    assign _131 = ~ _130;
    assign _645 = _131 ? _44 : _643;
    assign _46 = sys_status;
    assign _631 = _563[7:0];
    assign _48 = sram1_rdata;
    assign _50 = sram0_rdata;
    assign _571 = _129[1:1];
    assign _570 = _151 == _477;
    assign _572 = _570 ? _571 : _467;
    assign _573 = _148 ? _572 : _467;
    assign _574 = _117 ? _467 : _573;
    assign _575 = _113 ? _574 : _467;
    assign _576 = _100 ? _575 : _467;
    assign _577 = _94 ? _467 : _576;
    assign _51 = _577;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _467 <= _465;
        else
            _467 <= _51;
    end
    assign _604 = _467 ? _48 : _50;
    assign _581 = _129[1:1];
    assign _582 = _580 ? _581 : _578;
    assign _579 = _151 == _477;
    assign _583 = _579 ? _582 : _578;
    assign _584 = _148 ? _583 : _578;
    assign _585 = _117 ? _578 : _584;
    assign _586 = _113 ? _585 : _578;
    assign _587 = _100 ? _586 : _578;
    assign _588 = _94 ? _578 : _587;
    assign _52 = _588;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _425 <= _423;
        else
            _425 <= _52;
    end
    assign _591 = _129[1:1];
    assign _592 = ~ _591;
    assign _580 = _129[7:7];
    assign _593 = _580 ? _592 : _589;
    assign _590 = _151 == _477;
    assign _594 = _590 ? _593 : _589;
    assign _595 = _148 ? _594 : _589;
    assign _596 = _117 ? _589 : _595;
    assign _597 = _113 ? _596 : _589;
    assign _598 = _100 ? _597 : _589;
    assign _599 = _94 ? _589 : _598;
    assign _53 = _599;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _428 <= _426;
        else
            _428 <= _53;
    end
    assign _600 = _428 | _425;
    assign _54 = _600;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _603 <= _601;
        else
            _603 <= _54;
    end
    assign _605 = _603 ? _604 : _563;
    assign _55 = _605;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _563 <= _561;
        else
            _563 <= _55;
    end
    assign _629 = _563[15:8];
    assign _57 = pee0_pc;
    assign _627 = _57[7:0];
    assign _59 = pee1_pc;
    assign _625 = _59[7:0];
    assign _61 = pee0_rx_dout;
    assign _63 = pee1_rx_dout;
    assign _621 = _151 == _620;
    assign _623 = _621 ? _63 : _622;
    assign _619 = _151 == _618;
    assign _624 = _619 ? _61 : _623;
    assign _617 = _151 == _616;
    assign _626 = _617 ? _625 : _624;
    assign _615 = _151 == _614;
    assign _628 = _615 ? _627 : _626;
    assign _613 = _151 == _612;
    assign _630 = _613 ? _629 : _628;
    assign _611 = _151 == _610;
    assign _632 = _611 ? _631 : _630;
    assign _609 = _151 == _608;
    assign _633 = _609 ? _46 : _632;
    assign _607 = _151 == _606;
    assign _634 = _607 ? _104 : _633;
    assign _64 = _634;
    assign _644 = _148 ? _643 : _64;
    assign _646 = _117 ? _645 : _644;
    assign _647 = _113 ? _646 : _643;
    assign _648 = _100 ? _647 : _643;
    assign _656 = _640 ? _655 : _648;
    assign _657 = _94 ? _643 : _656;
    assign _65 = _657;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _643 <= _641;
        else
            _643 <= _65;
    end
    assign _701 = _643[7:7];
    assign _702 = { _700, _701, gnd };
    assign _704 = _105 ? _703 : _702;
    assign _639 = ~ _148;
    assign _688 = _117 ? _687 : _116;
    assign _112 = _108 == _111;
    assign _659 = _108 + _658;
    assign _661 = _113 ? _660 : _659;
    assign _662 = _100 ? _661 : _108;
    assign _664 = _94 ? _663 : _662;
    assign _66 = _664;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _108 <= _106;
        else
            _108 <= _66;
    end
    assign _110 = _108 == _109;
    assign _132 = _129[6:0];
    assign _665 = _117 ? _132 : _151;
    assign _666 = _113 ? _665 : _151;
    assign _667 = _100 ? _666 : _151;
    assign _668 = _94 ? _151 : _667;
    assign _67 = _668;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _151 <= _149;
        else
            _151 <= _67;
    end
    assign _680 = _151 == _679;
    assign _681 = _680 ? _129 : _104;
    assign _127 = _120[3:0];
    assign _128 = { _127, _124 };
    assign _69 = host_io_in;
    assign _70 = _69;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _671 <= _669;
        else
            _671 <= _70;
    end
    assign _71 = _671;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _124 <= _122;
        else
            _124 <= _71;
    end
    assign _125 = _124[0:0];
    assign _672 = _100 ? _129 : _120;
    assign _673 = _94 ? _120 : _672;
    assign _72 = _673;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _120 <= _118;
        else
            _120 <= _72;
    end
    assign _121 = _120[6:0];
    assign _126 = { _121, _125 };
    assign _129 = _105 ? _128 : _126;
    assign _674 = _129[7:7];
    assign _675 = _117 ? _674 : _148;
    assign _676 = _113 ? _675 : _148;
    assign _677 = _100 ? _676 : _148;
    assign _678 = _94 ? _148 : _677;
    assign _73 = _678;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _148 <= _146;
        else
            _148 <= _73;
    end
    assign _682 = _148 ? _681 : _104;
    assign _117 = ~ _116;
    assign _683 = _117 ? _104 : _682;
    assign _684 = _113 ? _683 : _104;
    assign _685 = _100 ? _684 : _104;
    assign _686 = _94 ? _104 : _685;
    assign _74 = _686;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _104 <= _102;
        else
            _104 <= _74;
    end
    assign _105 = _104[5:5];
    assign _113 = _105 ? _112 : _110;
    assign _689 = _113 ? _688 : _116;
    assign _98 = _97[2:1];
    assign _100 = _98 == _99;
    assign _690 = _100 ? _689 : _116;
    assign _692 = _94 ? _691 : _690;
    assign _75 = _692;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _116 <= _114;
        else
            _116 <= _75;
    end
    assign _77 = host_sclk;
    assign _693 = _97[1:0];
    assign _694 = { _693, _77 };
    assign _78 = _694;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _97 <= _95;
        else
            _97 <= _78;
    end
    assign _635 = _97[2:1];
    assign _637 = _635 == _636;
    assign _638 = _637 & _116;
    assign _640 = _638 & _639;
    assign _705 = _640 ? _704 : _699;
    assign _80 = rst_n;
    assign _82 = clk;
    assign _84 = host_cs_n;
    assign _695 = _91[0:0];
    assign _696 = { _695, _84 };
    assign _85 = _696;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _91 <= _88;
        else
            _91 <= _85;
    end
    assign _92 = _91[1:1];
    assign _93 = ~ _92;
    assign _94 = ~ _93;
    assign _706 = _94 ? _699 : _705;
    assign _86 = _706;
    always @(posedge _82 or negedge _80) begin
        if (_80 == 0)
            _699 <= _697;
        else
            _699 <= _86;
    end

    /* aliases */

    /* output assignments */
    assign host_io_out = _699;
    assign host_io_oe = _527;
    assign sys_ctrl = _104;
    assign sram_addr = _507;
    assign sram_wdata = _453;
    assign sram0_we = _434;
    assign sram1_we = _431;
    assign sram0_re = _428;
    assign sram1_re = _425;
    assign pee0_cfg = _407;
    assign pee0_clkdiv = _389;
    assign pee0_crc_poly = _354;
    assign pee0_crc_seed = _319;
    assign pee0_tx_din = _310;
    assign pee0_tx_push = _307;
    assign pee0_rx_pop = _294;
    assign pee1_cfg = _266;
    assign pee1_clkdiv = _248;
    assign pee1_crc_poly = _212;
    assign pee1_crc_seed = _176;
    assign pee1_tx_din = _166;
    assign pee1_tx_push = _163;
    assign pee1_rx_pop = _144;

endmodule
module jpe_fifo (
    din,
    rst_n,
    clk,
    push,
    pop,
    clear,
    dout,
    empty,
    full
);

    input [7:0] din;
    input rst_n;
    input clk;
    input push;
    input pop;
    input clear;
    output [7:0] dout;
    output empty;
    output full;

    /* signal declarations */
    wire [7:0] _49 = 8'b00000000;
    wire [7:0] _48 = 8'b00000000;
    wire [3:0] _54 = 4'b1111;
    wire _55;
    wire [7:0] _56;
    wire [7:0] _57;
    wire [7:0] _58;
    wire [7:0] _3;
    reg [7:0] _50;
    wire [7:0] _60 = 8'b00000000;
    wire [7:0] _59 = 8'b00000000;
    wire [3:0] _62 = 4'b1110;
    wire _63;
    wire [7:0] _64;
    wire [7:0] _65;
    wire [7:0] _66;
    wire [7:0] _4;
    reg [7:0] _61;
    wire [7:0] _68 = 8'b00000000;
    wire [7:0] _67 = 8'b00000000;
    wire [3:0] _70 = 4'b1101;
    wire _71;
    wire [7:0] _72;
    wire [7:0] _73;
    wire [7:0] _74;
    wire [7:0] _5;
    reg [7:0] _69;
    wire [7:0] _76 = 8'b00000000;
    wire [7:0] _75 = 8'b00000000;
    wire [3:0] _78 = 4'b1100;
    wire _79;
    wire [7:0] _80;
    wire [7:0] _81;
    wire [7:0] _82;
    wire [7:0] _6;
    reg [7:0] _77;
    wire [7:0] _84 = 8'b00000000;
    wire [7:0] _83 = 8'b00000000;
    wire [3:0] _86 = 4'b1011;
    wire _87;
    wire [7:0] _88;
    wire [7:0] _89;
    wire [7:0] _90;
    wire [7:0] _7;
    reg [7:0] _85;
    wire [7:0] _92 = 8'b00000000;
    wire [7:0] _91 = 8'b00000000;
    wire [3:0] _94 = 4'b1010;
    wire _95;
    wire [7:0] _96;
    wire [7:0] _97;
    wire [7:0] _98;
    wire [7:0] _8;
    reg [7:0] _93;
    wire [7:0] _100 = 8'b00000000;
    wire [7:0] _99 = 8'b00000000;
    wire [3:0] _102 = 4'b1001;
    wire _103;
    wire [7:0] _104;
    wire [7:0] _105;
    wire [7:0] _106;
    wire [7:0] _9;
    reg [7:0] _101;
    wire [7:0] _108 = 8'b00000000;
    wire [7:0] _107 = 8'b00000000;
    wire [3:0] _110 = 4'b1000;
    wire _111;
    wire [7:0] _112;
    wire [7:0] _113;
    wire [7:0] _114;
    wire [7:0] _10;
    reg [7:0] _109;
    wire [7:0] _116 = 8'b00000000;
    wire [7:0] _115 = 8'b00000000;
    wire [3:0] _118 = 4'b0111;
    wire _119;
    wire [7:0] _120;
    wire [7:0] _121;
    wire [7:0] _122;
    wire [7:0] _11;
    reg [7:0] _117;
    wire [7:0] _124 = 8'b00000000;
    wire [7:0] _123 = 8'b00000000;
    wire [3:0] _126 = 4'b0110;
    wire _127;
    wire [7:0] _128;
    wire [7:0] _129;
    wire [7:0] _130;
    wire [7:0] _12;
    reg [7:0] _125;
    wire [7:0] _132 = 8'b00000000;
    wire [7:0] _131 = 8'b00000000;
    wire [3:0] _134 = 4'b0101;
    wire _135;
    wire [7:0] _136;
    wire [7:0] _137;
    wire [7:0] _138;
    wire [7:0] _13;
    reg [7:0] _133;
    wire [7:0] _140 = 8'b00000000;
    wire [7:0] _139 = 8'b00000000;
    wire [3:0] _142 = 4'b0100;
    wire _143;
    wire [7:0] _144;
    wire [7:0] _145;
    wire [7:0] _146;
    wire [7:0] _14;
    reg [7:0] _141;
    wire [7:0] _148 = 8'b00000000;
    wire [7:0] _147 = 8'b00000000;
    wire [3:0] _150 = 4'b0011;
    wire _151;
    wire [7:0] _152;
    wire [7:0] _153;
    wire [7:0] _154;
    wire [7:0] _15;
    reg [7:0] _149;
    wire [7:0] _156 = 8'b00000000;
    wire [7:0] _155 = 8'b00000000;
    wire [3:0] _158 = 4'b0010;
    wire _159;
    wire [7:0] _160;
    wire [7:0] _161;
    wire [7:0] _162;
    wire [7:0] _16;
    reg [7:0] _157;
    wire [7:0] _164 = 8'b00000000;
    wire [7:0] _163 = 8'b00000000;
    wire [3:0] _166 = 4'b0001;
    wire _167;
    wire [7:0] _168;
    wire [7:0] _169;
    wire [7:0] _170;
    wire [7:0] _17;
    reg [7:0] _165;
    wire [7:0] _177 = 8'b00000000;
    wire [7:0] _176 = 8'b00000000;
    wire [7:0] _19;
    wire [3:0] _179 = 4'b0000;
    wire [3:0] _52 = 4'b0000;
    wire [3:0] _51 = 4'b0000;
    wire [3:0] _174 = 4'b0000;
    wire [3:0] _171 = 4'b0001;
    wire [3:0] _172;
    wire [3:0] _173;
    wire [3:0] _175;
    wire [3:0] _20;
    reg [3:0] _53;
    wire _180;
    wire [7:0] _181;
    wire [7:0] _182;
    wire [7:0] _183;
    wire [7:0] _21;
    reg [7:0] _178;
    wire [3:0] _198 = 4'b0000;
    wire [3:0] _197 = 4'b0000;
    wire [3:0] _203 = 4'b0000;
    wire [3:0] _200 = 4'b0001;
    wire [3:0] _201;
    wire [4:0] _41 = 5'b00000;
    wire vdd = 1'b1;
    wire [4:0] _36 = 5'b00000;
    wire [4:0] _35 = 5'b00000;
    wire _23;
    wire _25;
    wire [4:0] _195 = 5'b00000;
    wire [4:0] _192 = 5'b00001;
    wire [4:0] _193;
    wire [4:0] _189 = 5'b00001;
    wire [4:0] _190;
    wire [1:0] _187 = 2'b01;
    wire _188;
    wire [4:0] _191;
    wire [1:0] _185 = 2'b10;
    wire [4:0] _39 = 5'b10000;
    wire _40;
    wire _43;
    wire _46;
    wire _27;
    wire _47;
    wire [1:0] _184;
    wire _186;
    wire [4:0] _194;
    wire [4:0] _196;
    wire [4:0] _28;
    reg [4:0] _38;
    wire _42;
    wire _44;
    wire _30;
    wire _45;
    wire [3:0] _202;
    wire _32;
    wire [3:0] _204;
    wire [3:0] _33;
    reg [3:0] _199;
    reg [7:0] _205;

    /* logic */
    assign _55 = _53 == _54;
    assign _56 = _55 ? _19 : _50;
    assign _57 = _47 ? _56 : _50;
    assign _58 = _32 ? _50 : _57;
    assign _3 = _58;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _50 <= _48;
        else
            _50 <= _3;
    end
    assign _63 = _53 == _62;
    assign _64 = _63 ? _19 : _61;
    assign _65 = _47 ? _64 : _61;
    assign _66 = _32 ? _61 : _65;
    assign _4 = _66;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _61 <= _59;
        else
            _61 <= _4;
    end
    assign _71 = _53 == _70;
    assign _72 = _71 ? _19 : _69;
    assign _73 = _47 ? _72 : _69;
    assign _74 = _32 ? _69 : _73;
    assign _5 = _74;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _69 <= _67;
        else
            _69 <= _5;
    end
    assign _79 = _53 == _78;
    assign _80 = _79 ? _19 : _77;
    assign _81 = _47 ? _80 : _77;
    assign _82 = _32 ? _77 : _81;
    assign _6 = _82;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _77 <= _75;
        else
            _77 <= _6;
    end
    assign _87 = _53 == _86;
    assign _88 = _87 ? _19 : _85;
    assign _89 = _47 ? _88 : _85;
    assign _90 = _32 ? _85 : _89;
    assign _7 = _90;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _85 <= _83;
        else
            _85 <= _7;
    end
    assign _95 = _53 == _94;
    assign _96 = _95 ? _19 : _93;
    assign _97 = _47 ? _96 : _93;
    assign _98 = _32 ? _93 : _97;
    assign _8 = _98;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _93 <= _91;
        else
            _93 <= _8;
    end
    assign _103 = _53 == _102;
    assign _104 = _103 ? _19 : _101;
    assign _105 = _47 ? _104 : _101;
    assign _106 = _32 ? _101 : _105;
    assign _9 = _106;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _101 <= _99;
        else
            _101 <= _9;
    end
    assign _111 = _53 == _110;
    assign _112 = _111 ? _19 : _109;
    assign _113 = _47 ? _112 : _109;
    assign _114 = _32 ? _109 : _113;
    assign _10 = _114;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _109 <= _107;
        else
            _109 <= _10;
    end
    assign _119 = _53 == _118;
    assign _120 = _119 ? _19 : _117;
    assign _121 = _47 ? _120 : _117;
    assign _122 = _32 ? _117 : _121;
    assign _11 = _122;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _117 <= _115;
        else
            _117 <= _11;
    end
    assign _127 = _53 == _126;
    assign _128 = _127 ? _19 : _125;
    assign _129 = _47 ? _128 : _125;
    assign _130 = _32 ? _125 : _129;
    assign _12 = _130;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _125 <= _123;
        else
            _125 <= _12;
    end
    assign _135 = _53 == _134;
    assign _136 = _135 ? _19 : _133;
    assign _137 = _47 ? _136 : _133;
    assign _138 = _32 ? _133 : _137;
    assign _13 = _138;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _133 <= _131;
        else
            _133 <= _13;
    end
    assign _143 = _53 == _142;
    assign _144 = _143 ? _19 : _141;
    assign _145 = _47 ? _144 : _141;
    assign _146 = _32 ? _141 : _145;
    assign _14 = _146;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _141 <= _139;
        else
            _141 <= _14;
    end
    assign _151 = _53 == _150;
    assign _152 = _151 ? _19 : _149;
    assign _153 = _47 ? _152 : _149;
    assign _154 = _32 ? _149 : _153;
    assign _15 = _154;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _149 <= _147;
        else
            _149 <= _15;
    end
    assign _159 = _53 == _158;
    assign _160 = _159 ? _19 : _157;
    assign _161 = _47 ? _160 : _157;
    assign _162 = _32 ? _157 : _161;
    assign _16 = _162;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _157 <= _155;
        else
            _157 <= _16;
    end
    assign _167 = _53 == _166;
    assign _168 = _167 ? _19 : _165;
    assign _169 = _47 ? _168 : _165;
    assign _170 = _32 ? _165 : _169;
    assign _17 = _170;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _165 <= _163;
        else
            _165 <= _17;
    end
    assign _19 = din;
    assign _172 = _53 + _171;
    assign _173 = _47 ? _172 : _53;
    assign _175 = _32 ? _174 : _173;
    assign _20 = _175;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _53 <= _51;
        else
            _53 <= _20;
    end
    assign _180 = _53 == _179;
    assign _181 = _180 ? _19 : _178;
    assign _182 = _47 ? _181 : _178;
    assign _183 = _32 ? _178 : _182;
    assign _21 = _183;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _178 <= _176;
        else
            _178 <= _21;
    end
    assign _201 = _199 + _200;
    assign _23 = rst_n;
    assign _25 = clk;
    assign _193 = _38 + _192;
    assign _190 = _38 - _189;
    assign _188 = _184 == _187;
    assign _191 = _188 ? _190 : _38;
    assign _40 = _38 == _39;
    assign _43 = ~ _40;
    assign _46 = _43 | _45;
    assign _27 = push;
    assign _47 = _27 & _46;
    assign _184 = { _47, _45 };
    assign _186 = _184 == _185;
    assign _194 = _186 ? _193 : _191;
    assign _196 = _32 ? _195 : _194;
    assign _28 = _196;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _38 <= _35;
        else
            _38 <= _28;
    end
    assign _42 = _38 == _41;
    assign _44 = ~ _42;
    assign _30 = pop;
    assign _45 = _30 & _44;
    assign _202 = _45 ? _201 : _199;
    assign _32 = clear;
    assign _204 = _32 ? _203 : _202;
    assign _33 = _204;
    always @(posedge _25 or negedge _23) begin
        if (_23 == 0)
            _199 <= _197;
        else
            _199 <= _33;
    end
    always @* begin
        case (_199)
        0: _205 <= _178;
        1: _205 <= _165;
        2: _205 <= _157;
        3: _205 <= _149;
        4: _205 <= _141;
        5: _205 <= _133;
        6: _205 <= _125;
        7: _205 <= _117;
        8: _205 <= _109;
        9: _205 <= _101;
        10: _205 <= _93;
        11: _205 <= _85;
        12: _205 <= _77;
        13: _205 <= _69;
        14: _205 <= _61;
        default: _205 <= _50;
        endcase
    end

    /* aliases */

    /* output assignments */
    assign dout = _205;
    assign empty = _42;
    assign full = _40;

endmodule
module tt_um_jpe23 (
    uio_in,
    ui_in,
    rst_n,
    clk,
    ena,
    uo_out,
    uio_out,
    uio_oe
);

    input [7:0] uio_in;
    input [7:0] ui_in;
    input rst_n;
    input clk;
    input ena;
    output [7:0] uo_out;
    output [7:0] uio_out;
    output [7:0] uio_oe;

    /* signal declarations */
    wire [3:0] _154;
    wire [7:0] _155;
    wire [3:0] _160;
    wire [1:0] _159;
    wire [1:0] _157;
    wire [7:0] _161;
    wire _218;
    wire [2:0] _217;
    wire [5:0] _156;
    wire [2:0] _216;
    wire [7:0] _162;
    wire [7:0] _3;
    wire _150;
    wire _145;
    wire [7:0] _144;
    wire _136;
    wire _137;
    wire [1:0] _153;
    wire [1:0] _4;
    wire _134;
    wire _135;
    wire _138;
    wire _131 = 1'b0;
    wire _130 = 1'b0;
    wire _129;
    reg _132;
    wire _128;
    wire [1:0] _133;
    wire [1:0] _126;
    wire [7:0] _127;
    wire [31:0] _125;
    wire [31:0] _124;
    wire [15:0] _123;
    wire [15:0] _122;
    wire _121;
    wire _119;
    wire [7:0] _163;
    wire [7:0] _5;
    wire [7:0] _164;
    wire [7:0] _6;
    wire [15:0] _7;
    wire [15:0] _179 = 16'b0000000000000000;
    wire [15:0] _178 = 16'b0000000000000000;
    wire [8:0] _177 = 9'b000000000;
    wire [15:0] _175 = 16'b1111111111111111;
    wire [8:0] _165;
    wire [8:0] _8;
    wire [8:0] _173;
    wire _169;
    wire _166;
    wire _9;
    wire _170;
    wire _167;
    wire _168;
    wire _171;
    wire [15:0] _181;
    wire [15:0] _10;
    wire [15:0] _11;
    wire [8:0] _182;
    wire [8:0] _12;
    wire [8:0] _183;
    wire [8:0] _13;
    wire _184;
    wire _14;
    wire [7:0] _141;
    wire _140;
    wire _139;
    wire [9:0] _143;
    wire _185;
    wire _15;
    wire _186;
    wire _16;
    wire _147;
    wire [7:0] _187;
    wire [7:0] _17;
    wire _188;
    wire _18;
    wire _146;
    wire [9:0] _149;
    wire _189;
    wire _19;
    wire _67;
    wire _190;
    wire _20;
    wire _66;
    wire [1:0] _60 = 2'b00;
    wire [1:0] _59;
    wire _61;
    wire _65;
    wire _191;
    wire _21;
    wire _192;
    wire _22;
    wire _51;
    wire _193;
    wire _23;
    wire [7:0] _194;
    wire [7:0] _24;
    wire _111;
    wire [7:0] _195;
    wire [7:0] _25;
    wire _196;
    wire _26;
    wire _110;
    wire [9:0] _113;
    wire _114;
    wire _109;
    wire _197;
    wire _27;
    wire [7:0] _105;
    wire _104;
    wire _103;
    wire [9:0] _107;
    wire [7:0] _108;
    wire _100;
    wire _101;
    wire [1:0] _117;
    wire [1:0] _28;
    wire _98;
    wire _99;
    wire _102;
    wire [1:0] _63 = 2'b00;
    wire [1:0] _62;
    wire _64;
    wire _95 = 1'b0;
    wire _94 = 1'b0;
    wire _93;
    reg _96;
    wire _92;
    wire [1:0] _97;
    wire [2:0] _90;
    wire [5:0] _87 = 6'b000000;
    wire [5:0] _86 = 6'b000000;
    wire [5:0] _84 = 6'b000000;
    wire [5:0] _83 = 6'b000000;
    wire [5:0] _82;
    reg [5:0] _85;
    reg [5:0] _88;
    wire [2:0] _89;
    wire [3:0] _57 = 4'b0000;
    wire [3:0] _56 = 4'b0000;
    wire [3:0] _54 = 4'b0000;
    wire [3:0] _53 = 4'b0000;
    wire [3:0] _52;
    reg [3:0] _55;
    reg [3:0] _58;
    wire [1:0] _81;
    wire [7:0] _91;
    wire [15:0] _209 = 16'b0000000000000000;
    wire [15:0] _208 = 16'b0000000000000000;
    wire [8:0] _207 = 9'b000000000;
    wire gnd = 1'b0;
    wire [15:0] _206 = 16'b1111111111111111;
    wire [15:0] _174;
    wire [8:0] _172;
    wire [8:0] _198;
    wire [8:0] _29;
    wire [8:0] _205;
    wire _202;
    wire _199;
    wire _30;
    wire _203;
    wire _200;
    wire _201;
    wire _204;
    wire [15:0] _211;
    wire [15:0] _31;
    wire [31:0] _80;
    wire [31:0] _79;
    wire [15:0] _78;
    wire [15:0] _77;
    wire _76;
    wire _73;
    wire _74;
    wire _72;
    wire _75;
    wire [46:0] _116;
    wire _212;
    wire _32;
    wire [7:0] _68;
    wire [7:0] _34;
    wire [3:0] _50;
    wire _49;
    wire [7:0] _36;
    wire _48;
    wire [256:0] _70;
    wire [7:0] _71;
    wire _118;
    wire _120;
    wire [1:0] _44 = 2'b00;
    wire [1:0] _43 = 2'b00;
    wire _38;
    wire vdd = 1'b1;
    wire _213;
    wire [1:0] _214;
    wire [1:0] _39;
    reg [1:0] _46;
    wire _47;
    wire _41;
    wire [46:0] _152;
    wire [5:0] _158;
    wire _215;
    wire [7:0] _219;

    /* logic */
    assign _154 = _70[7:4];
    assign _155 = { _117, _153, _154 };
    assign _160 = _70[3:0];
    assign _159 = _158[5:4];
    assign _157 = _156[5:4];
    assign _161 = { _157, _159, _160 };
    assign _218 = _193 | _212;
    assign _217 = _158[2:0];
    assign _156 = _116[15:10];
    assign _216 = _156[2:0];
    assign _162 = _116[35:28];
    assign _3 = _162;
    assign _150 = _149[9:9];
    assign _145 = _143[8:8];
    assign _144 = _143[7:0];
    assign _136 = _58[0:0];
    assign _137 = ~ _136;
    assign _153 = _152[17:16];
    assign _4 = _153;
    assign _134 = _4[0:0];
    assign _135 = ~ _134;
    assign _138 = _135 & _137;
    assign _129 = _88[0:0];
    always @(posedge _41 or negedge _47) begin
        if (_47 == 0)
            _132 <= _130;
        else
            _132 <= _129;
    end
    assign _128 = _88[0:0];
    assign _133 = { _128, _132 };
    assign _126 = _58[1:0];
    assign _127 = { _126, _88 };
    assign _125 = _70[140:109];
    assign _124 = _70[108:77];
    assign _123 = _70[76:61];
    assign _122 = _70[60:45];
    assign _121 = _71[2:2];
    assign _119 = ~ _73;
    assign _163 = _113[7:0];
    assign _5 = _163;
    assign _164 = _149[7:0];
    assign _6 = _164;
    assign _7 = _31;
    assign _165 = _152[9:1];
    assign _8 = _165;
    assign _173 = _73 ? _172 : _8;
    assign _169 = _70[43:43];
    assign _166 = _152[0:0];
    assign _9 = _166;
    assign _170 = _73 ? _169 : _9;
    assign _167 = _70[41:41];
    assign _168 = _73 & _167;
    assign _171 = _168 | _170;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram0
        ( .A_CLK(_41), .A_MEN(_171), .A_WEN(_168), .A_REN(_170), .A_ADDR(_173), .A_DIN(_174), .A_DLY(vdd), .A_BM(_175), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_177), .A_BIST_DIN(_178), .A_BIST_BM(_179), .A_DOUT(_181[15:0]) );
    assign _10 = _181;
    assign _11 = _10;
    assign _182 = _116[46:38];
    assign _12 = _182;
    assign _183 = _152[46:38];
    assign _13 = _183;
    assign _184 = _152[18:18];
    assign _14 = _184;
    assign _141 = _70[148:141];
    assign _140 = _70[149:149];
    assign _139 = _71[2:2];
    jpe_fifo
        u_pee0_tx_fifo
        ( .clk(_41), .rst_n(_47), .clear(_139), .push(_140), .din(_141), .pop(_14), .full(_143[9:9]), .empty(_143[8:8]), .dout(_143[7:0]) );
    assign _185 = _143[9:9];
    assign _15 = _185;
    assign _186 = _107[9:9];
    assign _16 = _186;
    assign _147 = _70[150:150];
    assign _187 = _152[26:19];
    assign _17 = _187;
    assign _188 = _152[27:27];
    assign _18 = _188;
    assign _146 = _71[2:2];
    jpe_fifo
        u_pee0_rx_fifo
        ( .clk(_41), .rst_n(_47), .clear(_146), .push(_18), .din(_17), .pop(_147), .full(_149[9:9]), .empty(_149[8:8]), .dout(_149[7:0]) );
    assign _189 = _149[8:8];
    assign _19 = _189;
    assign _67 = ~ _19;
    assign _190 = _113[8:8];
    assign _20 = _190;
    assign _66 = ~ _20;
    assign _59 = _58[1:0];
    assign _61 = _59 == _60;
    assign _65 = _61 | _64;
    assign _191 = _116[37:37];
    assign _21 = _191;
    assign _192 = _152[37:37];
    assign _22 = _192;
    assign _51 = _22 | _21;
    assign _193 = _152[36:36];
    assign _23 = _193;
    assign _194 = _152[35:28];
    assign _24 = _194;
    assign _111 = _70[256:256];
    assign _195 = _116[26:19];
    assign _25 = _195;
    assign _196 = _116[27:27];
    assign _26 = _196;
    assign _110 = _71[3:3];
    jpe_fifo
        u_pee1_rx_fifo
        ( .clk(_41), .rst_n(_47), .clear(_110), .push(_26), .din(_25), .pop(_111), .full(_113[9:9]), .empty(_113[8:8]), .dout(_113[7:0]) );
    assign _114 = _113[9:9];
    assign _109 = _107[8:8];
    assign _197 = _116[18:18];
    assign _27 = _197;
    assign _105 = _70[254:247];
    assign _104 = _70[255:255];
    assign _103 = _71[3:3];
    jpe_fifo
        u_pee1_tx_fifo
        ( .clk(_41), .rst_n(_47), .clear(_103), .push(_104), .din(_105), .pop(_27), .full(_107[9:9]), .empty(_107[8:8]), .dout(_107[7:0]) );
    assign _108 = _107[7:0];
    assign _100 = _58[2:2];
    assign _101 = ~ _100;
    assign _117 = _116[17:16];
    assign _28 = _117;
    assign _98 = _28[0:0];
    assign _99 = ~ _98;
    assign _102 = _99 & _101;
    assign _62 = _58[3:2];
    assign _64 = _62 == _63;
    assign _93 = _88[3:3];
    always @(posedge _41 or negedge _47) begin
        if (_47 == 0)
            _96 <= _94;
        else
            _96 <= _93;
    end
    assign _92 = _88[3:3];
    assign _97 = { _92, _96 };
    assign _90 = _88[5:3];
    assign _82 = _36[7:2];
    always @(posedge _41 or negedge _47) begin
        if (_47 == 0)
            _85 <= _83;
        else
            _85 <= _82;
    end
    always @(posedge _41 or negedge _47) begin
        if (_47 == 0)
            _88 <= _86;
        else
            _88 <= _85;
    end
    assign _89 = _88[2:0];
    assign _52 = _34[7:4];
    always @(posedge _41 or negedge _47) begin
        if (_47 == 0)
            _55 <= _53;
        else
            _55 <= _52;
    end
    always @(posedge _41 or negedge _47) begin
        if (_47 == 0)
            _58 <= _56;
        else
            _58 <= _55;
    end
    assign _81 = _58[3:2];
    assign _91 = { _81, _89, _90 };
    assign _174 = _70[40:25];
    assign _172 = _70[24:16];
    assign _198 = _116[9:1];
    assign _29 = _198;
    assign _205 = _73 ? _172 : _29;
    assign _202 = _70[44:44];
    assign _199 = _116[0:0];
    assign _30 = _199;
    assign _203 = _73 ? _202 : _30;
    assign _200 = _70[42:42];
    assign _201 = _73 & _200;
    assign _204 = _201 | _203;
    RM_IHPSG13_1P_512x16_c2_bm_bist
        u_sram1
        ( .A_CLK(_41), .A_MEN(_204), .A_WEN(_201), .A_REN(_203), .A_ADDR(_205), .A_DIN(_174), .A_DLY(vdd), .A_BM(_206), .A_BIST_CLK(gnd), .A_BIST_EN(gnd), .A_BIST_MEN(gnd), .A_BIST_WEN(gnd), .A_BIST_REN(gnd), .A_BIST_ADDR(_207), .A_BIST_DIN(_208), .A_BIST_BM(_209), .A_DOUT(_211[15:0]) );
    assign _31 = _211;
    assign _80 = _70[246:215];
    assign _79 = _70[214:183];
    assign _78 = _70[182:167];
    assign _77 = _70[166:151];
    assign _76 = _71[3:3];
    assign _73 = _71[4:4];
    assign _74 = ~ _73;
    assign _72 = _71[1:1];
    assign _75 = _72 & _74;
    jpe_pee
        u_pee1
        ( .clk(_41), .rst_n(_47), .run_en(_75), .soft_rst(_76), .cfg_reg(_77), .clkdiv_inc(_78), .crc_poly(_79), .crc_seed(_80), .sram_dout(_31), .pins_in(_91), .rx_hist_pair(_97), .se0_detect(_64), .bus_collision(_102), .tx_fifo_dout(_108), .tx_fifo_empty(_109), .rx_fifo_full(_114), .mbox_in(_24), .pc_dbg(_116[46:38]), .stack_ovf(_116[37:37]), .irq_out(_116[36:36]), .mbox_out(_116[35:28]), .rx_fifo_push(_116[27:27]), .rx_fifo_din(_116[26:19]), .tx_fifo_pop(_116[18:18]), .pins_oe(_116[17:16]), .pins_out(_116[15:10]), .sram_addr(_116[9:1]), .sram_ren(_116[0:0]) );
    assign _212 = _116[36:36];
    assign _32 = _212;
    assign _68 = { _32, _23, _51, _65, _66, _67, _16, _15 };
    assign _34 = uio_in;
    assign _50 = _34[3:0];
    assign _49 = _36[1:1];
    assign _36 = ui_in;
    assign _48 = _36[0:0];
    jpe_host
        u_host
        ( .clk(_41), .rst_n(_47), .host_cs_n(_48), .host_sclk(_49), .host_io_in(_50), .sys_status(_68), .pee0_pc(_13), .pee1_pc(_12), .sram0_rdata(_11), .sram1_rdata(_7), .pee0_rx_dout(_6), .pee1_rx_dout(_5), .pee1_rx_pop(_70[256:256]), .pee1_tx_push(_70[255:255]), .pee1_tx_din(_70[254:247]), .pee1_crc_seed(_70[246:215]), .pee1_crc_poly(_70[214:183]), .pee1_clkdiv(_70[182:167]), .pee1_cfg(_70[166:151]), .pee0_rx_pop(_70[150:150]), .pee0_tx_push(_70[149:149]), .pee0_tx_din(_70[148:141]), .pee0_crc_seed(_70[140:109]), .pee0_crc_poly(_70[108:77]), .pee0_clkdiv(_70[76:61]), .pee0_cfg(_70[60:45]), .sram1_re(_70[44:44]), .sram0_re(_70[43:43]), .sram1_we(_70[42:42]), .sram0_we(_70[41:41]), .sram_wdata(_70[40:25]), .sram_addr(_70[24:16]), .sys_ctrl(_70[15:8]), .host_io_oe(_70[7:4]), .host_io_out(_70[3:0]) );
    assign _71 = _70[15:8];
    assign _118 = _71[0:0];
    assign _120 = _118 & _119;
    assign _38 = rst_n;
    assign _213 = _46[0:0];
    assign _214 = { _213, vdd };
    assign _39 = _214;
    always @(posedge _41 or negedge _38) begin
        if (_38 == 0)
            _46 <= _43;
        else
            _46 <= _39;
    end
    assign _47 = _46[1:1];
    assign _41 = clk;
    jpe_pee
        u_pee0
        ( .clk(_41), .rst_n(_47), .run_en(_120), .soft_rst(_121), .cfg_reg(_122), .clkdiv_inc(_123), .crc_poly(_124), .crc_seed(_125), .sram_dout(_10), .pins_in(_127), .rx_hist_pair(_133), .se0_detect(_61), .bus_collision(_138), .tx_fifo_dout(_144), .tx_fifo_empty(_145), .rx_fifo_full(_150), .mbox_in(_3), .pc_dbg(_152[46:38]), .stack_ovf(_152[37:37]), .irq_out(_152[36:36]), .mbox_out(_152[35:28]), .rx_fifo_push(_152[27:27]), .rx_fifo_din(_152[26:19]), .tx_fifo_pop(_152[18:18]), .pins_oe(_152[17:16]), .pins_out(_152[15:10]), .sram_addr(_152[9:1]), .sram_ren(_152[0:0]) );
    assign _158 = _152[15:10];
    assign _215 = _158[3:3];
    assign _219 = { _215, _216, _217, _218 };

    /* aliases */

    /* output assignments */
    assign uo_out = _219;
    assign uio_out = _161;
    assign uio_oe = _155;

endmodule
