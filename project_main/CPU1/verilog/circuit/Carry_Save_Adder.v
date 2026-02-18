/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : Carry_Save_Adder                                             **
 **                                                                          **
 *****************************************************************************/

module Carry_Save_Adder( a,
                         b,
                         c,
                         c_in,
                         res );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input [63:0] a;
   input [63:0] b;
   input [63:0] c;
   input        c_in;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [63:0] res;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [63:0] s_logisimBus0;
   wire [63:0] s_logisimBus1;
   wire [63:0] s_logisimBus10;
   wire [63:0] s_logisimBus12;
   wire [63:0] s_logisimBus2;
   wire [63:0] s_logisimBus3;
   wire [63:0] s_logisimBus4;
   wire [63:0] s_logisimBus5;
   wire [63:0] s_logisimBus6;
   wire [63:0] s_logisimBus7;
   wire [63:0] s_logisimBus8;
   wire [5:0]  s_logisimBus9;
   wire        s_logisimNet11;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus0[63:0] = a;
   assign s_logisimBus1[63:0] = c;
   assign s_logisimBus2[63:0] = b;
   assign s_logisimNet11      = c_in;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign res = s_logisimBus12[63:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus9[5:0]  =  {2'b00, 4'h1};


   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE_BUS #(.BubblesMask(2'b00),
                  .NrOfBits(64))
      GATES_1 (.input1(s_logisimBus0[63:0]),
               .input2(s_logisimBus2[63:0]),
               .result(s_logisimBus5[63:0]));

   AND_GATE_BUS #(.BubblesMask(2'b00),
                  .NrOfBits(64))
      GATES_2 (.input1(s_logisimBus0[63:0]),
               .input2(s_logisimBus1[63:0]),
               .result(s_logisimBus8[63:0]));

   AND_GATE_BUS #(.BubblesMask(2'b00),
                  .NrOfBits(64))
      GATES_3 (.input1(s_logisimBus2[63:0]),
               .input2(s_logisimBus1[63:0]),
               .result(s_logisimBus3[63:0]));

   XOR_GATE_BUS_ONEHOT #(.BubblesMask(2'b00),
                         .NrOfBits(64))
      GATES_4 (.input1(s_logisimBus2[63:0]),
               .input2(s_logisimBus1[63:0]),
               .result(s_logisimBus4[63:0]));

   OR_GATE_BUS_3_INPUTS #(.BubblesMask(3'b000),
                          .NrOfBits(64))
      carry (.input1(s_logisimBus5[63:0]),
             .input2(s_logisimBus8[63:0]),
             .input3(s_logisimBus3[63:0]),
             .result(s_logisimBus6[63:0]));

   XOR_GATE_BUS_ONEHOT #(.BubblesMask(2'b00),
                         .NrOfBits(64))
      GATES_6 (.input1(s_logisimBus0[63:0]),
               .input2(s_logisimBus4[63:0]),
               .result(s_logisimBus7[63:0]));

   Shifter_64_bit #(.shifterMode(0))
      ARITH_7 (.dataA(s_logisimBus6[63:0]),
               .result(s_logisimBus10[63:0]),
               .shiftAmount(s_logisimBus9[5:0]));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   Carry_Select_Adder   c22 (.a(s_logisimBus7[63:0]),
                             .b(64'd0),
                             .c_in(s_logisimNet11),
                             .res(s_logisimBus12[63:0]));

endmodule
