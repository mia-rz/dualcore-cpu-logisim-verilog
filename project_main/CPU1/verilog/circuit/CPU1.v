/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : CPU1                                                         **
 **                                                                          **
 *****************************************************************************/

module CPU1( ALU_res_CPU,
             InstDone,
             MGHI,
             MemToReg,
             MemWrite,
             R1,
             R10,
             R11,
             R12,
             R13,
             R14,
             R15,
             R16,
             R17,
             R18,
             R19,
             R2,
             R20,
             R21,
             R22,
             R23,
             R24,
             R25,
             R26,
             R27,
             R28,
             R29,
             R3,
             R30,
             R31,
             R4,
             R5,
             R6,
             R7,
             R8,
             R9,
             RegWrite,
             clk,
             cpuid_result,
             hi1,
             instruction_fetch,
             instruction_reg,
             pc1,
             read1,
             rst,
             s0,
             s1,
             s2,
             s3,
             s4,
             sync,
             synch_in );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input        clk;
   input [31:0] instruction_fetch;
   input        rst;
   input        synch_in;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [31:0] ALU_res_CPU;
   output        InstDone;
   output        MGHI;
   output        MemToReg;
   output        MemWrite;
   output [31:0] R1;
   output [31:0] R10;
   output [31:0] R11;
   output [31:0] R12;
   output [31:0] R13;
   output [31:0] R14;
   output [31:0] R15;
   output [31:0] R16;
   output [31:0] R17;
   output [31:0] R18;
   output [31:0] R19;
   output [31:0] R2;
   output [31:0] R20;
   output [31:0] R21;
   output [31:0] R22;
   output [31:0] R23;
   output [31:0] R24;
   output [31:0] R25;
   output [31:0] R26;
   output [31:0] R27;
   output [31:0] R28;
   output [31:0] R29;
   output [31:0] R3;
   output [31:0] R30;
   output [31:0] R31;
   output [31:0] R4;
   output [31:0] R5;
   output [31:0] R6;
   output [31:0] R7;
   output [31:0] R8;
   output [31:0] R9;
   output        RegWrite;
   output        cpuid_result;
   output [31:0] hi1;
   output [31:0] instruction_reg;
   output [31:0] pc1;
   output [31:0] read1;
   output        s0;
   output        s1;
   output        s2;
   output        s3;
   output        s4;
   output        sync;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus10;
   wire [31:0] s_logisimBus100;
   wire [4:0]  s_logisimBus101;
   wire [31:0] s_logisimBus102;
   wire [4:0]  s_logisimBus104;
   wire [31:0] s_logisimBus105;
   wire [31:0] s_logisimBus108;
   wire [31:0] s_logisimBus11;
   wire [5:0]  s_logisimBus110;
   wire [3:0]  s_logisimBus111;
   wire [4:0]  s_logisimBus113;
   wire [5:0]  s_logisimBus114;
   wire [31:0] s_logisimBus115;
   wire [31:0] s_logisimBus12;
   wire [31:0] s_logisimBus13;
   wire [31:0] s_logisimBus15;
   wire [31:0] s_logisimBus17;
   wire [31:0] s_logisimBus18;
   wire [31:0] s_logisimBus2;
   wire [31:0] s_logisimBus20;
   wire [31:0] s_logisimBus22;
   wire [31:0] s_logisimBus23;
   wire [31:0] s_logisimBus24;
   wire [31:0] s_logisimBus27;
   wire [31:0] s_logisimBus29;
   wire [5:0]  s_logisimBus3;
   wire [31:0] s_logisimBus30;
   wire [31:0] s_logisimBus31;
   wire [31:0] s_logisimBus33;
   wire [31:0] s_logisimBus35;
   wire [4:0]  s_logisimBus36;
   wire [31:0] s_logisimBus37;
   wire [31:0] s_logisimBus38;
   wire [31:0] s_logisimBus4;
   wire [31:0] s_logisimBus40;
   wire [31:0] s_logisimBus41;
   wire [31:0] s_logisimBus43;
   wire [31:0] s_logisimBus46;
   wire [31:0] s_logisimBus47;
   wire [31:0] s_logisimBus48;
   wire [31:0] s_logisimBus49;
   wire [31:0] s_logisimBus5;
   wire [31:0] s_logisimBus51;
   wire [5:0]  s_logisimBus53;
   wire [31:0] s_logisimBus56;
   wire [31:0] s_logisimBus57;
   wire [31:0] s_logisimBus58;
   wire [31:0] s_logisimBus59;
   wire [4:0]  s_logisimBus6;
   wire [31:0] s_logisimBus60;
   wire [31:0] s_logisimBus62;
   wire [31:0] s_logisimBus63;
   wire [4:0]  s_logisimBus64;
   wire [31:0] s_logisimBus65;
   wire [31:0] s_logisimBus66;
   wire [3:0]  s_logisimBus68;
   wire [31:0] s_logisimBus69;
   wire [31:0] s_logisimBus71;
   wire [31:0] s_logisimBus72;
   wire [5:0]  s_logisimBus74;
   wire [31:0] s_logisimBus76;
   wire [15:0] s_logisimBus78;
   wire [31:0] s_logisimBus8;
   wire [31:0] s_logisimBus80;
   wire [31:0] s_logisimBus81;
   wire [31:0] s_logisimBus82;
   wire [31:0] s_logisimBus83;
   wire [4:0]  s_logisimBus85;
   wire [31:0] s_logisimBus86;
   wire [4:0]  s_logisimBus87;
   wire [31:0] s_logisimBus89;
   wire [31:0] s_logisimBus9;
   wire [31:0] s_logisimBus90;
   wire [31:0] s_logisimBus93;
   wire [31:0] s_logisimBus98;
   wire [31:0] s_logisimBus99;
   wire        s_logisimNet0;
   wire        s_logisimNet1;
   wire        s_logisimNet103;
   wire        s_logisimNet106;
   wire        s_logisimNet107;
   wire        s_logisimNet109;
   wire        s_logisimNet112;
   wire        s_logisimNet116;
   wire        s_logisimNet117;
   wire        s_logisimNet14;
   wire        s_logisimNet16;
   wire        s_logisimNet19;
   wire        s_logisimNet21;
   wire        s_logisimNet25;
   wire        s_logisimNet26;
   wire        s_logisimNet28;
   wire        s_logisimNet32;
   wire        s_logisimNet34;
   wire        s_logisimNet39;
   wire        s_logisimNet42;
   wire        s_logisimNet44;
   wire        s_logisimNet45;
   wire        s_logisimNet50;
   wire        s_logisimNet52;
   wire        s_logisimNet54;
   wire        s_logisimNet55;
   wire        s_logisimNet61;
   wire        s_logisimNet67;
   wire        s_logisimNet7;
   wire        s_logisimNet70;
   wire        s_logisimNet73;
   wire        s_logisimNet75;
   wire        s_logisimNet77;
   wire        s_logisimNet79;
   wire        s_logisimNet84;
   wire        s_logisimNet88;
   wire        s_logisimNet91;
   wire        s_logisimNet92;
   wire        s_logisimNet94;
   wire        s_logisimNet95;
   wire        s_logisimNet96;
   wire        s_logisimNet97;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus51[31:0] = instruction_fetch;
   assign s_logisimNet109      = clk;
   assign s_logisimNet117      = rst;
   assign s_logisimNet50       = synch_in;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALU_res_CPU     = s_logisimBus76[31:0];
   assign InstDone        = s_logisimNet88;
   assign MGHI            = s_logisimNet112;
   assign MemToReg        = s_logisimNet92;
   assign MemWrite        = s_logisimNet75;
   assign R1              = s_logisimBus89[31:0];
   assign R10             = s_logisimBus33[31:0];
   assign R11             = s_logisimBus43[31:0];
   assign R12             = s_logisimBus23[31:0];
   assign R13             = s_logisimBus83[31:0];
   assign R14             = s_logisimBus30[31:0];
   assign R15             = s_logisimBus37[31:0];
   assign R16             = s_logisimBus47[31:0];
   assign R17             = s_logisimBus62[31:0];
   assign R18             = s_logisimBus4[31:0];
   assign R19             = s_logisimBus65[31:0];
   assign R2              = s_logisimBus56[31:0];
   assign R20             = s_logisimBus41[31:0];
   assign R21             = s_logisimBus82[31:0];
   assign R22             = s_logisimBus60[31:0];
   assign R23             = s_logisimBus49[31:0];
   assign R24             = s_logisimBus5[31:0];
   assign R25             = s_logisimBus59[31:0];
   assign R26             = s_logisimBus9[31:0];
   assign R27             = s_logisimBus71[31:0];
   assign R28             = s_logisimBus57[31:0];
   assign R29             = s_logisimBus66[31:0];
   assign R3              = s_logisimBus29[31:0];
   assign R30             = s_logisimBus63[31:0];
   assign R31             = s_logisimBus72[31:0];
   assign R4              = s_logisimBus13[31:0];
   assign R5              = s_logisimBus31[31:0];
   assign R6              = s_logisimBus2[31:0];
   assign R7              = s_logisimBus48[31:0];
   assign R8              = s_logisimBus15[31:0];
   assign R9              = s_logisimBus17[31:0];
   assign RegWrite        = s_logisimNet67;
   assign cpuid_result    = s_logisimNet61;
   assign hi1             = s_logisimBus24[31:0];
   assign instruction_reg = s_logisimBus51[31:0];
   assign pc1             = s_logisimBus11[31:0];
   assign read1           = s_logisimBus40[31:0];
   assign s0              = s_logisimNet1;
   assign s1              = s_logisimNet96;
   assign s2              = s_logisimNet70;
   assign s3              = s_logisimNet16;
   assign s4              = s_logisimNet26;
   assign sync            = s_logisimNet25;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus36[4:0]  =  {1'b1, 4'hF};


   // Constant
   assign  s_logisimBus8[31:0]  =  32'h00000000;


   // Constant
   assign  s_logisimBus46[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimBus18[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimNet52  =  1'b1;


   // Constant
   assign  s_logisimNet103  =  1'b1;


   // Constant
   assign  s_logisimNet39  =  1'b1;


   // Bit Extender
   assign  s_logisimBus99[0]  =  s_logisimBus78[0];
   assign  s_logisimBus99[1]  =  s_logisimBus78[1];
   assign  s_logisimBus99[2]  =  s_logisimBus78[2];
   assign  s_logisimBus99[3]  =  s_logisimBus78[3];
   assign  s_logisimBus99[4]  =  s_logisimBus78[4];
   assign  s_logisimBus99[5]  =  s_logisimBus78[5];
   assign  s_logisimBus99[6]  =  s_logisimBus78[6];
   assign  s_logisimBus99[7]  =  s_logisimBus78[7];
   assign  s_logisimBus99[8]  =  s_logisimBus78[8];
   assign  s_logisimBus99[9]  =  s_logisimBus78[9];
   assign  s_logisimBus99[10]  =  s_logisimBus78[10];
   assign  s_logisimBus99[11]  =  s_logisimBus78[11];
   assign  s_logisimBus99[12]  =  s_logisimBus78[12];
   assign  s_logisimBus99[13]  =  s_logisimBus78[13];
   assign  s_logisimBus99[14]  =  s_logisimBus78[14];
   assign  s_logisimBus99[15]  =  s_logisimBus78[15];
   assign  s_logisimBus99[16]  =  s_logisimBus78[15];
   assign  s_logisimBus99[17]  =  s_logisimBus78[15];
   assign  s_logisimBus99[18]  =  s_logisimBus78[15];
   assign  s_logisimBus99[19]  =  s_logisimBus78[15];
   assign  s_logisimBus99[20]  =  s_logisimBus78[15];
   assign  s_logisimBus99[21]  =  s_logisimBus78[15];
   assign  s_logisimBus99[22]  =  s_logisimBus78[15];
   assign  s_logisimBus99[23]  =  s_logisimBus78[15];
   assign  s_logisimBus99[24]  =  s_logisimBus78[15];
   assign  s_logisimBus99[25]  =  s_logisimBus78[15];
   assign  s_logisimBus99[26]  =  s_logisimBus78[15];
   assign  s_logisimBus99[27]  =  s_logisimBus78[15];
   assign  s_logisimBus99[28]  =  s_logisimBus78[15];
   assign  s_logisimBus99[29]  =  s_logisimBus78[15];
   assign  s_logisimBus99[30]  =  s_logisimBus78[15];
   assign  s_logisimBus99[31]  =  s_logisimBus78[15];


   // Bit Extender
   assign  s_logisimBus22[0]  =  s_logisimBus85[0];
   assign  s_logisimBus22[1]  =  s_logisimBus85[1];
   assign  s_logisimBus22[2]  =  s_logisimBus85[2];
   assign  s_logisimBus22[3]  =  s_logisimBus85[3];
   assign  s_logisimBus22[4]  =  s_logisimBus85[4];
   assign  s_logisimBus22[5]  =  1'b0;
   assign  s_logisimBus22[6]  =  1'b0;
   assign  s_logisimBus22[7]  =  1'b0;
   assign  s_logisimBus22[8]  =  1'b0;
   assign  s_logisimBus22[9]  =  1'b0;
   assign  s_logisimBus22[10]  =  1'b0;
   assign  s_logisimBus22[11]  =  1'b0;
   assign  s_logisimBus22[12]  =  1'b0;
   assign  s_logisimBus22[13]  =  1'b0;
   assign  s_logisimBus22[14]  =  1'b0;
   assign  s_logisimBus22[15]  =  1'b0;
   assign  s_logisimBus22[16]  =  1'b0;
   assign  s_logisimBus22[17]  =  1'b0;
   assign  s_logisimBus22[18]  =  1'b0;
   assign  s_logisimBus22[19]  =  1'b0;
   assign  s_logisimBus22[20]  =  1'b0;
   assign  s_logisimBus22[21]  =  1'b0;
   assign  s_logisimBus22[22]  =  1'b0;
   assign  s_logisimBus22[23]  =  1'b0;
   assign  s_logisimBus22[24]  =  1'b0;
   assign  s_logisimBus22[25]  =  1'b0;
   assign  s_logisimBus22[26]  =  1'b0;
   assign  s_logisimBus22[27]  =  1'b0;
   assign  s_logisimBus22[28]  =  1'b0;
   assign  s_logisimBus22[29]  =  1'b0;
   assign  s_logisimBus22[30]  =  1'b0;
   assign  s_logisimBus22[31]  =  1'b0;


   // Constant
   assign  s_logisimBus53[5:0]  =  {2'b00, 4'h8};


   // Ground
   assign  s_logisimNet32  =  1'b0;


   // Constant
   assign  s_logisimBus74[5:0]  =  {2'b00, 4'h0};


   // Ground
   assign  s_logisimNet21  =  1'b0;


   // NOT Gate
   assign s_logisimNet97 = ~s_logisimNet106;

   // NOT Gate
   assign s_logisimNet0 = ~s_logisimNet73;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet97),
               .input2(s_logisimNet28),
               .result(s_logisimNet84));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet45),
               .input2(s_logisimNet106),
               .result(s_logisimNet54));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet54),
               .input2(s_logisimNet84),
               .result(s_logisimNet79));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet14),
               .input2(s_logisimNet55),
               .result(s_logisimNet73));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet94),
               .input2(s_logisimNet0),
               .result(s_logisimNet67));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus101[4:0]),
                 .muxIn_1(s_logisimBus113[4:0]),
                 .muxOut(s_logisimBus64[4:0]),
                 .sel(s_logisimNet42));

   Multiplexer_bus_32 #(.nrOfBits(32))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus8[31:0]),
                 .muxIn_1(s_logisimBus89[31:0]),
                 .muxIn_10(s_logisimBus33[31:0]),
                 .muxIn_11(s_logisimBus43[31:0]),
                 .muxIn_12(s_logisimBus23[31:0]),
                 .muxIn_13(s_logisimBus83[31:0]),
                 .muxIn_14(s_logisimBus30[31:0]),
                 .muxIn_15(s_logisimBus37[31:0]),
                 .muxIn_16(s_logisimBus47[31:0]),
                 .muxIn_17(s_logisimBus62[31:0]),
                 .muxIn_18(s_logisimBus4[31:0]),
                 .muxIn_19(s_logisimBus65[31:0]),
                 .muxIn_2(s_logisimBus56[31:0]),
                 .muxIn_20(s_logisimBus41[31:0]),
                 .muxIn_21(s_logisimBus82[31:0]),
                 .muxIn_22(s_logisimBus60[31:0]),
                 .muxIn_23(s_logisimBus49[31:0]),
                 .muxIn_24(s_logisimBus5[31:0]),
                 .muxIn_25(s_logisimBus59[31:0]),
                 .muxIn_26(s_logisimBus9[31:0]),
                 .muxIn_27(s_logisimBus71[31:0]),
                 .muxIn_28(s_logisimBus57[31:0]),
                 .muxIn_29(s_logisimBus66[31:0]),
                 .muxIn_3(s_logisimBus29[31:0]),
                 .muxIn_30(s_logisimBus63[31:0]),
                 .muxIn_31(s_logisimBus72[31:0]),
                 .muxIn_4(s_logisimBus13[31:0]),
                 .muxIn_5(s_logisimBus31[31:0]),
                 .muxIn_6(s_logisimBus2[31:0]),
                 .muxIn_7(s_logisimBus48[31:0]),
                 .muxIn_8(s_logisimBus15[31:0]),
                 .muxIn_9(s_logisimBus17[31:0]),
                 .muxOut(s_logisimBus69[31:0]),
                 .sel(s_logisimBus113[4:0]));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus64[4:0]),
                 .muxIn_1(s_logisimBus36[4:0]),
                 .muxOut(s_logisimBus6[4:0]),
                 .sel(s_logisimNet77));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus93[31:0]),
                 .muxIn_1(s_logisimBus90[31:0]),
                 .muxOut(s_logisimBus27[31:0]),
                 .sel(s_logisimNet79));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus102[31:0]),
                  .muxIn_1(s_logisimBus93[31:0]),
                  .muxOut(s_logisimBus58[31:0]),
                  .sel(s_logisimNet91));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus27[31:0]),
                  .muxIn_1(s_logisimBus105[31:0]),
                  .muxOut(s_logisimBus38[31:0]),
                  .sel(s_logisimNet19));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus38[31:0]),
                  .muxIn_1(s_logisimBus86[31:0]),
                  .muxOut(s_logisimBus108[31:0]),
                  .sel(s_logisimNet73));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus12[31:0]),
                  .muxIn_1(s_logisimBus11[31:0]),
                  .muxOut(s_logisimBus100[31:0]),
                  .sel(s_logisimNet50));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_14 (.enable(1'b1),
                  .muxIn_0(s_logisimBus104[4:0]),
                  .muxIn_1(s_logisimBus101[4:0]),
                  .muxOut(s_logisimBus87[4:0]),
                  .sel(s_logisimNet107));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_15 (.enable(1'b1),
                  .muxIn_0(s_logisimBus40[31:0]),
                  .muxIn_1(s_logisimBus105[31:0]),
                  .muxOut(s_logisimBus80[31:0]),
                  .sel(s_logisimNet95));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_16 (.enable(1'b1),
                  .muxIn_0(s_logisimBus80[31:0]),
                  .muxIn_1(s_logisimBus22[31:0]),
                  .muxOut(s_logisimBus10[31:0]),
                  .sel(s_logisimNet107));

   Comparator #(.nrOfBits(32),
                .twosComplement(1))
      ARITH_17 (.aEqualsB(s_logisimNet61),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus69[31:0]),
                .dataB(s_logisimBus46[31:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_18 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus93[31:0]),
                .dataB(s_logisimBus105[31:0]),
                .result(s_logisimBus90[31:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_19 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus11[31:0]),
                .dataB(s_logisimBus18[31:0]),
                .result(s_logisimBus12[31:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_20 (.aEqualsB(s_logisimNet14),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus110[5:0]),
                .dataB(s_logisimBus53[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_21 (.aEqualsB(s_logisimNet55),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus114[5:0]),
                .dataB(s_logisimBus74[5:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_22 (.clock(s_logisimNet109),
                 .clockEnable(s_logisimNet116),
                 .d(s_logisimBus115[31:0]),
                 .q(s_logisimBus24[31:0]),
                 .reset(s_logisimNet117),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      PC (.clock(s_logisimNet109),
          .clockEnable(s_logisimNet34),
          .d(s_logisimBus108[31:0]),
          .q(s_logisimBus11[31:0]),
          .reset(s_logisimNet117),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      instruction (.clock(s_logisimNet109),
                   .clockEnable(s_logisimNet52),
                   .d(s_logisimBus51[31:0]),
                   .q(s_logisimBus35[31:0]),
                   .reset(s_logisimNet117),
                   .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      pc_inc (.clock(s_logisimNet109),
              .clockEnable(s_logisimNet103),
              .d(s_logisimBus100[31:0]),
              .q(s_logisimBus93[31:0]),
              .reset(s_logisimNet117),
              .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(1))
      MEMORY_26 (.clock(s_logisimNet109),
                 .clockEnable(s_logisimNet39),
                 .d(s_logisimNet34),
                 .q(s_logisimNet88),
                 .reset(s_logisimNet117),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_27 (.clock(s_logisimNet109),
                 .clockEnable(s_logisimNet96),
                 .d(s_logisimBus99[31:0]),
                 .q(s_logisimBus105[31:0]),
                 .reset(s_logisimNet117),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_28 (.clock(s_logisimNet109),
                 .clockEnable(s_logisimNet96),
                 .d(s_logisimBus81[31:0]),
                 .q(s_logisimBus40[31:0]),
                 .reset(s_logisimNet117),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      MEMORY_29 (.clock(s_logisimNet109),
                 .clockEnable(s_logisimNet96),
                 .d(s_logisimBus111[3:0]),
                 .q(s_logisimBus68[3:0]),
                 .reset(s_logisimNet117),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_30 (.clock(s_logisimNet109),
                 .clockEnable(s_logisimNet96),
                 .d(s_logisimBus98[31:0]),
                 .q(s_logisimBus86[31:0]),
                 .reset(s_logisimNet117),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      ALU_res (.clock(s_logisimNet109),
               .clockEnable(s_logisimNet70),
               .d(s_logisimBus20[31:0]),
               .q(s_logisimBus76[31:0]),
               .reset(s_logisimNet117),
               .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   ALUcontrol   aluctrl (.ALUop(s_logisimBus111[3:0]),
                         .DIV(s_logisimNet7),
                         .MFHI(s_logisimNet112),
                         .funct(s_logisimBus110[5:0]),
                         .opcode(s_logisimBus114[5:0]),
                         .shift(s_logisimNet107));

   insctruction_decode   decode (.JAddress(),
                                 .funct(s_logisimBus110[5:0]),
                                 .imm(s_logisimBus78[15:0]),
                                 .instruction(s_logisimBus35[31:0]),
                                 .noOp(),
                                 .opcode(s_logisimBus114[5:0]),
                                 .rd(s_logisimBus113[4:0]),
                                 .rs(s_logisimBus104[4:0]),
                                 .rt(s_logisimBus101[4:0]),
                                 .shamt(s_logisimBus85[4:0]));

   Control   ctr2 (.ALUOp(s_logisimBus3[5:0]),
                   .ALUdone(s_logisimNet116),
                   .AluSrc(s_logisimNet95),
                   .MemToReg(s_logisimNet92),
                   .MemWrite(s_logisimNet75),
                   .RegDst(s_logisimNet42),
                   .RegWrite(s_logisimNet94),
                   .beq(s_logisimNet45),
                   .bne(s_logisimNet28),
                   .clk(s_logisimNet109),
                   .cpuid(s_logisimNet44),
                   .dedicated_reg(s_logisimNet77),
                   .done(s_logisimNet34),
                   .jmp(s_logisimNet19),
                   .opcode(s_logisimBus114[5:0]),
                   .reset(s_logisimNet117),
                   .s0(s_logisimNet1),
                   .s1(s_logisimNet96),
                   .s2(s_logisimNet70),
                   .s3(s_logisimNet16),
                   .s4(s_logisimNet26),
                   .sync(s_logisimNet25),
                   .write_src(s_logisimNet91));

   ALU   ALUcomp (.a(s_logisimBus86[31:0]),
                  .aluop(s_logisimBus68[3:0]),
                  .b(s_logisimBus10[31:0]),
                  .clk(s_logisimNet109),
                  .done(s_logisimNet116),
                  .output_inc(s_logisimNet32),
                  .output_inverted(s_logisimNet21),
                  .res_high(s_logisimBus115[31:0]),
                  .res_low(s_logisimBus20[31:0]),
                  .rst(s_logisimNet117),
                  .zero(s_logisimNet106));

   regfile   regf (.Aread0(s_logisimBus87[4:0]),
                   .Aread1(s_logisimBus101[4:0]),
                   .Awrite(s_logisimBus6[4:0]),
                   .Dread0(s_logisimBus98[31:0]),
                   .Dread1(s_logisimBus81[31:0]),
                   .Dwrite(s_logisimBus58[31:0]),
                   .R1(s_logisimBus89[31:0]),
                   .R10(s_logisimBus33[31:0]),
                   .R11(s_logisimBus43[31:0]),
                   .R12(s_logisimBus23[31:0]),
                   .R13(s_logisimBus83[31:0]),
                   .R14(s_logisimBus30[31:0]),
                   .R15(s_logisimBus37[31:0]),
                   .R16(s_logisimBus47[31:0]),
                   .R17(s_logisimBus62[31:0]),
                   .R18(s_logisimBus4[31:0]),
                   .R19(s_logisimBus65[31:0]),
                   .R2(s_logisimBus56[31:0]),
                   .R20(s_logisimBus41[31:0]),
                   .R21(s_logisimBus82[31:0]),
                   .R22(s_logisimBus60[31:0]),
                   .R23(s_logisimBus49[31:0]),
                   .R24(s_logisimBus5[31:0]),
                   .R25(s_logisimBus59[31:0]),
                   .R26(s_logisimBus9[31:0]),
                   .R27(s_logisimBus71[31:0]),
                   .R28(s_logisimBus57[31:0]),
                   .R29(s_logisimBus66[31:0]),
                   .R3(s_logisimBus29[31:0]),
                   .R30(s_logisimBus63[31:0]),
                   .R31(s_logisimBus72[31:0]),
                   .R4(s_logisimBus13[31:0]),
                   .R5(s_logisimBus31[31:0]),
                   .R6(s_logisimBus2[31:0]),
                   .R7(s_logisimBus48[31:0]),
                   .R8(s_logisimBus15[31:0]),
                   .R9(s_logisimBus17[31:0]),
                   .clk(s_logisimNet109),
                   .regWrite(s_logisimNet67),
                   .rst(s_logisimNet117));

endmodule
