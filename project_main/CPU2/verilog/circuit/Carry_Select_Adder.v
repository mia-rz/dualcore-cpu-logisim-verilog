/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : Carry_Select_Adder                                           **
 **                                                                          **
 *****************************************************************************/

module Carry_Select_Adder( a,
                           b,
                           c_in,
                           res );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input [63:0] a;
   input [63:0] b;
   input        c_in;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [63:0] res;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [7:0]  s_logisimBus15;
   wire [7:0]  s_logisimBus19;
   wire [63:0] s_logisimBus21;
   wire [63:0] s_logisimBus24;
   wire [7:0]  s_logisimBus26;
   wire [7:0]  s_logisimBus30;
   wire [7:0]  s_logisimBus32;
   wire [7:0]  s_logisimBus33;
   wire [7:0]  s_logisimBus34;
   wire [63:0] s_logisimBus38;
   wire [7:0]  s_logisimBus41;
   wire [7:0]  s_logisimBus44;
   wire [7:0]  s_logisimBus53;
   wire [7:0]  s_logisimBus54;
   wire [7:0]  s_logisimBus57;
   wire [7:0]  s_logisimBus60;
   wire [7:0]  s_logisimBus7;
   wire        s_logisimNet0;
   wire        s_logisimNet13;
   wire        s_logisimNet14;
   wire        s_logisimNet16;
   wire        s_logisimNet20;
   wire        s_logisimNet23;
   wire        s_logisimNet29;
   wire        s_logisimNet31;
   wire        s_logisimNet35;
   wire        s_logisimNet37;
   wire        s_logisimNet39;
   wire        s_logisimNet40;
   wire        s_logisimNet42;
   wire        s_logisimNet46;
   wire        s_logisimNet51;
   wire        s_logisimNet52;
   wire        s_logisimNet55;
   wire        s_logisimNet59;
   wire        s_logisimNet61;
   wire        s_logisimNet62;
   wire        s_logisimNet63;
   wire        s_logisimNet64;
   wire        s_logisimNet65;
   wire        s_logisimNet66;
   wire        s_logisimNet67;
   wire        s_logisimNet8;
   wire        s_logisimNet9;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus21[63:0] = b;
   assign s_logisimBus24[63:0] = a;
   assign s_logisimNet59       = c_in;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign res = s_logisimBus38[63:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimNet61  =  1'b1;


   // Constant
   assign  s_logisimNet62  =  1'b1;


   // Constant
   assign  s_logisimNet63  =  1'b1;


   // Constant
   assign  s_logisimNet64  =  1'b1;


   // Constant
   assign  s_logisimNet65  =  1'b1;


   // Constant
   assign  s_logisimNet66  =  1'b1;


   // Constant
   assign  s_logisimNet67  =  1'b1;


   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   Multiplexer_2   PLEXERS_1 (.enable(1'b1),
                              .muxIn_0(s_logisimNet0),
                              .muxIn_1(s_logisimNet8),
                              .muxOut(s_logisimNet35),
                              .sel(s_logisimNet39));

   Multiplexer_2   PLEXERS_2 (.enable(1'b1),
                              .muxIn_0(s_logisimNet46),
                              .muxIn_1(s_logisimNet13),
                              .muxOut(s_logisimNet23),
                              .sel(s_logisimNet35));

   Multiplexer_2   PLEXERS_3 (.enable(1'b1),
                              .muxIn_0(s_logisimNet55),
                              .muxIn_1(s_logisimNet42),
                              .muxOut(s_logisimNet31),
                              .sel(s_logisimNet23));

   Multiplexer_2   PLEXERS_4 (.enable(1'b1),
                              .muxIn_0(s_logisimNet29),
                              .muxIn_1(s_logisimNet9),
                              .muxOut(s_logisimNet16),
                              .sel(s_logisimNet31));

   Multiplexer_2   PLEXERS_5 (.enable(1'b1),
                              .muxIn_0(s_logisimNet51),
                              .muxIn_1(s_logisimNet40),
                              .muxOut(s_logisimNet20),
                              .sel(s_logisimNet16));

   Multiplexer_2   PLEXERS_6 (.enable(1'b1),
                              .muxIn_0(s_logisimNet37),
                              .muxIn_1(s_logisimNet14),
                              .muxOut(s_logisimNet52),
                              .sel(s_logisimNet20));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus15[7:0]),
                 .muxIn_1(s_logisimBus26[7:0]),
                 .muxOut(s_logisimBus38[15:8]),
                 .sel(s_logisimNet39));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus7[7:0]),
                 .muxIn_1(s_logisimBus33[7:0]),
                 .muxOut(s_logisimBus38[23:16]),
                 .sel(s_logisimNet35));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus19[7:0]),
                 .muxIn_1(s_logisimBus53[7:0]),
                 .muxOut(s_logisimBus38[31:24]),
                 .sel(s_logisimNet23));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus44[7:0]),
                  .muxIn_1(s_logisimBus57[7:0]),
                  .muxOut(s_logisimBus38[39:32]),
                  .sel(s_logisimNet31));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus41[7:0]),
                  .muxIn_1(s_logisimBus60[7:0]),
                  .muxOut(s_logisimBus38[47:40]),
                  .sel(s_logisimNet16));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_12 (.enable(1'b1),
                  .muxIn_0(s_logisimBus30[7:0]),
                  .muxIn_1(s_logisimBus34[7:0]),
                  .muxOut(s_logisimBus38[55:48]),
                  .sel(s_logisimNet20));

   Multiplexer_bus_2 #(.nrOfBits(8))
      PLEXERS_13 (.enable(1'b1),
                  .muxIn_0(s_logisimBus32[7:0]),
                  .muxIn_1(s_logisimBus54[7:0]),
                  .muxOut(s_logisimBus38[63:56]),
                  .sel(s_logisimNet52));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_14 (.carryIn(1'b0),
                .carryOut(s_logisimNet0),
                .dataA(s_logisimBus24[15:8]),
                .dataB(s_logisimBus21[15:8]),
                .result(s_logisimBus15[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_15 (.carryIn(1'b0),
                .carryOut(s_logisimNet46),
                .dataA(s_logisimBus24[23:16]),
                .dataB(s_logisimBus21[23:16]),
                .result(s_logisimBus7[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_16 (.carryIn(1'b0),
                .carryOut(s_logisimNet55),
                .dataA(s_logisimBus24[31:24]),
                .dataB(s_logisimBus21[31:24]),
                .result(s_logisimBus19[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_17 (.carryIn(1'b0),
                .carryOut(s_logisimNet29),
                .dataA(s_logisimBus24[39:32]),
                .dataB(s_logisimBus21[39:32]),
                .result(s_logisimBus44[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_18 (.carryIn(1'b0),
                .carryOut(s_logisimNet51),
                .dataA(s_logisimBus24[47:40]),
                .dataB(s_logisimBus21[47:40]),
                .result(s_logisimBus41[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_19 (.carryIn(1'b0),
                .carryOut(s_logisimNet37),
                .dataA(s_logisimBus24[55:48]),
                .dataB(s_logisimBus21[55:48]),
                .result(s_logisimBus30[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_20 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus24[63:56]),
                .dataB(s_logisimBus21[63:56]),
                .result(s_logisimBus32[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_21 (.carryIn(s_logisimNet59),
                .carryOut(s_logisimNet39),
                .dataA(s_logisimBus24[7:0]),
                .dataB(s_logisimBus21[7:0]),
                .result(s_logisimBus38[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_22 (.carryIn(s_logisimNet61),
                .carryOut(s_logisimNet8),
                .dataA(s_logisimBus24[15:8]),
                .dataB(s_logisimBus21[15:8]),
                .result(s_logisimBus26[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_23 (.carryIn(s_logisimNet62),
                .carryOut(s_logisimNet13),
                .dataA(s_logisimBus24[23:16]),
                .dataB(s_logisimBus21[23:16]),
                .result(s_logisimBus33[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_24 (.carryIn(s_logisimNet63),
                .carryOut(s_logisimNet42),
                .dataA(s_logisimBus24[31:24]),
                .dataB(s_logisimBus21[31:24]),
                .result(s_logisimBus53[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_25 (.carryIn(s_logisimNet64),
                .carryOut(s_logisimNet9),
                .dataA(s_logisimBus24[39:32]),
                .dataB(s_logisimBus21[39:32]),
                .result(s_logisimBus57[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_26 (.carryIn(s_logisimNet65),
                .carryOut(s_logisimNet40),
                .dataA(s_logisimBus24[47:40]),
                .dataB(s_logisimBus21[47:40]),
                .result(s_logisimBus60[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_27 (.carryIn(s_logisimNet66),
                .carryOut(s_logisimNet14),
                .dataA(s_logisimBus24[55:48]),
                .dataB(s_logisimBus21[55:48]),
                .result(s_logisimBus34[7:0]));

   Adder #(.extendedBits(9),
           .nrOfBits(8))
      ARITH_28 (.carryIn(s_logisimNet67),
                .carryOut(),
                .dataA(s_logisimBus24[63:56]),
                .dataB(s_logisimBus21[63:56]),
                .result(s_logisimBus54[7:0]));


endmodule
