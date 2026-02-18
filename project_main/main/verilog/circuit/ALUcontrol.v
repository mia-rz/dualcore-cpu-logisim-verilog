/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : ALUcontrol                                                   **
 **                                                                          **
 *****************************************************************************/

module ALUcontrol( ALUop,
                   DIV,
                   MFHI,
                   funct,
                   opcode,
                   shift );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input [5:0] funct;
   input [5:0] opcode;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [3:0] ALUop;
   output       DIV;
   output       MFHI;
   output       shift;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [3:0] s_logisimBus0;
   wire [3:0] s_logisimBus1;
   wire [3:0] s_logisimBus10;
   wire [3:0] s_logisimBus13;
   wire [3:0] s_logisimBus14;
   wire [3:0] s_logisimBus15;
   wire [3:0] s_logisimBus17;
   wire [3:0] s_logisimBus19;
   wire [3:0] s_logisimBus2;
   wire [3:0] s_logisimBus20;
   wire [3:0] s_logisimBus21;
   wire [5:0] s_logisimBus23;
   wire [3:0] s_logisimBus24;
   wire [3:0] s_logisimBus25;
   wire [3:0] s_logisimBus28;
   wire [3:0] s_logisimBus29;
   wire [3:0] s_logisimBus3;
   wire [3:0] s_logisimBus32;
   wire [3:0] s_logisimBus33;
   wire [3:0] s_logisimBus34;
   wire [3:0] s_logisimBus35;
   wire [3:0] s_logisimBus38;
   wire [3:0] s_logisimBus39;
   wire [5:0] s_logisimBus40;
   wire [3:0] s_logisimBus41;
   wire [5:0] s_logisimBus42;
   wire [5:0] s_logisimBus6;
   wire [3:0] s_logisimBus7;
   wire       s_logisimNet11;
   wire       s_logisimNet16;
   wire       s_logisimNet22;
   wire       s_logisimNet26;
   wire       s_logisimNet27;
   wire       s_logisimNet30;
   wire       s_logisimNet31;
   wire       s_logisimNet36;
   wire       s_logisimNet37;
   wire       s_logisimNet4;
   wire       s_logisimNet43;
   wire       s_logisimNet44;
   wire       s_logisimNet45;
   wire       s_logisimNet46;
   wire       s_logisimNet47;
   wire       s_logisimNet48;
   wire       s_logisimNet49;
   wire       s_logisimNet5;
   wire       s_logisimNet50;
   wire       s_logisimNet51;
   wire       s_logisimNet52;
   wire       s_logisimNet8;
   wire       s_logisimNet9;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus23[5:0] = opcode;
   assign s_logisimBus6[5:0]  = funct;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALUop = s_logisimBus10[3:0];
   assign DIV   = s_logisimNet8;
   assign MFHI  = s_logisimNet27;
   assign shift = s_logisimNet11;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus40[5:0]  =  {2'b01, 4'hA};


   // Constant
   assign  s_logisimBus32[3:0]  =  4'hD;


   // Constant
   assign  s_logisimBus34[3:0]  =  4'h4;


   // Constant
   assign  s_logisimBus41[3:0]  =  4'h5;


   // Constant
   assign  s_logisimBus17[3:0]  =  4'h6;


   // Constant
   assign  s_logisimBus29[3:0]  =  4'h3;


   // Constant
   assign  s_logisimBus2[3:0]  =  4'h2;


   // Constant
   assign  s_logisimBus7[3:0]  =  4'h0;


   // Constant
   assign  s_logisimBus14[3:0]  =  4'h1;


   // Constant
   assign  s_logisimBus42[5:0]  =  {2'b01, 4'h0};


   // Constant
   assign  s_logisimBus0[3:0]  =  4'hA;


   // Constant
   assign  s_logisimBus21[3:0]  =  4'hB;


   // Constant
   assign  s_logisimBus3[3:0]  =  4'h5;


   // Constant
   assign  s_logisimBus1[3:0]  =  4'h9;


   // Constant
   assign  s_logisimBus19[3:0]  =  4'h4;


   // Constant
   assign  s_logisimBus35[3:0]  =  4'h6;


   // Constant
   assign  s_logisimBus25[3:0]  =  4'h3;


   // Constant
   assign  s_logisimBus38[3:0]  =  4'h1;


   // Constant
   assign  s_logisimBus39[3:0]  =  4'h0;


   // NOT Gate
   assign s_logisimNet43 = ~s_logisimNet9;

   // NOT Gate
   assign s_logisimNet51 = ~s_logisimNet50;

   // NOT Gate
   assign s_logisimNet52 = ~s_logisimNet9;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   OR_GATE_6_INPUTS #(.BubblesMask({2'b00, 4'h0}))
      GATES_1 (.input1(s_logisimBus23[0]),
               .input2(s_logisimBus23[1]),
               .input3(s_logisimBus23[2]),
               .input4(s_logisimBus23[3]),
               .input5(s_logisimBus23[4]),
               .input6(s_logisimBus23[5]),
               .result(s_logisimNet9));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet43),
               .input2(s_logisimNet16),
               .result(s_logisimNet27));

   OR_GATE_6_INPUTS #(.BubblesMask({2'b00, 4'h0}))
      GATES_3 (.input1(s_logisimBus6[0]),
               .input2(s_logisimBus6[1]),
               .input3(s_logisimBus6[2]),
               .input4(s_logisimBus6[3]),
               .input5(s_logisimBus6[4]),
               .input6(s_logisimBus6[5]),
               .result(s_logisimNet50));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet51),
               .input2(s_logisimNet52),
               .result(s_logisimNet11));

   Multiplexer_bus_32 #(.nrOfBits(4))
      PLEXERS_5 (.enable(1'b1),
                 .muxIn_0(4'd0),
                 .muxIn_1(4'd0),
                 .muxIn_10(s_logisimBus32[3:0]),
                 .muxIn_11(4'd0),
                 .muxIn_12(s_logisimBus34[3:0]),
                 .muxIn_13(s_logisimBus41[3:0]),
                 .muxIn_14(s_logisimBus17[3:0]),
                 .muxIn_15(4'd0),
                 .muxIn_16(4'd0),
                 .muxIn_17(4'd0),
                 .muxIn_18(4'd0),
                 .muxIn_19(4'd0),
                 .muxIn_2(4'd0),
                 .muxIn_20(4'd0),
                 .muxIn_21(4'd0),
                 .muxIn_22(s_logisimBus29[3:0]),
                 .muxIn_23(4'd0),
                 .muxIn_24(4'd0),
                 .muxIn_25(4'd0),
                 .muxIn_26(4'd0),
                 .muxIn_27(4'd0),
                 .muxIn_28(s_logisimBus2[3:0]),
                 .muxIn_29(4'd0),
                 .muxIn_3(4'd0),
                 .muxIn_30(4'd0),
                 .muxIn_31(4'd0),
                 .muxIn_4(s_logisimBus14[3:0]),
                 .muxIn_5(4'd0),
                 .muxIn_6(4'd0),
                 .muxIn_7(4'd0),
                 .muxIn_8(s_logisimBus7[3:0]),
                 .muxIn_9(s_logisimBus7[3:0]),
                 .muxOut(s_logisimBus28[3:0]),
                 .sel(s_logisimBus23[4:0]));

   Multiplexer_bus_32 #(.nrOfBits(4))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(4'd0),
                 .muxIn_1(4'd0),
                 .muxIn_10(4'd0),
                 .muxIn_11(s_logisimBus7[3:0]),
                 .muxIn_12(4'd0),
                 .muxIn_13(4'd0),
                 .muxIn_14(4'd0),
                 .muxIn_15(4'd0),
                 .muxIn_16(4'd0),
                 .muxIn_17(4'd0),
                 .muxIn_18(4'd0),
                 .muxIn_19(4'd0),
                 .muxIn_2(4'd0),
                 .muxIn_20(4'd0),
                 .muxIn_21(4'd0),
                 .muxIn_22(4'd0),
                 .muxIn_23(4'd0),
                 .muxIn_24(4'd0),
                 .muxIn_25(4'd0),
                 .muxIn_26(4'd0),
                 .muxIn_27(4'd0),
                 .muxIn_28(4'd0),
                 .muxIn_29(4'd0),
                 .muxIn_3(s_logisimBus7[3:0]),
                 .muxIn_30(4'd0),
                 .muxIn_31(4'd0),
                 .muxIn_4(4'd0),
                 .muxIn_5(4'd0),
                 .muxIn_6(4'd0),
                 .muxIn_7(4'd0),
                 .muxIn_8(4'd0),
                 .muxIn_9(4'd0),
                 .muxOut(s_logisimBus13[3:0]),
                 .sel(s_logisimBus23[4:0]));

   Multiplexer_bus_2 #(.nrOfBits(4))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus28[3:0]),
                 .muxIn_1(s_logisimBus13[3:0]),
                 .muxOut(s_logisimBus24[3:0]),
                 .sel(s_logisimBus23[5]));

   Multiplexer_bus_32 #(.nrOfBits(4))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus1[3:0]),
                 .muxIn_1(4'd0),
                 .muxIn_10(4'd0),
                 .muxIn_11(4'd0),
                 .muxIn_12(4'd0),
                 .muxIn_13(4'd0),
                 .muxIn_14(4'd0),
                 .muxIn_15(4'd0),
                 .muxIn_16(4'd0),
                 .muxIn_17(4'd0),
                 .muxIn_18(4'd0),
                 .muxIn_19(4'd0),
                 .muxIn_2(4'd0),
                 .muxIn_20(4'd0),
                 .muxIn_21(4'd0),
                 .muxIn_22(4'd0),
                 .muxIn_23(4'd0),
                 .muxIn_24(4'd0),
                 .muxIn_25(4'd0),
                 .muxIn_26(s_logisimBus25[3:0]),
                 .muxIn_27(4'd0),
                 .muxIn_28(4'd0),
                 .muxIn_29(4'd0),
                 .muxIn_3(4'd0),
                 .muxIn_30(4'd0),
                 .muxIn_31(4'd0),
                 .muxIn_4(s_logisimBus1[3:0]),
                 .muxIn_5(s_logisimBus3[3:0]),
                 .muxIn_6(s_logisimBus0[3:0]),
                 .muxIn_7(s_logisimBus21[3:0]),
                 .muxIn_8(4'd0),
                 .muxIn_9(4'd0),
                 .muxOut(s_logisimBus15[3:0]),
                 .sel(s_logisimBus6[4:0]));

   Multiplexer_bus_32 #(.nrOfBits(4))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus39[3:0]),
                 .muxIn_1(4'd0),
                 .muxIn_10(4'd0),
                 .muxIn_11(4'd0),
                 .muxIn_12(4'd0),
                 .muxIn_13(4'd0),
                 .muxIn_14(4'd0),
                 .muxIn_15(4'd0),
                 .muxIn_16(4'd0),
                 .muxIn_17(4'd0),
                 .muxIn_18(4'd0),
                 .muxIn_19(4'd0),
                 .muxIn_2(s_logisimBus38[3:0]),
                 .muxIn_20(4'd0),
                 .muxIn_21(4'd0),
                 .muxIn_22(4'd0),
                 .muxIn_23(4'd0),
                 .muxIn_24(4'd0),
                 .muxIn_25(4'd0),
                 .muxIn_26(4'd0),
                 .muxIn_27(4'd0),
                 .muxIn_28(4'd0),
                 .muxIn_29(4'd0),
                 .muxIn_3(4'd0),
                 .muxIn_30(4'd0),
                 .muxIn_31(4'd0),
                 .muxIn_4(s_logisimBus19[3:0]),
                 .muxIn_5(s_logisimBus3[3:0]),
                 .muxIn_6(s_logisimBus35[3:0]),
                 .muxIn_7(4'd0),
                 .muxIn_8(4'd0),
                 .muxIn_9(4'd0),
                 .muxOut(s_logisimBus33[3:0]),
                 .sel(s_logisimBus6[4:0]));

   Multiplexer_bus_2 #(.nrOfBits(4))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus15[3:0]),
                  .muxIn_1(s_logisimBus33[3:0]),
                  .muxOut(s_logisimBus20[3:0]),
                  .sel(s_logisimBus6[5]));

   Multiplexer_bus_2 #(.nrOfBits(4))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus20[3:0]),
                  .muxIn_1(s_logisimBus24[3:0]),
                  .muxOut(s_logisimBus10[3:0]),
                  .sel(s_logisimNet9));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_12 (.aEqualsB(s_logisimNet8),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus6[5:0]),
                .dataB(s_logisimBus40[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_13 (.aEqualsB(s_logisimNet16),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus6[5:0]),
                .dataB(s_logisimBus42[5:0]));


endmodule
