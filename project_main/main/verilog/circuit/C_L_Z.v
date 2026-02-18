/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : C_L_Z                                                        **
 **                                                                          **
 *****************************************************************************/

module C_L_Z( D,
              En,
              S,
              clk,
              cnt,
              in1,
              rst );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input        En;
   input        S;
   input        clk;
   input [31:0] in1;
   input        rst;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output       D;
   output [4:0] cnt;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [4:0]  s_logisimBus0;
   wire [31:0] s_logisimBus1;
   wire [4:0]  s_logisimBus10;
   wire [4:0]  s_logisimBus13;
   wire [4:0]  s_logisimBus15;
   wire [4:0]  s_logisimBus18;
   wire [4:0]  s_logisimBus21;
   wire [4:0]  s_logisimBus23;
   wire [31:0] s_logisimBus24;
   wire [4:0]  s_logisimBus26;
   wire [63:0] s_logisimBus30;
   wire [4:0]  s_logisimBus33;
   wire [4:0]  s_logisimBus4;
   wire [31:0] s_logisimBus5;
   wire [4:0]  s_logisimBus7;
   wire        s_logisimNet11;
   wire        s_logisimNet12;
   wire        s_logisimNet14;
   wire        s_logisimNet16;
   wire        s_logisimNet17;
   wire        s_logisimNet19;
   wire        s_logisimNet2;
   wire        s_logisimNet20;
   wire        s_logisimNet22;
   wire        s_logisimNet25;
   wire        s_logisimNet27;
   wire        s_logisimNet28;
   wire        s_logisimNet29;
   wire        s_logisimNet3;
   wire        s_logisimNet31;
   wire        s_logisimNet32;
   wire        s_logisimNet34;
   wire        s_logisimNet35;
   wire        s_logisimNet36;
   wire        s_logisimNet37;
   wire        s_logisimNet38;
   wire        s_logisimNet39;
   wire        s_logisimNet40;
   wire        s_logisimNet41;
   wire        s_logisimNet42;
   wire        s_logisimNet43;
   wire        s_logisimNet44;
   wire        s_logisimNet6;
   wire        s_logisimNet9;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus24[31:0] = in1;
   assign s_logisimNet14       = En;
   assign s_logisimNet16       = S;
   assign s_logisimNet34       = rst;
   assign s_logisimNet44       = clk;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign D   = s_logisimNet19;
   assign cnt = s_logisimBus13[4:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimNet25  =  1'b1;


   // Constant
   assign  s_logisimBus15[4:0]  =  {1'b0, 4'h1};


   // Constant
   assign  s_logisimBus10[4:0]  =  {1'b1, 4'hF};


   // Constant
   assign  s_logisimBus26[4:0]  =  {1'b0, 4'h0};


   // Constant
   assign  s_logisimBus33[4:0]  =  {1'b0, 4'h1};


   // Constant
   assign  s_logisimNet20  =  1'b1;


   // Constant
   assign  s_logisimBus23[4:0]  =  {1'b0, 4'h1};


   // NOT Gate
   assign s_logisimNet29 = ~s_logisimNet28;

   // NOT Gate
   assign s_logisimNet2 = ~s_logisimNet22;

   // NOT Gate
   assign s_logisimNet3 = ~s_logisimNet16;

   // NOT Gate
   assign s_logisimNet27 = ~s_logisimBus5[0];

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet20),
               .input2(s_logisimNet27),
               .result(s_logisimNet22));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet35),
               .input2(s_logisimNet39),
               .result(s_logisimNet11));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet37),
               .input2(s_logisimNet3),
               .result(s_logisimNet36));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_4 (.input1(s_logisimNet43),
               .input2(s_logisimNet14),
               .input3(s_logisimNet29),
               .result(s_logisimNet38));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet37),
               .input2(s_logisimNet16),
               .result(s_logisimNet35));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_6 (.input1(s_logisimNet43),
               .input2(s_logisimNet14),
               .input3(s_logisimNet28),
               .result(s_logisimNet40));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_7 (.input1(s_logisimNet42),
               .input2(s_logisimNet2),
               .result(s_logisimNet31));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_8 (.input1(s_logisimNet42),
               .input2(s_logisimNet22),
               .result(s_logisimNet9));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_9 (.input1(s_logisimNet35),
               .input2(s_logisimNet39),
               .result(s_logisimNet12));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_10 (.input1(s_logisimNet35),
                .input2(s_logisimNet39),
                .result(s_logisimNet6));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_11 (.input1(s_logisimNet31),
                .input2(s_logisimNet35),
                .result(s_logisimNet17));

   Multiplexer_bus_2 #(.nrOfBits(5))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus10[4:0]),
                  .muxIn_1(s_logisimBus21[4:0]),
                  .muxOut(s_logisimBus18[4:0]),
                  .sel(s_logisimNet39));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus24[31:0]),
                  .muxIn_1(s_logisimBus30[31:0]),
                  .muxOut(s_logisimBus1[31:0]),
                  .sel(s_logisimNet39));

   Adder #(.extendedBits(6),
           .nrOfBits(5))
      ARITH_14 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus7[4:0]),
                .dataB(s_logisimBus15[4:0]),
                .result(s_logisimBus4[4:0]));

   Subtractor #(.extendedBits(6),
                .nrOfBits(5))
      ARITH_15 (.borrowIn(1'b0),
                .borrowOut(),
                .dataA(s_logisimBus0[4:0]),
                .dataB(s_logisimBus33[4:0]),
                .result(s_logisimBus21[4:0]));

   Comparator #(.nrOfBits(5),
                .twosComplement(1))
      ARITH_16 (.aEqualsB(s_logisimNet28),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus0[4:0]),
                .dataB(s_logisimBus26[4:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(5))
      R1 (.clock(s_logisimNet44),
          .clockEnable(s_logisimNet9),
          .d(s_logisimBus4[4:0]),
          .q(s_logisimBus7[4:0]),
          .reset(s_logisimNet17),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(5))
      R2 (.clock(s_logisimNet44),
          .clockEnable(s_logisimNet40),
          .d(s_logisimBus7[4:0]),
          .q(s_logisimBus13[4:0]),
          .reset(s_logisimNet34),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(1))
      RD (.clock(s_logisimNet44),
          .clockEnable(s_logisimNet40),
          .d(s_logisimNet25),
          .q(s_logisimNet19),
          .reset(s_logisimNet35),
          .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      INIT (.clock(s_logisimNet44),
            .d(s_logisimNet36),
            .preset(s_logisimNet34),
            .q(s_logisimNet37),
            .qBar(),
            .reset(1'b0),
            .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      CBO (.clock(s_logisimNet44),
           .d(s_logisimNet11),
           .preset(1'b0),
           .q(s_logisimNet42),
           .qBar(),
           .reset(s_logisimNet34),
           .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      SHIFT (.clock(s_logisimNet44),
             .d(s_logisimNet38),
             .preset(1'b0),
             .q(s_logisimNet39),
             .qBar(),
             .reset(s_logisimNet34),
             .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      FINAL (.clock(s_logisimNet44),
             .d(s_logisimNet40),
             .preset(1'b0),
             .q(s_logisimNet41),
             .qBar(),
             .reset(s_logisimNet34),
             .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      CHECK (.clock(s_logisimNet44),
             .d(s_logisimNet42),
             .preset(1'b0),
             .q(s_logisimNet43),
             .qBar(),
             .reset(s_logisimNet34),
             .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(5))
      RN (.clock(s_logisimNet44),
          .clockEnable(s_logisimNet12),
          .d(s_logisimBus18[4:0]),
          .q(s_logisimBus0[4:0]),
          .reset(1'b0),
          .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      R0 (.clock(s_logisimNet44),
          .clockEnable(s_logisimNet6),
          .d(s_logisimBus1[31:0]),
          .q(s_logisimBus5[31:0]),
          .reset(1'b0),
          .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   S_R_L   c71 (.A(s_logisimBus5[31:0]),
                .res(s_logisimBus30[63:0]),
                .shamt(s_logisimBus23[4:0]));

endmodule
