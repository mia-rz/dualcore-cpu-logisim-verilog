/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : CPU2                                                         **
 **                                                                          **
 *****************************************************************************/

module CPU2( ALU_res_CPU,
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
             hi2,
             instruction_fetch,
             instruction_reg,
             pc2,
             read2,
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
   output [31:0] hi2;
   output [31:0] instruction_reg;
   output [31:0] pc2;
   output [31:0] read2;
   output        s0;
   output        s1;
   output        s2;
   output        s3;
   output        s4;
   output        sync;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus1;
   wire [31:0] s_logisimBus100;
   wire [31:0] s_logisimBus102;
   wire [4:0]  s_logisimBus103;
   wire [31:0] s_logisimBus104;
   wire [31:0] s_logisimBus105;
   wire [4:0]  s_logisimBus108;
   wire [31:0] s_logisimBus11;
   wire [31:0] s_logisimBus110;
   wire [31:0] s_logisimBus111;
   wire [5:0]  s_logisimBus113;
   wire [31:0] s_logisimBus114;
   wire [5:0]  s_logisimBus116;
   wire [3:0]  s_logisimBus117;
   wire [31:0] s_logisimBus12;
   wire [4:0]  s_logisimBus120;
   wire [31:0] s_logisimBus13;
   wire [4:0]  s_logisimBus14;
   wire [31:0] s_logisimBus15;
   wire [5:0]  s_logisimBus16;
   wire [31:0] s_logisimBus17;
   wire [31:0] s_logisimBus2;
   wire [31:0] s_logisimBus21;
   wire [31:0] s_logisimBus22;
   wire [31:0] s_logisimBus23;
   wire [31:0] s_logisimBus24;
   wire [31:0] s_logisimBus28;
   wire [31:0] s_logisimBus29;
   wire [31:0] s_logisimBus3;
   wire [31:0] s_logisimBus31;
   wire [31:0] s_logisimBus32;
   wire [31:0] s_logisimBus34;
   wire [31:0] s_logisimBus35;
   wire [4:0]  s_logisimBus37;
   wire [31:0] s_logisimBus38;
   wire [31:0] s_logisimBus39;
   wire [31:0] s_logisimBus40;
   wire [31:0] s_logisimBus41;
   wire [31:0] s_logisimBus42;
   wire [31:0] s_logisimBus44;
   wire [31:0] s_logisimBus45;
   wire [31:0] s_logisimBus47;
   wire [31:0] s_logisimBus49;
   wire [31:0] s_logisimBus5;
   wire [31:0] s_logisimBus50;
   wire [31:0] s_logisimBus51;
   wire [31:0] s_logisimBus52;
   wire [5:0]  s_logisimBus53;
   wire [31:0] s_logisimBus56;
   wire [31:0] s_logisimBus57;
   wire [31:0] s_logisimBus58;
   wire [31:0] s_logisimBus61;
   wire [31:0] s_logisimBus62;
   wire [15:0] s_logisimBus63;
   wire [4:0]  s_logisimBus65;
   wire [31:0] s_logisimBus66;
   wire [31:0] s_logisimBus67;
   wire [31:0] s_logisimBus68;
   wire [31:0] s_logisimBus71;
   wire [31:0] s_logisimBus72;
   wire [31:0] s_logisimBus74;
   wire [5:0]  s_logisimBus76;
   wire [31:0] s_logisimBus8;
   wire [31:0] s_logisimBus80;
   wire [31:0] s_logisimBus81;
   wire [31:0] s_logisimBus82;
   wire [31:0] s_logisimBus83;
   wire [4:0]  s_logisimBus84;
   wire [31:0] s_logisimBus86;
   wire [31:0] s_logisimBus88;
   wire [31:0] s_logisimBus9;
   wire [31:0] s_logisimBus90;
   wire [31:0] s_logisimBus91;
   wire [3:0]  s_logisimBus92;
   wire [31:0] s_logisimBus94;
   wire [4:0]  s_logisimBus95;
   wire [31:0] s_logisimBus98;
   wire [31:0] s_logisimBus99;
   wire        s_logisimNet0;
   wire        s_logisimNet10;
   wire        s_logisimNet101;
   wire        s_logisimNet106;
   wire        s_logisimNet107;
   wire        s_logisimNet109;
   wire        s_logisimNet112;
   wire        s_logisimNet115;
   wire        s_logisimNet118;
   wire        s_logisimNet119;
   wire        s_logisimNet18;
   wire        s_logisimNet19;
   wire        s_logisimNet20;
   wire        s_logisimNet25;
   wire        s_logisimNet26;
   wire        s_logisimNet27;
   wire        s_logisimNet30;
   wire        s_logisimNet33;
   wire        s_logisimNet36;
   wire        s_logisimNet4;
   wire        s_logisimNet43;
   wire        s_logisimNet46;
   wire        s_logisimNet48;
   wire        s_logisimNet54;
   wire        s_logisimNet55;
   wire        s_logisimNet59;
   wire        s_logisimNet6;
   wire        s_logisimNet60;
   wire        s_logisimNet64;
   wire        s_logisimNet69;
   wire        s_logisimNet7;
   wire        s_logisimNet70;
   wire        s_logisimNet73;
   wire        s_logisimNet75;
   wire        s_logisimNet77;
   wire        s_logisimNet78;
   wire        s_logisimNet79;
   wire        s_logisimNet85;
   wire        s_logisimNet87;
   wire        s_logisimNet89;
   wire        s_logisimNet93;
   wire        s_logisimNet96;
   wire        s_logisimNet97;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus29[31:0] = instruction_fetch;
   assign s_logisimNet112      = clk;
   assign s_logisimNet119      = rst;
   assign s_logisimNet46       = synch_in;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALU_res_CPU     = s_logisimBus99[31:0];
   assign InstDone        = s_logisimNet7;
   assign MGHI            = s_logisimNet118;
   assign MemToReg        = s_logisimNet89;
   assign MemWrite        = s_logisimNet73;
   assign R1              = s_logisimBus88[31:0];
   assign R10             = s_logisimBus35[31:0];
   assign R11             = s_logisimBus44[31:0];
   assign R12             = s_logisimBus28[31:0];
   assign R13             = s_logisimBus81[31:0];
   assign R14             = s_logisimBus32[31:0];
   assign R15             = s_logisimBus38[31:0];
   assign R16             = s_logisimBus49[31:0];
   assign R17             = s_logisimBus61[31:0];
   assign R18             = s_logisimBus12[31:0];
   assign R19             = s_logisimBus66[31:0];
   assign R2              = s_logisimBus52[31:0];
   assign R20             = s_logisimBus42[31:0];
   assign R21             = s_logisimBus80[31:0];
   assign R22             = s_logisimBus58[31:0];
   assign R23             = s_logisimBus51[31:0];
   assign R24             = s_logisimBus13[31:0];
   assign R25             = s_logisimBus57[31:0];
   assign R26             = s_logisimBus17[31:0];
   assign R27             = s_logisimBus71[31:0];
   assign R28             = s_logisimBus56[31:0];
   assign R29             = s_logisimBus67[31:0];
   assign R3              = s_logisimBus31[31:0];
   assign R30             = s_logisimBus62[31:0];
   assign R31             = s_logisimBus72[31:0];
   assign R4              = s_logisimBus21[31:0];
   assign R5              = s_logisimBus34[31:0];
   assign R6              = s_logisimBus8[31:0];
   assign R7              = s_logisimBus50[31:0];
   assign R8              = s_logisimBus22[31:0];
   assign R9              = s_logisimBus23[31:0];
   assign RegWrite        = s_logisimNet70;
   assign cpuid_result    = s_logisimNet59;
   assign hi2             = s_logisimBus41[31:0];
   assign instruction_reg = s_logisimBus29[31:0];
   assign pc2             = s_logisimBus9[31:0];
   assign read2           = s_logisimBus45[31:0];
   assign s0              = s_logisimNet0;
   assign s1              = s_logisimNet107;
   assign s2              = s_logisimNet26;
   assign s3              = s_logisimNet19;
   assign s4              = s_logisimNet27;
   assign sync            = s_logisimNet33;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus37[4:0]  =  {1'b1, 4'hF};


   // Constant
   assign  s_logisimBus53[5:0]  =  {2'b00, 4'h8};


   // Constant
   assign  s_logisimBus76[5:0]  =  {2'b00, 4'h0};


   // Constant
   assign  s_logisimBus15[31:0]  =  32'h00000000;


   // Constant
   assign  s_logisimBus47[31:0]  =  32'h00000001;


   // Bit Extender
   assign  s_logisimBus5[0]  =  s_logisimBus108[0];
   assign  s_logisimBus5[1]  =  s_logisimBus108[1];
   assign  s_logisimBus5[2]  =  s_logisimBus108[2];
   assign  s_logisimBus5[3]  =  s_logisimBus108[3];
   assign  s_logisimBus5[4]  =  s_logisimBus108[4];
   assign  s_logisimBus5[5]  =  1'b0;
   assign  s_logisimBus5[6]  =  1'b0;
   assign  s_logisimBus5[7]  =  1'b0;
   assign  s_logisimBus5[8]  =  1'b0;
   assign  s_logisimBus5[9]  =  1'b0;
   assign  s_logisimBus5[10]  =  1'b0;
   assign  s_logisimBus5[11]  =  1'b0;
   assign  s_logisimBus5[12]  =  1'b0;
   assign  s_logisimBus5[13]  =  1'b0;
   assign  s_logisimBus5[14]  =  1'b0;
   assign  s_logisimBus5[15]  =  1'b0;
   assign  s_logisimBus5[16]  =  1'b0;
   assign  s_logisimBus5[17]  =  1'b0;
   assign  s_logisimBus5[18]  =  1'b0;
   assign  s_logisimBus5[19]  =  1'b0;
   assign  s_logisimBus5[20]  =  1'b0;
   assign  s_logisimBus5[21]  =  1'b0;
   assign  s_logisimBus5[22]  =  1'b0;
   assign  s_logisimBus5[23]  =  1'b0;
   assign  s_logisimBus5[24]  =  1'b0;
   assign  s_logisimBus5[25]  =  1'b0;
   assign  s_logisimBus5[26]  =  1'b0;
   assign  s_logisimBus5[27]  =  1'b0;
   assign  s_logisimBus5[28]  =  1'b0;
   assign  s_logisimBus5[29]  =  1'b0;
   assign  s_logisimBus5[30]  =  1'b0;
   assign  s_logisimBus5[31]  =  1'b0;


   // Ground
   assign  s_logisimNet20  =  1'b0;


   // Ground
   assign  s_logisimNet48  =  1'b0;


   // Constant
   assign  s_logisimBus2[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimNet60  =  1'b1;


   // Constant
   assign  s_logisimBus3[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimNet30  =  1'b1;


   // Constant
   assign  s_logisimNet101  =  1'b1;


   // Bit Extender
   assign  s_logisimBus104[0]  =  s_logisimBus63[0];
   assign  s_logisimBus104[1]  =  s_logisimBus63[1];
   assign  s_logisimBus104[2]  =  s_logisimBus63[2];
   assign  s_logisimBus104[3]  =  s_logisimBus63[3];
   assign  s_logisimBus104[4]  =  s_logisimBus63[4];
   assign  s_logisimBus104[5]  =  s_logisimBus63[5];
   assign  s_logisimBus104[6]  =  s_logisimBus63[6];
   assign  s_logisimBus104[7]  =  s_logisimBus63[7];
   assign  s_logisimBus104[8]  =  s_logisimBus63[8];
   assign  s_logisimBus104[9]  =  s_logisimBus63[9];
   assign  s_logisimBus104[10]  =  s_logisimBus63[10];
   assign  s_logisimBus104[11]  =  s_logisimBus63[11];
   assign  s_logisimBus104[12]  =  s_logisimBus63[12];
   assign  s_logisimBus104[13]  =  s_logisimBus63[13];
   assign  s_logisimBus104[14]  =  s_logisimBus63[14];
   assign  s_logisimBus104[15]  =  s_logisimBus63[15];
   assign  s_logisimBus104[16]  =  s_logisimBus63[15];
   assign  s_logisimBus104[17]  =  s_logisimBus63[15];
   assign  s_logisimBus104[18]  =  s_logisimBus63[15];
   assign  s_logisimBus104[19]  =  s_logisimBus63[15];
   assign  s_logisimBus104[20]  =  s_logisimBus63[15];
   assign  s_logisimBus104[21]  =  s_logisimBus63[15];
   assign  s_logisimBus104[22]  =  s_logisimBus63[15];
   assign  s_logisimBus104[23]  =  s_logisimBus63[15];
   assign  s_logisimBus104[24]  =  s_logisimBus63[15];
   assign  s_logisimBus104[25]  =  s_logisimBus63[15];
   assign  s_logisimBus104[26]  =  s_logisimBus63[15];
   assign  s_logisimBus104[27]  =  s_logisimBus63[15];
   assign  s_logisimBus104[28]  =  s_logisimBus63[15];
   assign  s_logisimBus104[29]  =  s_logisimBus63[15];
   assign  s_logisimBus104[30]  =  s_logisimBus63[15];
   assign  s_logisimBus104[31]  =  s_logisimBus63[15];


   // NOT Gate
   assign s_logisimNet10 = ~s_logisimNet64;

   // NOT Gate
   assign s_logisimNet36 = ~s_logisimNet78;

   // NOT Gate
   assign s_logisimNet18 = ~s_logisimNet112;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet25),
               .input2(s_logisimNet54),
               .result(s_logisimNet64));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet96),
               .input2(s_logisimNet10),
               .result(s_logisimNet70));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet36),
               .input2(s_logisimNet79),
               .result(s_logisimNet6));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet93),
               .input2(s_logisimNet78),
               .result(s_logisimNet97));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet97),
               .input2(s_logisimNet6),
               .result(s_logisimNet4));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus95[4:0]),
                 .muxIn_1(s_logisimBus120[4:0]),
                 .muxOut(s_logisimBus65[4:0]),
                 .sel(s_logisimNet43));

   Multiplexer_bus_32 #(.nrOfBits(32))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus15[31:0]),
                 .muxIn_1(s_logisimBus88[31:0]),
                 .muxIn_10(s_logisimBus35[31:0]),
                 .muxIn_11(s_logisimBus44[31:0]),
                 .muxIn_12(s_logisimBus28[31:0]),
                 .muxIn_13(s_logisimBus81[31:0]),
                 .muxIn_14(s_logisimBus32[31:0]),
                 .muxIn_15(s_logisimBus38[31:0]),
                 .muxIn_16(s_logisimBus49[31:0]),
                 .muxIn_17(s_logisimBus61[31:0]),
                 .muxIn_18(s_logisimBus12[31:0]),
                 .muxIn_19(s_logisimBus66[31:0]),
                 .muxIn_2(s_logisimBus52[31:0]),
                 .muxIn_20(s_logisimBus42[31:0]),
                 .muxIn_21(s_logisimBus80[31:0]),
                 .muxIn_22(s_logisimBus58[31:0]),
                 .muxIn_23(s_logisimBus51[31:0]),
                 .muxIn_24(s_logisimBus13[31:0]),
                 .muxIn_25(s_logisimBus57[31:0]),
                 .muxIn_26(s_logisimBus17[31:0]),
                 .muxIn_27(s_logisimBus71[31:0]),
                 .muxIn_28(s_logisimBus56[31:0]),
                 .muxIn_29(s_logisimBus67[31:0]),
                 .muxIn_3(s_logisimBus31[31:0]),
                 .muxIn_30(s_logisimBus62[31:0]),
                 .muxIn_31(s_logisimBus72[31:0]),
                 .muxIn_4(s_logisimBus21[31:0]),
                 .muxIn_5(s_logisimBus34[31:0]),
                 .muxIn_6(s_logisimBus8[31:0]),
                 .muxIn_7(s_logisimBus50[31:0]),
                 .muxIn_8(s_logisimBus22[31:0]),
                 .muxIn_9(s_logisimBus23[31:0]),
                 .muxOut(s_logisimBus68[31:0]),
                 .sel(s_logisimBus120[4:0]));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus45[31:0]),
                 .muxIn_1(s_logisimBus91[31:0]),
                 .muxOut(s_logisimBus39[31:0]),
                 .sel(s_logisimNet106));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus65[4:0]),
                 .muxIn_1(s_logisimBus37[4:0]),
                 .muxOut(s_logisimBus14[4:0]),
                 .sel(s_logisimNet77));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus39[31:0]),
                  .muxIn_1(s_logisimBus5[31:0]),
                  .muxOut(s_logisimBus40[31:0]),
                  .sel(s_logisimNet109));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus102[31:0]),
                  .muxIn_1(s_logisimBus105[31:0]),
                  .muxOut(s_logisimBus86[31:0]),
                  .sel(s_logisimNet87));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus105[31:0]),
                  .muxIn_1(s_logisimBus24[31:0]),
                  .muxOut(s_logisimBus82[31:0]),
                  .sel(s_logisimNet4));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus82[31:0]),
                  .muxIn_1(s_logisimBus91[31:0]),
                  .muxOut(s_logisimBus90[31:0]),
                  .sel(s_logisimNet75));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_14 (.enable(1'b1),
                  .muxIn_0(s_logisimBus90[31:0]),
                  .muxIn_1(s_logisimBus111[31:0]),
                  .muxOut(s_logisimBus110[31:0]),
                  .sel(s_logisimNet64));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_15 (.enable(1'b1),
                  .muxIn_0(s_logisimBus103[4:0]),
                  .muxIn_1(s_logisimBus95[4:0]),
                  .muxOut(s_logisimBus84[4:0]),
                  .sel(s_logisimNet109));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_16 (.enable(1'b1),
                  .muxIn_0(s_logisimBus86[31:0]),
                  .muxIn_1(s_logisimBus2[31:0]),
                  .muxOut(s_logisimBus83[31:0]),
                  .sel(s_logisimNet69));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_17 (.enable(1'b1),
                  .muxIn_0(s_logisimBus1[31:0]),
                  .muxIn_1(s_logisimBus9[31:0]),
                  .muxOut(s_logisimBus100[31:0]),
                  .sel(s_logisimNet46));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_18 (.aEqualsB(s_logisimNet25),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus116[5:0]),
                .dataB(s_logisimBus53[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_19 (.aEqualsB(s_logisimNet54),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus113[5:0]),
                .dataB(s_logisimBus76[5:0]));

   Comparator #(.nrOfBits(32),
                .twosComplement(1))
      ARITH_20 (.aEqualsB(s_logisimNet59),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus68[31:0]),
                .dataB(s_logisimBus47[31:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_21 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus105[31:0]),
                .dataB(s_logisimBus91[31:0]),
                .result(s_logisimBus24[31:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_22 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus9[31:0]),
                .dataB(s_logisimBus3[31:0]),
                .result(s_logisimBus1[31:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      PC (.clock(s_logisimNet112),
          .clockEnable(s_logisimNet55),
          .d(s_logisimBus110[31:0]),
          .q(s_logisimBus9[31:0]),
          .reset(s_logisimNet119),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_24 (.clock(s_logisimNet112),
                 .clockEnable(s_logisimNet115),
                 .d(s_logisimBus114[31:0]),
                 .q(s_logisimBus41[31:0]),
                 .reset(s_logisimNet119),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      ALU_res (.clock(s_logisimNet18),
               .clockEnable(s_logisimNet26),
               .d(s_logisimBus94[31:0]),
               .q(s_logisimBus99[31:0]),
               .reset(s_logisimNet119),
               .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(1))
      MEMORY_26 (.clock(s_logisimNet112),
                 .clockEnable(s_logisimNet60),
                 .d(s_logisimNet55),
                 .q(s_logisimNet7),
                 .reset(s_logisimNet119),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_27 (.clock(s_logisimNet112),
                 .clockEnable(s_logisimNet107),
                 .d(s_logisimBus104[31:0]),
                 .q(s_logisimBus91[31:0]),
                 .reset(s_logisimNet119),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_28 (.clock(s_logisimNet112),
                 .clockEnable(s_logisimNet107),
                 .d(s_logisimBus74[31:0]),
                 .q(s_logisimBus111[31:0]),
                 .reset(s_logisimNet119),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_29 (.clock(s_logisimNet112),
                 .clockEnable(s_logisimNet107),
                 .d(s_logisimBus98[31:0]),
                 .q(s_logisimBus45[31:0]),
                 .reset(s_logisimNet119),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      MEMORY_30 (.clock(s_logisimNet112),
                 .clockEnable(s_logisimNet107),
                 .d(s_logisimBus117[3:0]),
                 .q(s_logisimBus92[3:0]),
                 .reset(s_logisimNet119),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      instruction (.clock(s_logisimNet112),
                   .clockEnable(s_logisimNet30),
                   .d(s_logisimBus29[31:0]),
                   .q(s_logisimBus11[31:0]),
                   .reset(s_logisimNet119),
                   .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      pc_inc (.clock(s_logisimNet112),
              .clockEnable(s_logisimNet101),
              .d(s_logisimBus100[31:0]),
              .q(s_logisimBus105[31:0]),
              .reset(s_logisimNet119),
              .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   Control   ctrl (.ALUOp(s_logisimBus16[5:0]),
                   .ALUdone(s_logisimNet115),
                   .AluSrc(s_logisimNet106),
                   .MemToReg(s_logisimNet89),
                   .MemWrite(s_logisimNet73),
                   .RegDst(s_logisimNet43),
                   .RegWrite(s_logisimNet96),
                   .beq(s_logisimNet93),
                   .bne(s_logisimNet79),
                   .clk(s_logisimNet112),
                   .cpuid(s_logisimNet69),
                   .dedicated_reg(s_logisimNet77),
                   .done(s_logisimNet55),
                   .jmp(s_logisimNet75),
                   .opcode(s_logisimBus113[5:0]),
                   .reset(s_logisimNet119),
                   .s0(s_logisimNet0),
                   .s1(s_logisimNet107),
                   .s2(s_logisimNet26),
                   .s3(s_logisimNet19),
                   .s4(s_logisimNet27),
                   .sync(s_logisimNet33),
                   .write_src(s_logisimNet87));

   ALU   ALUcomp (.a(s_logisimBus111[31:0]),
                  .aluop(s_logisimBus92[3:0]),
                  .b(s_logisimBus40[31:0]),
                  .clk(s_logisimNet112),
                  .done(s_logisimNet115),
                  .output_inc(s_logisimNet20),
                  .output_inverted(s_logisimNet48),
                  .res_high(s_logisimBus114[31:0]),
                  .res_low(s_logisimBus94[31:0]),
                  .rst(s_logisimNet119),
                  .zero(s_logisimNet78));

   ALUcontrol   aluctrl (.ALUop(s_logisimBus117[3:0]),
                         .DIV(s_logisimNet85),
                         .MFHI(s_logisimNet118),
                         .funct(s_logisimBus116[5:0]),
                         .opcode(s_logisimBus113[5:0]),
                         .shift(s_logisimNet109));

   regfile   regf (.Aread0(s_logisimBus84[4:0]),
                   .Aread1(s_logisimBus95[4:0]),
                   .Awrite(s_logisimBus14[4:0]),
                   .Dread0(s_logisimBus74[31:0]),
                   .Dread1(s_logisimBus98[31:0]),
                   .Dwrite(s_logisimBus83[31:0]),
                   .R1(s_logisimBus88[31:0]),
                   .R10(s_logisimBus35[31:0]),
                   .R11(s_logisimBus44[31:0]),
                   .R12(s_logisimBus28[31:0]),
                   .R13(s_logisimBus81[31:0]),
                   .R14(s_logisimBus32[31:0]),
                   .R15(s_logisimBus38[31:0]),
                   .R16(s_logisimBus49[31:0]),
                   .R17(s_logisimBus61[31:0]),
                   .R18(s_logisimBus12[31:0]),
                   .R19(s_logisimBus66[31:0]),
                   .R2(s_logisimBus52[31:0]),
                   .R20(s_logisimBus42[31:0]),
                   .R21(s_logisimBus80[31:0]),
                   .R22(s_logisimBus58[31:0]),
                   .R23(s_logisimBus51[31:0]),
                   .R24(s_logisimBus13[31:0]),
                   .R25(s_logisimBus57[31:0]),
                   .R26(s_logisimBus17[31:0]),
                   .R27(s_logisimBus71[31:0]),
                   .R28(s_logisimBus56[31:0]),
                   .R29(s_logisimBus67[31:0]),
                   .R3(s_logisimBus31[31:0]),
                   .R30(s_logisimBus62[31:0]),
                   .R31(s_logisimBus72[31:0]),
                   .R4(s_logisimBus21[31:0]),
                   .R5(s_logisimBus34[31:0]),
                   .R6(s_logisimBus8[31:0]),
                   .R7(s_logisimBus50[31:0]),
                   .R8(s_logisimBus22[31:0]),
                   .R9(s_logisimBus23[31:0]),
                   .clk(s_logisimNet112),
                   .regWrite(s_logisimNet70),
                   .rst(s_logisimNet119));

   insctruction_decode   decode (.JAddress(),
                                 .funct(s_logisimBus116[5:0]),
                                 .imm(s_logisimBus63[15:0]),
                                 .instruction(s_logisimBus11[31:0]),
                                 .noOp(),
                                 .opcode(s_logisimBus113[5:0]),
                                 .rd(s_logisimBus120[4:0]),
                                 .rs(s_logisimBus103[4:0]),
                                 .rt(s_logisimBus95[4:0]),
                                 .shamt(s_logisimBus108[4:0]));

endmodule
