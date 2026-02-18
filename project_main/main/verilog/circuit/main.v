/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : main                                                         **
 **                                                                          **
 *****************************************************************************/

module main( Jen1,
             Jen2,
             Jin1,
             Jout,
             R10_1,
             R10_2,
             R11_1,
             R11_2,
             R12_1,
             R12_2,
             R13_1,
             R13_2,
             R14_1,
             R14_2,
             R15_1,
             R15_2,
             R16_1,
             R16_2,
             R17_1,
             R17_2,
             R18_1,
             R18_2,
             R19_1,
             R19_2,
             R1_1,
             R1_2,
             R20_1,
             R20_2,
             R21_1,
             R21_2,
             R22_1,
             R22_2,
             R23_1,
             R23_2,
             R24_1,
             R24_2,
             R25_1,
             R25_2,
             R26_1,
             R26_2,
             R27_1,
             R27_2,
             R28_1,
             R28_2,
             R29_1,
             R29_2,
             R2_1,
             R2_2,
             R30_1,
             R30_2,
             R31_1,
             R31_2,
             R3_1,
             R3_2,
             R4_1,
             R4_2,
             R5_1,
             R5_2,
             R6_1,
             R6_2,
             R7_1,
             R7_2,
             R8_1,
             R8_2,
             R9_1,
             R9_2,
             clk,
             jin2,
             rst );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input        Jen1;
   input        Jen2;
   input [31:0] Jin1;
   input        clk;
   input [31:0] jin2;
   input        rst;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [31:0] Jout;
   output [31:0] R10_1;
   output [31:0] R10_2;
   output [31:0] R11_1;
   output [31:0] R11_2;
   output [31:0] R12_1;
   output [31:0] R12_2;
   output [31:0] R13_1;
   output [31:0] R13_2;
   output [31:0] R14_1;
   output [31:0] R14_2;
   output [31:0] R15_1;
   output [31:0] R15_2;
   output [31:0] R16_1;
   output [31:0] R16_2;
   output [31:0] R17_1;
   output [31:0] R17_2;
   output [31:0] R18_1;
   output [31:0] R18_2;
   output [31:0] R19_1;
   output [31:0] R19_2;
   output [31:0] R1_1;
   output [31:0] R1_2;
   output [31:0] R20_1;
   output [31:0] R20_2;
   output [31:0] R21_1;
   output [31:0] R21_2;
   output [31:0] R22_1;
   output [31:0] R22_2;
   output [31:0] R23_1;
   output [31:0] R23_2;
   output [31:0] R24_1;
   output [31:0] R24_2;
   output [31:0] R25_1;
   output [31:0] R25_2;
   output [31:0] R26_1;
   output [31:0] R26_2;
   output [31:0] R27_1;
   output [31:0] R27_2;
   output [31:0] R28_1;
   output [31:0] R28_2;
   output [31:0] R29_1;
   output [31:0] R29_2;
   output [31:0] R2_1;
   output [31:0] R2_2;
   output [31:0] R30_1;
   output [31:0] R30_2;
   output [31:0] R31_1;
   output [31:0] R31_2;
   output [31:0] R3_1;
   output [31:0] R3_2;
   output [31:0] R4_1;
   output [31:0] R4_2;
   output [31:0] R5_1;
   output [31:0] R5_2;
   output [31:0] R6_1;
   output [31:0] R6_2;
   output [31:0] R7_1;
   output [31:0] R7_2;
   output [31:0] R8_1;
   output [31:0] R8_2;
   output [31:0] R9_1;
   output [31:0] R9_2;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus10;
   wire [31:0] s_logisimBus100;
   wire [31:0] s_logisimBus101;
   wire [31:0] s_logisimBus102;
   wire [31:0] s_logisimBus103;
   wire [31:0] s_logisimBus104;
   wire [31:0] s_logisimBus11;
   wire [31:0] s_logisimBus12;
   wire [31:0] s_logisimBus13;
   wire [31:0] s_logisimBus15;
   wire [31:0] s_logisimBus16;
   wire [31:0] s_logisimBus18;
   wire [31:0] s_logisimBus19;
   wire [31:0] s_logisimBus21;
   wire [31:0] s_logisimBus23;
   wire [31:0] s_logisimBus25;
   wire [31:0] s_logisimBus26;
   wire [31:0] s_logisimBus27;
   wire [31:0] s_logisimBus28;
   wire [31:0] s_logisimBus29;
   wire [31:0] s_logisimBus3;
   wire [31:0] s_logisimBus30;
   wire [31:0] s_logisimBus31;
   wire [31:0] s_logisimBus32;
   wire [31:0] s_logisimBus33;
   wire [31:0] s_logisimBus34;
   wire [31:0] s_logisimBus35;
   wire [31:0] s_logisimBus36;
   wire [31:0] s_logisimBus37;
   wire [31:0] s_logisimBus38;
   wire [31:0] s_logisimBus39;
   wire [31:0] s_logisimBus40;
   wire [31:0] s_logisimBus41;
   wire [31:0] s_logisimBus42;
   wire [31:0] s_logisimBus45;
   wire [31:0] s_logisimBus50;
   wire [31:0] s_logisimBus51;
   wire [31:0] s_logisimBus53;
   wire [31:0] s_logisimBus54;
   wire [31:0] s_logisimBus55;
   wire [31:0] s_logisimBus56;
   wire [31:0] s_logisimBus6;
   wire [31:0] s_logisimBus60;
   wire [31:0] s_logisimBus61;
   wire [31:0] s_logisimBus62;
   wire [31:0] s_logisimBus63;
   wire [31:0] s_logisimBus64;
   wire [31:0] s_logisimBus65;
   wire [31:0] s_logisimBus66;
   wire [31:0] s_logisimBus67;
   wire [31:0] s_logisimBus68;
   wire [31:0] s_logisimBus69;
   wire [31:0] s_logisimBus7;
   wire [31:0] s_logisimBus70;
   wire [31:0] s_logisimBus71;
   wire [31:0] s_logisimBus72;
   wire [31:0] s_logisimBus73;
   wire [31:0] s_logisimBus74;
   wire [31:0] s_logisimBus75;
   wire [31:0] s_logisimBus76;
   wire [31:0] s_logisimBus77;
   wire [31:0] s_logisimBus78;
   wire [31:0] s_logisimBus79;
   wire [31:0] s_logisimBus8;
   wire [31:0] s_logisimBus80;
   wire [31:0] s_logisimBus81;
   wire [31:0] s_logisimBus82;
   wire [31:0] s_logisimBus83;
   wire [31:0] s_logisimBus84;
   wire [31:0] s_logisimBus85;
   wire [31:0] s_logisimBus86;
   wire [31:0] s_logisimBus87;
   wire [31:0] s_logisimBus88;
   wire [31:0] s_logisimBus89;
   wire [31:0] s_logisimBus9;
   wire [31:0] s_logisimBus90;
   wire [31:0] s_logisimBus91;
   wire [31:0] s_logisimBus92;
   wire [31:0] s_logisimBus93;
   wire [31:0] s_logisimBus94;
   wire [31:0] s_logisimBus95;
   wire [31:0] s_logisimBus96;
   wire [31:0] s_logisimBus97;
   wire [31:0] s_logisimBus98;
   wire [31:0] s_logisimBus99;
   wire        s_logisimNet0;
   wire        s_logisimNet1;
   wire        s_logisimNet105;
   wire        s_logisimNet106;
   wire        s_logisimNet17;
   wire        s_logisimNet2;
   wire        s_logisimNet20;
   wire        s_logisimNet22;
   wire        s_logisimNet24;
   wire        s_logisimNet4;
   wire        s_logisimNet43;
   wire        s_logisimNet44;
   wire        s_logisimNet46;
   wire        s_logisimNet47;
   wire        s_logisimNet48;
   wire        s_logisimNet49;
   wire        s_logisimNet5;
   wire        s_logisimNet52;
   wire        s_logisimNet57;
   wire        s_logisimNet58;
   wire        s_logisimNet59;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus19[31:0] = jin2;
   assign s_logisimBus25[31:0] = Jin1;
   assign s_logisimNet105      = Jen1;
   assign s_logisimNet106      = Jen2;
   assign s_logisimNet58       = rst;
   assign s_logisimNet59       = clk;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign Jout  = s_logisimBus15[31:0];
   assign R10_1 = s_logisimBus29[31:0];
   assign R10_2 = s_logisimBus83[31:0];
   assign R11_1 = s_logisimBus41[31:0];
   assign R11_2 = s_logisimBus84[31:0];
   assign R12_1 = s_logisimBus63[31:0];
   assign R12_2 = s_logisimBus85[31:0];
   assign R13_1 = s_logisimBus42[31:0];
   assign R13_2 = s_logisimBus86[31:0];
   assign R14_1 = s_logisimBus64[31:0];
   assign R14_2 = s_logisimBus87[31:0];
   assign R15_1 = s_logisimBus39[31:0];
   assign R15_2 = s_logisimBus88[31:0];
   assign R16_1 = s_logisimBus70[31:0];
   assign R16_2 = s_logisimBus89[31:0];
   assign R17_1 = s_logisimBus40[31:0];
   assign R17_2 = s_logisimBus90[31:0];
   assign R18_1 = s_logisimBus71[31:0];
   assign R18_2 = s_logisimBus91[31:0];
   assign R19_1 = s_logisimBus26[31:0];
   assign R19_2 = s_logisimBus92[31:0];
   assign R1_1  = s_logisimBus31[31:0];
   assign R1_2  = s_logisimBus74[31:0];
   assign R20_1 = s_logisimBus60[31:0];
   assign R20_2 = s_logisimBus93[31:0];
   assign R21_1 = s_logisimBus38[31:0];
   assign R21_2 = s_logisimBus94[31:0];
   assign R22_1 = s_logisimBus69[31:0];
   assign R22_2 = s_logisimBus95[31:0];
   assign R23_1 = s_logisimBus37[31:0];
   assign R23_2 = s_logisimBus96[31:0];
   assign R24_1 = s_logisimBus61[31:0];
   assign R24_2 = s_logisimBus97[31:0];
   assign R25_1 = s_logisimBus33[31:0];
   assign R25_2 = s_logisimBus98[31:0];
   assign R26_1 = s_logisimBus68[31:0];
   assign R26_2 = s_logisimBus99[31:0];
   assign R27_1 = s_logisimBus34[31:0];
   assign R27_2 = s_logisimBus100[31:0];
   assign R28_1 = s_logisimBus72[31:0];
   assign R28_2 = s_logisimBus101[31:0];
   assign R29_1 = s_logisimBus35[31:0];
   assign R29_2 = s_logisimBus102[31:0];
   assign R2_1  = s_logisimBus32[31:0];
   assign R2_2  = s_logisimBus75[31:0];
   assign R30_1 = s_logisimBus73[31:0];
   assign R30_2 = s_logisimBus103[31:0];
   assign R31_1 = s_logisimBus36[31:0];
   assign R31_2 = s_logisimBus104[31:0];
   assign R3_1  = s_logisimBus30[31:0];
   assign R3_2  = s_logisimBus76[31:0];
   assign R4_1  = s_logisimBus66[31:0];
   assign R4_2  = s_logisimBus77[31:0];
   assign R5_1  = s_logisimBus27[31:0];
   assign R5_2  = s_logisimBus78[31:0];
   assign R6_1  = s_logisimBus67[31:0];
   assign R6_2  = s_logisimBus79[31:0];
   assign R7_1  = s_logisimBus65[31:0];
   assign R7_2  = s_logisimBus80[31:0];
   assign R8_1  = s_logisimBus28[31:0];
   assign R8_2  = s_logisimBus81[31:0];
   assign R9_1  = s_logisimBus62[31:0];
   assign R9_2  = s_logisimBus82[31:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimNet57  =  1'b1;


   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   NAND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet1),
               .input2(s_logisimNet0),
               .result(s_logisimNet24));

   NAND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet1),
               .input2(s_logisimNet0),
               .result(s_logisimNet52));

   NAND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet1),
               .input2(s_logisimNet24),
               .result(s_logisimNet4));

   NAND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet0),
               .input2(s_logisimNet52),
               .result(s_logisimNet2));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_5 (.enable(1'b1),
                 .muxIn_0(s_logisimBus53[31:0]),
                 .muxIn_1(s_logisimBus50[31:0]),
                 .muxOut(s_logisimBus9[31:0]),
                 .sel(s_logisimNet59));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus21[31:0]),
                 .muxIn_1(s_logisimBus7[31:0]),
                 .muxOut(s_logisimBus6[31:0]),
                 .sel(s_logisimNet59));

   Multiplexer_2   PLEXERS_7 (.enable(1'b1),
                              .muxIn_0(s_logisimNet105),
                              .muxIn_1(s_logisimNet106),
                              .muxOut(s_logisimNet47),
                              .sel(s_logisimNet59));

   Multiplexer_2   PLEXERS_8 (.enable(1'b1),
                              .muxIn_0(s_logisimNet20),
                              .muxIn_1(s_logisimNet5),
                              .muxOut(s_logisimNet48),
                              .sel(s_logisimNet59));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus12[31:0]),
                 .muxIn_1(s_logisimBus45[31:0]),
                 .muxOut(s_logisimBus10[31:0]),
                 .sel(s_logisimNet59));

   Multiplexer_2   PLEXERS_10 (.enable(1'b1),
                               .muxIn_0(s_logisimNet46),
                               .muxIn_1(s_logisimNet22),
                               .muxOut(s_logisimNet44),
                               .sel(s_logisimNet59));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus6[31:0]),
                  .muxIn_1(s_logisimBus3[31:0]),
                  .muxOut(s_logisimBus23[31:0]),
                  .sel(s_logisimNet44));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus23[31:0]),
                  .muxIn_1(s_logisimBus10[31:0]),
                  .muxOut(s_logisimBus16[31:0]),
                  .sel(s_logisimNet49));

   Multiplexer_2   PLEXERS_13 (.enable(1'b1),
                               .muxIn_0(s_logisimNet17),
                               .muxIn_1(s_logisimNet43),
                               .muxOut(s_logisimNet49),
                               .sel(s_logisimNet59));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      mem_out (.clock(s_logisimNet59),
               .clockEnable(s_logisimNet57),
               .d(s_logisimBus56[31:0]),
               .q(s_logisimBus3[31:0]),
               .reset(s_logisimNet58),
               .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   CPU2   CPU22 (.ALU_res_CPU(s_logisimBus7[31:0]),
                 .InstDone(),
                 .MGHI(s_logisimNet43),
                 .MemToReg(s_logisimNet22),
                 .MemWrite(s_logisimNet5),
                 .R1(s_logisimBus74[31:0]),
                 .R10(s_logisimBus83[31:0]),
                 .R11(s_logisimBus84[31:0]),
                 .R12(s_logisimBus85[31:0]),
                 .R13(s_logisimBus86[31:0]),
                 .R14(s_logisimBus87[31:0]),
                 .R15(s_logisimBus88[31:0]),
                 .R16(s_logisimBus89[31:0]),
                 .R17(s_logisimBus90[31:0]),
                 .R18(s_logisimBus91[31:0]),
                 .R19(s_logisimBus92[31:0]),
                 .R2(s_logisimBus75[31:0]),
                 .R20(s_logisimBus93[31:0]),
                 .R21(s_logisimBus94[31:0]),
                 .R22(s_logisimBus95[31:0]),
                 .R23(s_logisimBus96[31:0]),
                 .R24(s_logisimBus97[31:0]),
                 .R25(s_logisimBus98[31:0]),
                 .R26(s_logisimBus99[31:0]),
                 .R27(s_logisimBus100[31:0]),
                 .R28(s_logisimBus101[31:0]),
                 .R29(s_logisimBus102[31:0]),
                 .R3(s_logisimBus76[31:0]),
                 .R30(s_logisimBus103[31:0]),
                 .R31(s_logisimBus104[31:0]),
                 .R4(s_logisimBus77[31:0]),
                 .R5(s_logisimBus78[31:0]),
                 .R6(s_logisimBus79[31:0]),
                 .R7(s_logisimBus80[31:0]),
                 .R8(s_logisimBus81[31:0]),
                 .R9(s_logisimBus82[31:0]),
                 .RegWrite(),
                 .clk(s_logisimNet59),
                 .hi2(s_logisimBus45[31:0]),
                 .instruction_fetch(s_logisimBus18[31:0]),
                 .instruction_reg(),
                 .pc2(s_logisimBus54[31:0]),
                 .read2(s_logisimBus50[31:0]),
                 .rst(s_logisimNet58),
                 .s0(),
                 .s1(),
                 .s2(),
                 .s3(),
                 .s4(),
                 .sync(s_logisimNet0),
                 .synch_in(s_logisimNet2));

   jtag_ram512   ram512 (.Addr(s_logisimBus6[10:2]),
                         .Din(s_logisimBus9[31:0]),
                         .Dout(s_logisimBus56[31:0]),
                         .Jen(s_logisimNet47),
                         .Jin(s_logisimBus13[31:0]),
                         .Jout(s_logisimBus15[31:0]),
                         .Wen(s_logisimNet48),
                         .clk(s_logisimNet59));

   instruction_fetch   fetch (.Jen(s_logisimNet105),
                              .Jin(s_logisimBus25[31:0]),
                              .Jout(s_logisimBus8[31:0]),
                              .PC(s_logisimBus51[31:0]),
                              .clk(s_logisimNet59),
                              .instruction(s_logisimBus11[31:0]));

   instruction_fetch   fetch2 (.Jen(s_logisimNet106),
                               .Jin(s_logisimBus19[31:0]),
                               .Jout(s_logisimBus55[31:0]),
                               .PC(s_logisimBus54[31:0]),
                               .clk(s_logisimNet59),
                               .instruction(s_logisimBus18[31:0]));

   CPU1   cpu11 (.ALU_res_CPU(s_logisimBus21[31:0]),
                 .InstDone(),
                 .MGHI(s_logisimNet17),
                 .MemToReg(s_logisimNet46),
                 .MemWrite(s_logisimNet20),
                 .R1(s_logisimBus31[31:0]),
                 .R10(s_logisimBus29[31:0]),
                 .R11(s_logisimBus41[31:0]),
                 .R12(s_logisimBus63[31:0]),
                 .R13(s_logisimBus42[31:0]),
                 .R14(s_logisimBus64[31:0]),
                 .R15(s_logisimBus39[31:0]),
                 .R16(s_logisimBus70[31:0]),
                 .R17(s_logisimBus40[31:0]),
                 .R18(s_logisimBus71[31:0]),
                 .R19(s_logisimBus26[31:0]),
                 .R2(s_logisimBus32[31:0]),
                 .R20(s_logisimBus60[31:0]),
                 .R21(s_logisimBus38[31:0]),
                 .R22(s_logisimBus69[31:0]),
                 .R23(s_logisimBus37[31:0]),
                 .R24(s_logisimBus61[31:0]),
                 .R25(s_logisimBus33[31:0]),
                 .R26(s_logisimBus68[31:0]),
                 .R27(s_logisimBus34[31:0]),
                 .R28(s_logisimBus72[31:0]),
                 .R29(s_logisimBus35[31:0]),
                 .R3(s_logisimBus30[31:0]),
                 .R30(s_logisimBus73[31:0]),
                 .R31(s_logisimBus36[31:0]),
                 .R4(s_logisimBus66[31:0]),
                 .R5(s_logisimBus27[31:0]),
                 .R6(s_logisimBus67[31:0]),
                 .R7(s_logisimBus65[31:0]),
                 .R8(s_logisimBus28[31:0]),
                 .R9(s_logisimBus62[31:0]),
                 .RegWrite(),
                 .clk(s_logisimNet59),
                 .hi1(s_logisimBus12[31:0]),
                 .instruction_fetch(s_logisimBus11[31:0]),
                 .instruction_reg(),
                 .pc1(s_logisimBus51[31:0]),
                 .read1(s_logisimBus53[31:0]),
                 .rst(s_logisimNet58),
                 .s0(),
                 .s1(),
                 .s2(),
                 .s3(),
                 .s4(),
                 .sync(s_logisimNet1),
                 .synch_in(s_logisimNet4));

endmodule
