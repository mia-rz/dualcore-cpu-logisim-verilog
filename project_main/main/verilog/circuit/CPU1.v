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
   wire [31:0] s_logisimBus1;
   wire [31:0] s_logisimBus10;
   wire [31:0] s_logisimBus100;
   wire [31:0] s_logisimBus101;
   wire [31:0] s_logisimBus102;
   wire [31:0] s_logisimBus103;
   wire [31:0] s_logisimBus104;
   wire [31:0] s_logisimBus105;
   wire [31:0] s_logisimBus106;
   wire [31:0] s_logisimBus107;
   wire [31:0] s_logisimBus108;
   wire [31:0] s_logisimBus109;
   wire [31:0] s_logisimBus11;
   wire [31:0] s_logisimBus110;
   wire [31:0] s_logisimBus111;
   wire [31:0] s_logisimBus112;
   wire [31:0] s_logisimBus113;
   wire [31:0] s_logisimBus114;
   wire [31:0] s_logisimBus115;
   wire [15:0] s_logisimBus12;
   wire [31:0] s_logisimBus15;
   wire [31:0] s_logisimBus17;
   wire [31:0] s_logisimBus18;
   wire [31:0] s_logisimBus20;
   wire [4:0]  s_logisimBus21;
   wire [31:0] s_logisimBus24;
   wire [31:0] s_logisimBus25;
   wire [31:0] s_logisimBus27;
   wire [31:0] s_logisimBus28;
   wire [31:0] s_logisimBus29;
   wire [31:0] s_logisimBus3;
   wire [4:0]  s_logisimBus32;
   wire [31:0] s_logisimBus34;
   wire [31:0] s_logisimBus38;
   wire [5:0]  s_logisimBus4;
   wire [31:0] s_logisimBus43;
   wire [4:0]  s_logisimBus44;
   wire [31:0] s_logisimBus45;
   wire [31:0] s_logisimBus47;
   wire [31:0] s_logisimBus48;
   wire [5:0]  s_logisimBus5;
   wire [31:0] s_logisimBus53;
   wire [5:0]  s_logisimBus56;
   wire [31:0] s_logisimBus59;
   wire [31:0] s_logisimBus61;
   wire [4:0]  s_logisimBus62;
   wire [31:0] s_logisimBus63;
   wire [4:0]  s_logisimBus65;
   wire [4:0]  s_logisimBus66;
   wire [31:0] s_logisimBus67;
   wire [4:0]  s_logisimBus7;
   wire [3:0]  s_logisimBus70;
   wire [31:0] s_logisimBus74;
   wire [5:0]  s_logisimBus76;
   wire [3:0]  s_logisimBus77;
   wire [4:0]  s_logisimBus79;
   wire [5:0]  s_logisimBus80;
   wire [31:0] s_logisimBus81;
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
   wire        s_logisimNet13;
   wire        s_logisimNet14;
   wire        s_logisimNet16;
   wire        s_logisimNet19;
   wire        s_logisimNet2;
   wire        s_logisimNet22;
   wire        s_logisimNet23;
   wire        s_logisimNet26;
   wire        s_logisimNet30;
   wire        s_logisimNet31;
   wire        s_logisimNet33;
   wire        s_logisimNet35;
   wire        s_logisimNet36;
   wire        s_logisimNet37;
   wire        s_logisimNet39;
   wire        s_logisimNet40;
   wire        s_logisimNet41;
   wire        s_logisimNet42;
   wire        s_logisimNet46;
   wire        s_logisimNet49;
   wire        s_logisimNet50;
   wire        s_logisimNet51;
   wire        s_logisimNet52;
   wire        s_logisimNet54;
   wire        s_logisimNet55;
   wire        s_logisimNet57;
   wire        s_logisimNet58;
   wire        s_logisimNet6;
   wire        s_logisimNet60;
   wire        s_logisimNet64;
   wire        s_logisimNet68;
   wire        s_logisimNet69;
   wire        s_logisimNet71;
   wire        s_logisimNet72;
   wire        s_logisimNet73;
   wire        s_logisimNet75;
   wire        s_logisimNet78;
   wire        s_logisimNet8;
   wire        s_logisimNet82;
   wire        s_logisimNet83;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus47[31:0] = instruction_fetch;
   assign s_logisimNet31       = synch_in;
   assign s_logisimNet75       = clk;
   assign s_logisimNet83       = rst;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALU_res_CPU     = s_logisimBus10[31:0];
   assign InstDone        = s_logisimNet22;
   assign MGHI            = s_logisimNet78;
   assign MemToReg        = s_logisimNet37;
   assign MemWrite        = s_logisimNet6;
   assign R1              = s_logisimBus85[31:0];
   assign R10             = s_logisimBus94[31:0];
   assign R11             = s_logisimBus95[31:0];
   assign R12             = s_logisimBus96[31:0];
   assign R13             = s_logisimBus97[31:0];
   assign R14             = s_logisimBus98[31:0];
   assign R15             = s_logisimBus99[31:0];
   assign R16             = s_logisimBus100[31:0];
   assign R17             = s_logisimBus101[31:0];
   assign R18             = s_logisimBus102[31:0];
   assign R19             = s_logisimBus103[31:0];
   assign R2              = s_logisimBus86[31:0];
   assign R20             = s_logisimBus104[31:0];
   assign R21             = s_logisimBus105[31:0];
   assign R22             = s_logisimBus106[31:0];
   assign R23             = s_logisimBus107[31:0];
   assign R24             = s_logisimBus108[31:0];
   assign R25             = s_logisimBus109[31:0];
   assign R26             = s_logisimBus110[31:0];
   assign R27             = s_logisimBus111[31:0];
   assign R28             = s_logisimBus112[31:0];
   assign R29             = s_logisimBus113[31:0];
   assign R3              = s_logisimBus87[31:0];
   assign R30             = s_logisimBus114[31:0];
   assign R31             = s_logisimBus115[31:0];
   assign R4              = s_logisimBus88[31:0];
   assign R5              = s_logisimBus89[31:0];
   assign R6              = s_logisimBus90[31:0];
   assign R7              = s_logisimBus91[31:0];
   assign R8              = s_logisimBus92[31:0];
   assign R9              = s_logisimBus93[31:0];
   assign RegWrite        = s_logisimNet68;
   assign hi1             = s_logisimBus29[31:0];
   assign instruction_reg = s_logisimBus47[31:0];
   assign pc1             = s_logisimBus3[31:0];
   assign read1           = s_logisimBus48[31:0];
   assign s0              = s_logisimNet2;
   assign s1              = s_logisimNet52;
   assign s2              = s_logisimNet71;
   assign s3              = s_logisimNet13;
   assign s4              = s_logisimNet33;
   assign sync            = s_logisimNet30;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus44[4:0]  =  {1'b1, 4'hF};


   // Constant
   assign  s_logisimBus20[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimNet55  =  1'b1;


   // Constant
   assign  s_logisimBus1[31:0]  =  32'h00000000;


   // Constant
   assign  s_logisimNet64  =  1'b1;


   // Constant
   assign  s_logisimNet46  =  1'b1;


   // Bit Extender
   assign  s_logisimBus59[0]  =  s_logisimBus12[0];
   assign  s_logisimBus59[1]  =  s_logisimBus12[1];
   assign  s_logisimBus59[2]  =  s_logisimBus12[2];
   assign  s_logisimBus59[3]  =  s_logisimBus12[3];
   assign  s_logisimBus59[4]  =  s_logisimBus12[4];
   assign  s_logisimBus59[5]  =  s_logisimBus12[5];
   assign  s_logisimBus59[6]  =  s_logisimBus12[6];
   assign  s_logisimBus59[7]  =  s_logisimBus12[7];
   assign  s_logisimBus59[8]  =  s_logisimBus12[8];
   assign  s_logisimBus59[9]  =  s_logisimBus12[9];
   assign  s_logisimBus59[10]  =  s_logisimBus12[10];
   assign  s_logisimBus59[11]  =  s_logisimBus12[11];
   assign  s_logisimBus59[12]  =  s_logisimBus12[12];
   assign  s_logisimBus59[13]  =  s_logisimBus12[13];
   assign  s_logisimBus59[14]  =  s_logisimBus12[14];
   assign  s_logisimBus59[15]  =  s_logisimBus12[15];
   assign  s_logisimBus59[16]  =  s_logisimBus12[15];
   assign  s_logisimBus59[17]  =  s_logisimBus12[15];
   assign  s_logisimBus59[18]  =  s_logisimBus12[15];
   assign  s_logisimBus59[19]  =  s_logisimBus12[15];
   assign  s_logisimBus59[20]  =  s_logisimBus12[15];
   assign  s_logisimBus59[21]  =  s_logisimBus12[15];
   assign  s_logisimBus59[22]  =  s_logisimBus12[15];
   assign  s_logisimBus59[23]  =  s_logisimBus12[15];
   assign  s_logisimBus59[24]  =  s_logisimBus12[15];
   assign  s_logisimBus59[25]  =  s_logisimBus12[15];
   assign  s_logisimBus59[26]  =  s_logisimBus12[15];
   assign  s_logisimBus59[27]  =  s_logisimBus12[15];
   assign  s_logisimBus59[28]  =  s_logisimBus12[15];
   assign  s_logisimBus59[29]  =  s_logisimBus12[15];
   assign  s_logisimBus59[30]  =  s_logisimBus12[15];
   assign  s_logisimBus59[31]  =  s_logisimBus12[15];


   // Bit Extender
   assign  s_logisimBus27[0]  =  s_logisimBus32[0];
   assign  s_logisimBus27[1]  =  s_logisimBus32[1];
   assign  s_logisimBus27[2]  =  s_logisimBus32[2];
   assign  s_logisimBus27[3]  =  s_logisimBus32[3];
   assign  s_logisimBus27[4]  =  s_logisimBus32[4];
   assign  s_logisimBus27[5]  =  1'b0;
   assign  s_logisimBus27[6]  =  1'b0;
   assign  s_logisimBus27[7]  =  1'b0;
   assign  s_logisimBus27[8]  =  1'b0;
   assign  s_logisimBus27[9]  =  1'b0;
   assign  s_logisimBus27[10]  =  1'b0;
   assign  s_logisimBus27[11]  =  1'b0;
   assign  s_logisimBus27[12]  =  1'b0;
   assign  s_logisimBus27[13]  =  1'b0;
   assign  s_logisimBus27[14]  =  1'b0;
   assign  s_logisimBus27[15]  =  1'b0;
   assign  s_logisimBus27[16]  =  1'b0;
   assign  s_logisimBus27[17]  =  1'b0;
   assign  s_logisimBus27[18]  =  1'b0;
   assign  s_logisimBus27[19]  =  1'b0;
   assign  s_logisimBus27[20]  =  1'b0;
   assign  s_logisimBus27[21]  =  1'b0;
   assign  s_logisimBus27[22]  =  1'b0;
   assign  s_logisimBus27[23]  =  1'b0;
   assign  s_logisimBus27[24]  =  1'b0;
   assign  s_logisimBus27[25]  =  1'b0;
   assign  s_logisimBus27[26]  =  1'b0;
   assign  s_logisimBus27[27]  =  1'b0;
   assign  s_logisimBus27[28]  =  1'b0;
   assign  s_logisimBus27[29]  =  1'b0;
   assign  s_logisimBus27[30]  =  1'b0;
   assign  s_logisimBus27[31]  =  1'b0;


   // Constant
   assign  s_logisimBus56[5:0]  =  {2'b00, 4'h8};


   // Ground
   assign  s_logisimNet40  =  1'b0;


   // Constant
   assign  s_logisimBus4[5:0]  =  {2'b00, 4'h0};


   // Ground
   assign  s_logisimNet26  =  1'b0;


   // NOT Gate
   assign s_logisimNet54 = ~s_logisimNet69;

   // NOT Gate
   assign s_logisimNet0 = ~s_logisimNet41;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet54),
               .input2(s_logisimNet36),
               .result(s_logisimNet19));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet50),
               .input2(s_logisimNet69),
               .result(s_logisimNet57));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet57),
               .input2(s_logisimNet19),
               .result(s_logisimNet14));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet16),
               .input2(s_logisimNet58),
               .result(s_logisimNet41));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet51),
               .input2(s_logisimNet0),
               .result(s_logisimNet68));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus62[4:0]),
                 .muxIn_1(s_logisimBus79[4:0]),
                 .muxOut(s_logisimBus66[4:0]),
                 .sel(s_logisimNet49));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus66[4:0]),
                 .muxIn_1(s_logisimBus44[4:0]),
                 .muxOut(s_logisimBus7[4:0]),
                 .sel(s_logisimNet39));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus38[31:0]),
                 .muxIn_1(s_logisimBus28[31:0]),
                 .muxOut(s_logisimBus34[31:0]),
                 .sel(s_logisimNet14));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus63[31:0]),
                 .muxIn_1(s_logisimBus38[31:0]),
                 .muxOut(s_logisimBus25[31:0]),
                 .sel(s_logisimNet35));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus34[31:0]),
                  .muxIn_1(s_logisimBus67[31:0]),
                  .muxOut(s_logisimBus45[31:0]),
                  .sel(s_logisimNet23));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus45[31:0]),
                  .muxIn_1(s_logisimBus53[31:0]),
                  .muxOut(s_logisimBus74[31:0]),
                  .sel(s_logisimNet41));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus11[31:0]),
                  .muxIn_1(s_logisimBus3[31:0]),
                  .muxOut(s_logisimBus61[31:0]),
                  .sel(s_logisimNet31));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus65[4:0]),
                  .muxIn_1(s_logisimBus62[4:0]),
                  .muxOut(s_logisimBus21[4:0]),
                  .sel(s_logisimNet73));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_14 (.enable(1'b1),
                  .muxIn_0(s_logisimBus48[31:0]),
                  .muxIn_1(s_logisimBus67[31:0]),
                  .muxOut(s_logisimBus15[31:0]),
                  .sel(s_logisimNet60));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_15 (.enable(1'b1),
                  .muxIn_0(s_logisimBus25[31:0]),
                  .muxIn_1(s_logisimBus1[31:0]),
                  .muxOut(s_logisimBus18[31:0]),
                  .sel(s_logisimNet72));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_16 (.enable(1'b1),
                  .muxIn_0(s_logisimBus15[31:0]),
                  .muxIn_1(s_logisimBus27[31:0]),
                  .muxOut(s_logisimBus9[31:0]),
                  .sel(s_logisimNet73));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_17 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus38[31:0]),
                .dataB(s_logisimBus67[31:0]),
                .result(s_logisimBus28[31:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_18 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus3[31:0]),
                .dataB(s_logisimBus20[31:0]),
                .result(s_logisimBus11[31:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_19 (.aEqualsB(s_logisimNet16),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus76[5:0]),
                .dataB(s_logisimBus56[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_20 (.aEqualsB(s_logisimNet58),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus80[5:0]),
                .dataB(s_logisimBus4[5:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_21 (.clock(s_logisimNet75),
                 .clockEnable(s_logisimNet82),
                 .d(s_logisimBus81[31:0]),
                 .q(s_logisimBus29[31:0]),
                 .reset(s_logisimNet83),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      PC (.clock(s_logisimNet75),
          .clockEnable(s_logisimNet42),
          .d(s_logisimBus74[31:0]),
          .q(s_logisimBus3[31:0]),
          .reset(s_logisimNet83),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      instruction (.clock(s_logisimNet75),
                   .clockEnable(s_logisimNet55),
                   .d(s_logisimBus47[31:0]),
                   .q(s_logisimBus43[31:0]),
                   .reset(s_logisimNet83),
                   .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      pc_inc (.clock(s_logisimNet75),
              .clockEnable(s_logisimNet64),
              .d(s_logisimBus61[31:0]),
              .q(s_logisimBus38[31:0]),
              .reset(s_logisimNet83),
              .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(1))
      MEMORY_25 (.clock(s_logisimNet75),
                 .clockEnable(s_logisimNet46),
                 .d(s_logisimNet42),
                 .q(s_logisimNet22),
                 .reset(s_logisimNet83),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_26 (.clock(s_logisimNet75),
                 .clockEnable(s_logisimNet52),
                 .d(s_logisimBus59[31:0]),
                 .q(s_logisimBus67[31:0]),
                 .reset(s_logisimNet83),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_27 (.clock(s_logisimNet75),
                 .clockEnable(s_logisimNet52),
                 .d(s_logisimBus17[31:0]),
                 .q(s_logisimBus48[31:0]),
                 .reset(s_logisimNet83),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      MEMORY_28 (.clock(s_logisimNet75),
                 .clockEnable(s_logisimNet52),
                 .d(s_logisimBus77[3:0]),
                 .q(s_logisimBus70[3:0]),
                 .reset(s_logisimNet83),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_29 (.clock(s_logisimNet75),
                 .clockEnable(s_logisimNet52),
                 .d(s_logisimBus84[31:0]),
                 .q(s_logisimBus53[31:0]),
                 .reset(s_logisimNet83),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      ALU_res (.clock(s_logisimNet75),
               .clockEnable(s_logisimNet71),
               .d(s_logisimBus24[31:0]),
               .q(s_logisimBus10[31:0]),
               .reset(s_logisimNet83),
               .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   ALUcontrol   aluctrl (.ALUop(s_logisimBus77[3:0]),
                         .DIV(s_logisimNet8),
                         .MFHI(s_logisimNet78),
                         .funct(s_logisimBus76[5:0]),
                         .opcode(s_logisimBus80[5:0]),
                         .shift(s_logisimNet73));

   insctruction_decode   decode (.JAddress(),
                                 .funct(s_logisimBus76[5:0]),
                                 .imm(s_logisimBus12[15:0]),
                                 .instruction(s_logisimBus43[31:0]),
                                 .noOp(),
                                 .opcode(s_logisimBus80[5:0]),
                                 .rd(s_logisimBus79[4:0]),
                                 .rs(s_logisimBus65[4:0]),
                                 .rt(s_logisimBus62[4:0]),
                                 .shamt(s_logisimBus32[4:0]));

   Control   ctr2 (.ALUOp(s_logisimBus5[5:0]),
                   .ALUdone(s_logisimNet82),
                   .AluSrc(s_logisimNet60),
                   .MemToReg(s_logisimNet37),
                   .MemWrite(s_logisimNet35),
                   .RegDst(s_logisimNet49),
                   .RegWrite(s_logisimNet51),
                   .beq(s_logisimNet50),
                   .bne(s_logisimNet36),
                   .clk(s_logisimNet75),
                   .cpuid(s_logisimNet72),
                   .dedicated_reg(s_logisimNet6),
                   .done(s_logisimNet42),
                   .jmp(s_logisimNet23),
                   .opcode(s_logisimBus80[5:0]),
                   .reset(s_logisimNet83),
                   .s0(s_logisimNet2),
                   .s1(s_logisimNet52),
                   .s2(s_logisimNet71),
                   .s3(s_logisimNet13),
                   .s4(s_logisimNet33),
                   .sync(s_logisimNet30),
                   .write_src(s_logisimNet39));

   ALU   ALUcomp (.a(s_logisimBus53[31:0]),
                  .aluop(s_logisimBus70[3:0]),
                  .b(s_logisimBus9[31:0]),
                  .clk(s_logisimNet75),
                  .done(s_logisimNet82),
                  .output_inc(s_logisimNet40),
                  .output_inverted(s_logisimNet26),
                  .res_high(s_logisimBus81[31:0]),
                  .res_low(s_logisimBus24[31:0]),
                  .rst(s_logisimNet83),
                  .zero(s_logisimNet69));

   regfile   regf (.Aread0(s_logisimBus21[4:0]),
                   .Aread1(s_logisimBus62[4:0]),
                   .Awrite(s_logisimBus7[4:0]),
                   .Dread0(s_logisimBus84[31:0]),
                   .Dread1(s_logisimBus17[31:0]),
                   .Dwrite(s_logisimBus18[31:0]),
                   .R1(s_logisimBus85[31:0]),
                   .R10(s_logisimBus94[31:0]),
                   .R11(s_logisimBus95[31:0]),
                   .R12(s_logisimBus96[31:0]),
                   .R13(s_logisimBus97[31:0]),
                   .R14(s_logisimBus98[31:0]),
                   .R15(s_logisimBus99[31:0]),
                   .R16(s_logisimBus100[31:0]),
                   .R17(s_logisimBus101[31:0]),
                   .R18(s_logisimBus102[31:0]),
                   .R19(s_logisimBus103[31:0]),
                   .R2(s_logisimBus86[31:0]),
                   .R20(s_logisimBus104[31:0]),
                   .R21(s_logisimBus105[31:0]),
                   .R22(s_logisimBus106[31:0]),
                   .R23(s_logisimBus107[31:0]),
                   .R24(s_logisimBus108[31:0]),
                   .R25(s_logisimBus109[31:0]),
                   .R26(s_logisimBus110[31:0]),
                   .R27(s_logisimBus111[31:0]),
                   .R28(s_logisimBus112[31:0]),
                   .R29(s_logisimBus113[31:0]),
                   .R3(s_logisimBus87[31:0]),
                   .R30(s_logisimBus114[31:0]),
                   .R31(s_logisimBus115[31:0]),
                   .R4(s_logisimBus88[31:0]),
                   .R5(s_logisimBus89[31:0]),
                   .R6(s_logisimBus90[31:0]),
                   .R7(s_logisimBus91[31:0]),
                   .R8(s_logisimBus92[31:0]),
                   .R9(s_logisimBus93[31:0]),
                   .clk(s_logisimNet75),
                   .regWrite(s_logisimNet68),
                   .rst(s_logisimNet83));

endmodule
