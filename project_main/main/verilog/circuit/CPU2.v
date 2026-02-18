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
   wire [31:0] s_logisimBus110;
   wire [31:0] s_logisimBus111;
   wire [31:0] s_logisimBus112;
   wire [31:0] s_logisimBus113;
   wire [31:0] s_logisimBus114;
   wire [31:0] s_logisimBus115;
   wire [4:0]  s_logisimBus116;
   wire [31:0] s_logisimBus12;
   wire [4:0]  s_logisimBus13;
   wire [5:0]  s_logisimBus15;
   wire [5:0]  s_logisimBus16;
   wire [31:0] s_logisimBus17;
   wire [31:0] s_logisimBus18;
   wire [31:0] s_logisimBus2;
   wire [31:0] s_logisimBus22;
   wire [31:0] s_logisimBus23;
   wire [31:0] s_logisimBus24;
   wire [4:0]  s_logisimBus25;
   wire [31:0] s_logisimBus3;
   wire [31:0] s_logisimBus30;
   wire [31:0] s_logisimBus35;
   wire [3:0]  s_logisimBus36;
   wire [31:0] s_logisimBus4;
   wire [31:0] s_logisimBus40;
   wire [4:0]  s_logisimBus43;
   wire [31:0] s_logisimBus45;
   wire [31:0] s_logisimBus46;
   wire [31:0] s_logisimBus48;
   wire [31:0] s_logisimBus52;
   wire [31:0] s_logisimBus53;
   wire [31:0] s_logisimBus54;
   wire [31:0] s_logisimBus55;
   wire [5:0]  s_logisimBus56;
   wire [31:0] s_logisimBus6;
   wire [4:0]  s_logisimBus60;
   wire [31:0] s_logisimBus61;
   wire [4:0]  s_logisimBus63;
   wire [15:0] s_logisimBus64;
   wire [4:0]  s_logisimBus66;
   wire [31:0] s_logisimBus67;
   wire [31:0] s_logisimBus68;
   wire [4:0]  s_logisimBus73;
   wire [31:0] s_logisimBus75;
   wire [31:0] s_logisimBus76;
   wire [5:0]  s_logisimBus78;
   wire [31:0] s_logisimBus79;
   wire [5:0]  s_logisimBus81;
   wire [3:0]  s_logisimBus82;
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
   wire        s_logisimNet11;
   wire        s_logisimNet14;
   wire        s_logisimNet19;
   wire        s_logisimNet20;
   wire        s_logisimNet21;
   wire        s_logisimNet26;
   wire        s_logisimNet27;
   wire        s_logisimNet28;
   wire        s_logisimNet29;
   wire        s_logisimNet31;
   wire        s_logisimNet32;
   wire        s_logisimNet33;
   wire        s_logisimNet34;
   wire        s_logisimNet37;
   wire        s_logisimNet38;
   wire        s_logisimNet39;
   wire        s_logisimNet41;
   wire        s_logisimNet42;
   wire        s_logisimNet44;
   wire        s_logisimNet47;
   wire        s_logisimNet49;
   wire        s_logisimNet5;
   wire        s_logisimNet50;
   wire        s_logisimNet51;
   wire        s_logisimNet57;
   wire        s_logisimNet58;
   wire        s_logisimNet59;
   wire        s_logisimNet62;
   wire        s_logisimNet65;
   wire        s_logisimNet69;
   wire        s_logisimNet7;
   wire        s_logisimNet70;
   wire        s_logisimNet71;
   wire        s_logisimNet72;
   wire        s_logisimNet74;
   wire        s_logisimNet77;
   wire        s_logisimNet8;
   wire        s_logisimNet80;
   wire        s_logisimNet83;
   wire        s_logisimNet84;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus18[31:0] = instruction_fetch;
   assign s_logisimNet26       = synch_in;
   assign s_logisimNet77       = clk;
   assign s_logisimNet84       = rst;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALU_res_CPU     = s_logisimBus53[31:0];
   assign InstDone        = s_logisimNet8;
   assign MGHI            = s_logisimNet83;
   assign MemToReg        = s_logisimNet34;
   assign MemWrite        = s_logisimNet1;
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
   assign RegWrite        = s_logisimNet71;
   assign hi2             = s_logisimBus17[31:0];
   assign instruction_reg = s_logisimBus18[31:0];
   assign pc2             = s_logisimBus10[31:0];
   assign read2           = s_logisimBus40[31:0];
   assign s0              = s_logisimNet0;
   assign s1              = s_logisimNet72;
   assign s2              = s_logisimNet31;
   assign s3              = s_logisimNet20;
   assign s4              = s_logisimNet33;
   assign sync            = s_logisimNet41;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus43[4:0]  =  {1'b1, 4'hF};


   // Constant
   assign  s_logisimBus56[5:0]  =  {2'b00, 4'h8};


   // Constant
   assign  s_logisimBus15[5:0]  =  {2'b00, 4'h0};


   // Bit Extender
   assign  s_logisimBus6[0]  =  s_logisimBus73[0];
   assign  s_logisimBus6[1]  =  s_logisimBus73[1];
   assign  s_logisimBus6[2]  =  s_logisimBus73[2];
   assign  s_logisimBus6[3]  =  s_logisimBus73[3];
   assign  s_logisimBus6[4]  =  s_logisimBus73[4];
   assign  s_logisimBus6[5]  =  1'b0;
   assign  s_logisimBus6[6]  =  1'b0;
   assign  s_logisimBus6[7]  =  1'b0;
   assign  s_logisimBus6[8]  =  1'b0;
   assign  s_logisimBus6[9]  =  1'b0;
   assign  s_logisimBus6[10]  =  1'b0;
   assign  s_logisimBus6[11]  =  1'b0;
   assign  s_logisimBus6[12]  =  1'b0;
   assign  s_logisimBus6[13]  =  1'b0;
   assign  s_logisimBus6[14]  =  1'b0;
   assign  s_logisimBus6[15]  =  1'b0;
   assign  s_logisimBus6[16]  =  1'b0;
   assign  s_logisimBus6[17]  =  1'b0;
   assign  s_logisimBus6[18]  =  1'b0;
   assign  s_logisimBus6[19]  =  1'b0;
   assign  s_logisimBus6[20]  =  1'b0;
   assign  s_logisimBus6[21]  =  1'b0;
   assign  s_logisimBus6[22]  =  1'b0;
   assign  s_logisimBus6[23]  =  1'b0;
   assign  s_logisimBus6[24]  =  1'b0;
   assign  s_logisimBus6[25]  =  1'b0;
   assign  s_logisimBus6[26]  =  1'b0;
   assign  s_logisimBus6[27]  =  1'b0;
   assign  s_logisimBus6[28]  =  1'b0;
   assign  s_logisimBus6[29]  =  1'b0;
   assign  s_logisimBus6[30]  =  1'b0;
   assign  s_logisimBus6[31]  =  1'b0;


   // Ground
   assign  s_logisimNet21  =  1'b0;


   // Ground
   assign  s_logisimNet47  =  1'b0;


   // Constant
   assign  s_logisimBus3[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimNet62  =  1'b1;


   // Constant
   assign  s_logisimBus4[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimNet39  =  1'b1;


   // Constant
   assign  s_logisimNet58  =  1'b1;


   // Bit Extender
   assign  s_logisimBus67[0]  =  s_logisimBus64[0];
   assign  s_logisimBus67[1]  =  s_logisimBus64[1];
   assign  s_logisimBus67[2]  =  s_logisimBus64[2];
   assign  s_logisimBus67[3]  =  s_logisimBus64[3];
   assign  s_logisimBus67[4]  =  s_logisimBus64[4];
   assign  s_logisimBus67[5]  =  s_logisimBus64[5];
   assign  s_logisimBus67[6]  =  s_logisimBus64[6];
   assign  s_logisimBus67[7]  =  s_logisimBus64[7];
   assign  s_logisimBus67[8]  =  s_logisimBus64[8];
   assign  s_logisimBus67[9]  =  s_logisimBus64[9];
   assign  s_logisimBus67[10]  =  s_logisimBus64[10];
   assign  s_logisimBus67[11]  =  s_logisimBus64[11];
   assign  s_logisimBus67[12]  =  s_logisimBus64[12];
   assign  s_logisimBus67[13]  =  s_logisimBus64[13];
   assign  s_logisimBus67[14]  =  s_logisimBus64[14];
   assign  s_logisimBus67[15]  =  s_logisimBus64[15];
   assign  s_logisimBus67[16]  =  s_logisimBus64[15];
   assign  s_logisimBus67[17]  =  s_logisimBus64[15];
   assign  s_logisimBus67[18]  =  s_logisimBus64[15];
   assign  s_logisimBus67[19]  =  s_logisimBus64[15];
   assign  s_logisimBus67[20]  =  s_logisimBus64[15];
   assign  s_logisimBus67[21]  =  s_logisimBus64[15];
   assign  s_logisimBus67[22]  =  s_logisimBus64[15];
   assign  s_logisimBus67[23]  =  s_logisimBus64[15];
   assign  s_logisimBus67[24]  =  s_logisimBus64[15];
   assign  s_logisimBus67[25]  =  s_logisimBus64[15];
   assign  s_logisimBus67[26]  =  s_logisimBus64[15];
   assign  s_logisimBus67[27]  =  s_logisimBus64[15];
   assign  s_logisimBus67[28]  =  s_logisimBus64[15];
   assign  s_logisimBus67[29]  =  s_logisimBus64[15];
   assign  s_logisimBus67[30]  =  s_logisimBus64[15];
   assign  s_logisimBus67[31]  =  s_logisimBus64[15];


   // NOT Gate
   assign s_logisimNet11 = ~s_logisimNet65;

   // NOT Gate
   assign s_logisimNet42 = ~s_logisimNet29;

   // NOT Gate
   assign s_logisimNet19 = ~s_logisimNet77;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet28),
               .input2(s_logisimNet57),
               .result(s_logisimNet65));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet50),
               .input2(s_logisimNet11),
               .result(s_logisimNet71));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet42),
               .input2(s_logisimNet37),
               .result(s_logisimNet7));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet44),
               .input2(s_logisimNet29),
               .result(s_logisimNet51));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet51),
               .input2(s_logisimNet7),
               .result(s_logisimNet5));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus60[4:0]),
                 .muxIn_1(s_logisimBus116[4:0]),
                 .muxOut(s_logisimBus66[4:0]),
                 .sel(s_logisimNet49));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus40[31:0]),
                 .muxIn_1(s_logisimBus54[31:0]),
                 .muxOut(s_logisimBus48[31:0]),
                 .sel(s_logisimNet69));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus66[4:0]),
                 .muxIn_1(s_logisimBus43[4:0]),
                 .muxOut(s_logisimBus13[4:0]),
                 .sel(s_logisimNet38));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus48[31:0]),
                 .muxIn_1(s_logisimBus6[31:0]),
                 .muxOut(s_logisimBus45[31:0]),
                 .sel(s_logisimNet74));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus61[31:0]),
                  .muxIn_1(s_logisimBus68[31:0]),
                  .muxOut(s_logisimBus30[31:0]),
                  .sel(s_logisimNet32));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus68[31:0]),
                  .muxIn_1(s_logisimBus24[31:0]),
                  .muxOut(s_logisimBus22[31:0]),
                  .sel(s_logisimNet5));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus22[31:0]),
                  .muxIn_1(s_logisimBus54[31:0]),
                  .muxOut(s_logisimBus35[31:0]),
                  .sel(s_logisimNet14));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus35[31:0]),
                  .muxIn_1(s_logisimBus76[31:0]),
                  .muxOut(s_logisimBus75[31:0]),
                  .sel(s_logisimNet65));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_14 (.enable(1'b1),
                  .muxIn_0(s_logisimBus63[4:0]),
                  .muxIn_1(s_logisimBus60[4:0]),
                  .muxOut(s_logisimBus25[4:0]),
                  .sel(s_logisimNet74));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_15 (.enable(1'b1),
                  .muxIn_0(s_logisimBus30[31:0]),
                  .muxIn_1(s_logisimBus3[31:0]),
                  .muxOut(s_logisimBus23[31:0]),
                  .sel(s_logisimNet70));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_16 (.enable(1'b1),
                  .muxIn_0(s_logisimBus2[31:0]),
                  .muxIn_1(s_logisimBus10[31:0]),
                  .muxOut(s_logisimBus55[31:0]),
                  .sel(s_logisimNet26));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_17 (.aEqualsB(s_logisimNet28),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus81[5:0]),
                .dataB(s_logisimBus56[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_18 (.aEqualsB(s_logisimNet57),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus78[5:0]),
                .dataB(s_logisimBus15[5:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_19 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus68[31:0]),
                .dataB(s_logisimBus54[31:0]),
                .result(s_logisimBus24[31:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_20 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus10[31:0]),
                .dataB(s_logisimBus4[31:0]),
                .result(s_logisimBus2[31:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      PC (.clock(s_logisimNet77),
          .clockEnable(s_logisimNet59),
          .d(s_logisimBus75[31:0]),
          .q(s_logisimBus10[31:0]),
          .reset(s_logisimNet84),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_22 (.clock(s_logisimNet77),
                 .clockEnable(s_logisimNet80),
                 .d(s_logisimBus79[31:0]),
                 .q(s_logisimBus17[31:0]),
                 .reset(s_logisimNet84),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      ALU_res (.clock(s_logisimNet19),
               .clockEnable(s_logisimNet31),
               .d(s_logisimBus46[31:0]),
               .q(s_logisimBus53[31:0]),
               .reset(s_logisimNet84),
               .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(1))
      MEMORY_24 (.clock(s_logisimNet77),
                 .clockEnable(s_logisimNet62),
                 .d(s_logisimNet59),
                 .q(s_logisimNet8),
                 .reset(s_logisimNet84),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_25 (.clock(s_logisimNet77),
                 .clockEnable(s_logisimNet72),
                 .d(s_logisimBus67[31:0]),
                 .q(s_logisimBus54[31:0]),
                 .reset(s_logisimNet84),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_26 (.clock(s_logisimNet77),
                 .clockEnable(s_logisimNet72),
                 .d(s_logisimBus9[31:0]),
                 .q(s_logisimBus76[31:0]),
                 .reset(s_logisimNet84),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_27 (.clock(s_logisimNet77),
                 .clockEnable(s_logisimNet72),
                 .d(s_logisimBus52[31:0]),
                 .q(s_logisimBus40[31:0]),
                 .reset(s_logisimNet84),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      MEMORY_28 (.clock(s_logisimNet77),
                 .clockEnable(s_logisimNet72),
                 .d(s_logisimBus82[3:0]),
                 .q(s_logisimBus36[3:0]),
                 .reset(s_logisimNet84),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      instruction (.clock(s_logisimNet77),
                   .clockEnable(s_logisimNet39),
                   .d(s_logisimBus18[31:0]),
                   .q(s_logisimBus12[31:0]),
                   .reset(s_logisimNet84),
                   .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      pc_inc (.clock(s_logisimNet77),
              .clockEnable(s_logisimNet58),
              .d(s_logisimBus55[31:0]),
              .q(s_logisimBus68[31:0]),
              .reset(s_logisimNet84),
              .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   Control   ctrl (.ALUOp(s_logisimBus16[5:0]),
                   .ALUdone(s_logisimNet80),
                   .AluSrc(s_logisimNet69),
                   .MemToReg(s_logisimNet34),
                   .MemWrite(s_logisimNet32),
                   .RegDst(s_logisimNet49),
                   .RegWrite(s_logisimNet50),
                   .beq(s_logisimNet44),
                   .bne(s_logisimNet37),
                   .clk(s_logisimNet77),
                   .cpuid(s_logisimNet70),
                   .dedicated_reg(s_logisimNet1),
                   .done(s_logisimNet59),
                   .jmp(s_logisimNet14),
                   .opcode(s_logisimBus78[5:0]),
                   .reset(s_logisimNet84),
                   .s0(s_logisimNet0),
                   .s1(s_logisimNet72),
                   .s2(s_logisimNet31),
                   .s3(s_logisimNet20),
                   .s4(s_logisimNet33),
                   .sync(s_logisimNet41),
                   .write_src(s_logisimNet38));

   ALU   ALUcomp (.a(s_logisimBus76[31:0]),
                  .aluop(s_logisimBus36[3:0]),
                  .b(s_logisimBus45[31:0]),
                  .clk(s_logisimNet77),
                  .done(s_logisimNet80),
                  .output_inc(s_logisimNet21),
                  .output_inverted(s_logisimNet47),
                  .res_high(s_logisimBus79[31:0]),
                  .res_low(s_logisimBus46[31:0]),
                  .rst(s_logisimNet84),
                  .zero(s_logisimNet29));

   ALUcontrol   aluctrl (.ALUop(s_logisimBus82[3:0]),
                         .DIV(s_logisimNet27),
                         .MFHI(s_logisimNet83),
                         .funct(s_logisimBus81[5:0]),
                         .opcode(s_logisimBus78[5:0]),
                         .shift(s_logisimNet74));

   regfile   regf (.Aread0(s_logisimBus25[4:0]),
                   .Aread1(s_logisimBus60[4:0]),
                   .Awrite(s_logisimBus13[4:0]),
                   .Dread0(s_logisimBus9[31:0]),
                   .Dread1(s_logisimBus52[31:0]),
                   .Dwrite(s_logisimBus23[31:0]),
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
                   .clk(s_logisimNet77),
                   .regWrite(s_logisimNet71),
                   .rst(s_logisimNet84));

   insctruction_decode   decode (.JAddress(),
                                 .funct(s_logisimBus81[5:0]),
                                 .imm(s_logisimBus64[15:0]),
                                 .instruction(s_logisimBus12[31:0]),
                                 .noOp(),
                                 .opcode(s_logisimBus78[5:0]),
                                 .rd(s_logisimBus116[4:0]),
                                 .rs(s_logisimBus63[4:0]),
                                 .rt(s_logisimBus60[4:0]),
                                 .shamt(s_logisimBus73[4:0]));

endmodule
