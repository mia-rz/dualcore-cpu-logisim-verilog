/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : divisor                                                      **
 **                                                                          **
 *****************************************************************************/

module divisor( clk,
                dividend,
                divisor,
                done,
                quotient,
                remainder,
                start );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input        clk;
   input [31:0] dividend;
   input [31:0] divisor;
   input        start;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output        done;
   output [31:0] quotient;
   output [31:0] remainder;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus0;
   wire [31:0] s_logisimBus11;
   wire [6:0]  s_logisimBus12;
   wire [31:0] s_logisimBus13;
   wire [31:0] s_logisimBus14;
   wire [4:0]  s_logisimBus16;
   wire [31:0] s_logisimBus17;
   wire [4:0]  s_logisimBus18;
   wire [6:0]  s_logisimBus19;
   wire [31:0] s_logisimBus2;
   wire [31:0] s_logisimBus20;
   wire [31:0] s_logisimBus21;
   wire [6:0]  s_logisimBus22;
   wire [6:0]  s_logisimBus23;
   wire [31:0] s_logisimBus24;
   wire [31:0] s_logisimBus25;
   wire [31:0] s_logisimBus27;
   wire [6:0]  s_logisimBus28;
   wire [31:0] s_logisimBus3;
   wire [31:0] s_logisimBus30;
   wire [31:0] s_logisimBus32;
   wire [31:0] s_logisimBus34;
   wire [31:0] s_logisimBus38;
   wire [31:0] s_logisimBus39;
   wire [31:0] s_logisimBus4;
   wire [6:0]  s_logisimBus40;
   wire [31:0] s_logisimBus41;
   wire [31:0] s_logisimBus42;
   wire [31:0] s_logisimBus43;
   wire [6:0]  s_logisimBus44;
   wire [31:0] s_logisimBus5;
   wire [4:0]  s_logisimBus6;
   wire [31:0] s_logisimBus9;
   wire        s_logisimNet1;
   wire        s_logisimNet10;
   wire        s_logisimNet15;
   wire        s_logisimNet26;
   wire        s_logisimNet29;
   wire        s_logisimNet31;
   wire        s_logisimNet33;
   wire        s_logisimNet35;
   wire        s_logisimNet36;
   wire        s_logisimNet37;
   wire        s_logisimNet7;
   wire        s_logisimNet8;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus39[31:0] = divisor;
   assign s_logisimBus43[31:0] = dividend;
   assign s_logisimNet10       = start;
   assign s_logisimNet7        = clk;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign done      = s_logisimNet1;
   assign quotient  = s_logisimBus30[31:0];
   assign remainder = s_logisimBus20[31:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus16[4:0]  =  {1'b0, 4'h1};


   // Constant
   assign  s_logisimBus40[6:0]  =  {3'b010, 4'h0};


   // Constant
   assign  s_logisimBus6[4:0]  =  {1'b1, 4'hF};


   // Bit Extender
   assign  s_logisimBus32[0]  =  s_logisimNet33;
   assign  s_logisimBus32[1]  =  1'b0;
   assign  s_logisimBus32[2]  =  1'b0;
   assign  s_logisimBus32[3]  =  1'b0;
   assign  s_logisimBus32[4]  =  1'b0;
   assign  s_logisimBus32[5]  =  1'b0;
   assign  s_logisimBus32[6]  =  1'b0;
   assign  s_logisimBus32[7]  =  1'b0;
   assign  s_logisimBus32[8]  =  1'b0;
   assign  s_logisimBus32[9]  =  1'b0;
   assign  s_logisimBus32[10]  =  1'b0;
   assign  s_logisimBus32[11]  =  1'b0;
   assign  s_logisimBus32[12]  =  1'b0;
   assign  s_logisimBus32[13]  =  1'b0;
   assign  s_logisimBus32[14]  =  1'b0;
   assign  s_logisimBus32[15]  =  1'b0;
   assign  s_logisimBus32[16]  =  1'b0;
   assign  s_logisimBus32[17]  =  1'b0;
   assign  s_logisimBus32[18]  =  1'b0;
   assign  s_logisimBus32[19]  =  1'b0;
   assign  s_logisimBus32[20]  =  1'b0;
   assign  s_logisimBus32[21]  =  1'b0;
   assign  s_logisimBus32[22]  =  1'b0;
   assign  s_logisimBus32[23]  =  1'b0;
   assign  s_logisimBus32[24]  =  1'b0;
   assign  s_logisimBus32[25]  =  1'b0;
   assign  s_logisimBus32[26]  =  1'b0;
   assign  s_logisimBus32[27]  =  1'b0;
   assign  s_logisimBus32[28]  =  1'b0;
   assign  s_logisimBus32[29]  =  1'b0;
   assign  s_logisimBus32[30]  =  1'b0;
   assign  s_logisimBus32[31]  =  1'b0;


   // Constant
   assign  s_logisimBus18[4:0]  =  {1'b0, 4'h1};


   // Constant
   assign  s_logisimBus42[31:0]  =  32'h00000001;


   // Constant
   assign  s_logisimBus4[31:0]  =  32'h00000000;


   // Constant
   assign  s_logisimBus28[6:0]  =  {3'b000, 4'h0};


   // Constant
   assign  s_logisimBus44[6:0]  =  {3'b000, 4'h1};


   // Constant
   assign  s_logisimNet29  =  1'b1;


   // Constant
   assign  s_logisimNet31  =  1'b1;


   // Constant
   assign  s_logisimNet37  =  1'b1;


   // Constant
   assign  s_logisimNet15  =  1'b1;


   // NOT Gate
   assign s_logisimNet36 = ~s_logisimNet10;

   // NOT Gate
   assign s_logisimNet8 = ~s_logisimNet35;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   OR_GATE_BUS #(.BubblesMask(2'b00),
                 .NrOfBits(32))
      GATES_1 (.input1(s_logisimBus13[31:0]),
               .input2(s_logisimBus42[31:0]),
               .result(s_logisimBus27[31:0]));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet26),
               .input2(s_logisimNet36),
               .result(s_logisimNet1));

   BitSelector #(.nrOfExtendedBits(33),
                 .nrOfInputBits(32),
                 .nrOfselBits(5))
      PLEXERS_3 (.dataIn(s_logisimBus2[31:0]),
                 .dataOut(s_logisimNet33),
                 .sel(s_logisimBus6[4:0]));

   Multiplexer_bus_2 #(.nrOfBits(7))
      PLEXERS_4 (.enable(1'b1),
                 .muxIn_0(s_logisimBus19[6:0]),
                 .muxIn_1(s_logisimBus22[6:0]),
                 .muxOut(s_logisimBus12[6:0]),
                 .sel(s_logisimNet26));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_5 (.enable(1'b1),
                 .muxIn_0(s_logisimBus5[31:0]),
                 .muxIn_1(s_logisimBus24[31:0]),
                 .muxOut(s_logisimBus21[31:0]),
                 .sel(s_logisimNet8));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus13[31:0]),
                 .muxIn_1(s_logisimBus27[31:0]),
                 .muxOut(s_logisimBus14[31:0]),
                 .sel(s_logisimNet8));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(32'd0),
                 .muxIn_1(s_logisimBus2[31:0]),
                 .muxOut(s_logisimBus30[31:0]),
                 .sel(s_logisimNet1));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(32'd0),
                 .muxIn_1(s_logisimBus11[31:0]),
                 .muxOut(s_logisimBus20[31:0]),
                 .sel(s_logisimNet1));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus21[31:0]),
                 .muxIn_1(s_logisimBus4[31:0]),
                 .muxOut(s_logisimBus0[31:0]),
                 .sel(s_logisimNet10));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus3[31:0]),
                  .muxIn_1(s_logisimBus39[31:0]),
                  .muxOut(s_logisimBus9[31:0]),
                  .sel(s_logisimNet10));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus14[31:0]),
                  .muxIn_1(s_logisimBus43[31:0]),
                  .muxOut(s_logisimBus25[31:0]),
                  .sel(s_logisimNet10));

   Multiplexer_bus_2 #(.nrOfBits(7))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus12[6:0]),
                  .muxIn_1(s_logisimBus28[6:0]),
                  .muxOut(s_logisimBus23[6:0]),
                  .sel(s_logisimNet10));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus0[31:0]),
                  .muxIn_1(s_logisimBus11[31:0]),
                  .muxOut(s_logisimBus34[31:0]),
                  .sel(s_logisimNet1));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_14 (.enable(1'b1),
                  .muxIn_0(s_logisimBus9[31:0]),
                  .muxIn_1(s_logisimBus3[31:0]),
                  .muxOut(s_logisimBus41[31:0]),
                  .sel(s_logisimNet1));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_15 (.enable(1'b1),
                  .muxIn_0(s_logisimBus25[31:0]),
                  .muxIn_1(s_logisimBus2[31:0]),
                  .muxOut(s_logisimBus17[31:0]),
                  .sel(s_logisimNet1));

   Shifter_32_bit #(.shifterMode(0))
      ARITH_16 (.dataA(s_logisimBus11[31:0]),
                .result(s_logisimBus38[31:0]),
                .shiftAmount(s_logisimBus16[4:0]));

   Comparator #(.nrOfBits(7),
                .twosComplement(0))
      ARITH_17 (.aEqualsB(s_logisimNet26),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus22[6:0]),
                .dataB(s_logisimBus40[6:0]));

   Adder #(.extendedBits(33),
           .nrOfBits(32))
      ARITH_18 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus38[31:0]),
                .dataB(s_logisimBus32[31:0]),
                .result(s_logisimBus5[31:0]));

   Shifter_32_bit #(.shifterMode(0))
      ARITH_19 (.dataA(s_logisimBus2[31:0]),
                .result(s_logisimBus13[31:0]),
                .shiftAmount(s_logisimBus18[4:0]));

   Subtractor #(.extendedBits(33),
                .nrOfBits(32))
      ARITH_20 (.borrowIn(1'b0),
                .borrowOut(),
                .dataA(s_logisimBus5[31:0]),
                .dataB(s_logisimBus3[31:0]),
                .result(s_logisimBus24[31:0]));

   Comparator #(.nrOfBits(32),
                .twosComplement(0))
      ARITH_21 (.aEqualsB(),
                .aGreaterThanB(),
                .aLessThanB(s_logisimNet35),
                .dataA(s_logisimBus5[31:0]),
                .dataB(s_logisimBus3[31:0]));

   Adder #(.extendedBits(8),
           .nrOfBits(7))
      ARITH_22 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus22[6:0]),
                .dataB(s_logisimBus44[6:0]),
                .result(s_logisimBus19[6:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      A (.clock(s_logisimNet7),
         .clockEnable(s_logisimNet29),
         .d(s_logisimBus34[31:0]),
         .q(s_logisimBus11[31:0]),
         .reset(1'b0),
         .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      B (.clock(s_logisimNet7),
         .clockEnable(s_logisimNet31),
         .d(s_logisimBus41[31:0]),
         .q(s_logisimBus3[31:0]),
         .reset(1'b0),
         .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      Q (.clock(s_logisimNet7),
         .clockEnable(s_logisimNet37),
         .d(s_logisimBus17[31:0]),
         .q(s_logisimBus2[31:0]),
         .reset(1'b0),
         .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(7))
      counter (.clock(s_logisimNet7),
               .clockEnable(s_logisimNet15),
               .d(s_logisimBus23[6:0]),
               .q(s_logisimBus22[6:0]),
               .reset(1'b0),
               .tick(1'b1));


endmodule
