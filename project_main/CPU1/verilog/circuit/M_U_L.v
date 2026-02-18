/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : M_U_L                                                        **
 **                                                                          **
 *****************************************************************************/

module M_U_L( a,
              b,
              clk,
              done,
              res,
              rst,
              start );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input [31:0] a;
   input [31:0] b;
   input        clk;
   input        rst;
   input        start;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output        done;
   output [63:0] res;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus0;
   wire [3:0]  s_logisimBus1;
   wire [63:0] s_logisimBus10;
   wire [3:0]  s_logisimBus12;
   wire [63:0] s_logisimBus13;
   wire [63:0] s_logisimBus14;
   wire [31:0] s_logisimBus15;
   wire [4:0]  s_logisimBus16;
   wire [3:0]  s_logisimBus17;
   wire [31:0] s_logisimBus19;
   wire [63:0] s_logisimBus2;
   wire [4:0]  s_logisimBus21;
   wire [31:0] s_logisimBus22;
   wire [31:0] s_logisimBus23;
   wire [63:0] s_logisimBus24;
   wire [4:0]  s_logisimBus25;
   wire [63:0] s_logisimBus27;
   wire [3:0]  s_logisimBus28;
   wire [31:0] s_logisimBus29;
   wire [31:0] s_logisimBus31;
   wire [3:0]  s_logisimBus32;
   wire [63:0] s_logisimBus34;
   wire [31:0] s_logisimBus35;
   wire [63:0] s_logisimBus4;
   wire [3:0]  s_logisimBus41;
   wire [4:0]  s_logisimBus42;
   wire [63:0] s_logisimBus46;
   wire [63:0] s_logisimBus47;
   wire [63:0] s_logisimBus51;
   wire [63:0] s_logisimBus6;
   wire [3:0]  s_logisimBus7;
   wire [31:0] s_logisimBus8;
   wire [63:0] s_logisimBus9;
   wire        s_logisimNet11;
   wire        s_logisimNet18;
   wire        s_logisimNet26;
   wire        s_logisimNet3;
   wire        s_logisimNet30;
   wire        s_logisimNet33;
   wire        s_logisimNet36;
   wire        s_logisimNet37;
   wire        s_logisimNet38;
   wire        s_logisimNet39;
   wire        s_logisimNet40;
   wire        s_logisimNet43;
   wire        s_logisimNet44;
   wire        s_logisimNet45;
   wire        s_logisimNet48;
   wire        s_logisimNet49;
   wire        s_logisimNet5;
   wire        s_logisimNet50;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all wiring is defined                                                 **
   *******************************************************************************/
   assign s_logisimBus16[1] = s_logisimNet37;
   assign s_logisimBus16[2] = s_logisimNet38;
   assign s_logisimBus16[3] = s_logisimNet39;
   assign s_logisimBus16[4] = s_logisimNet40;
   assign s_logisimNet37    = s_logisimBus7[0];
   assign s_logisimNet38    = s_logisimBus7[1];
   assign s_logisimNet39    = s_logisimBus7[2];
   assign s_logisimNet40    = s_logisimBus7[3];

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus23[31:0] = b;
   assign s_logisimBus35[31:0] = a;
   assign s_logisimNet11       = rst;
   assign s_logisimNet18       = clk;
   assign s_logisimNet3        = start;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign done = s_logisimNet5;
   assign res  = s_logisimBus4[63:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Bit Extender
   assign  s_logisimBus8[0]  =  s_logisimBus51[0];
   assign  s_logisimBus8[1]  =  s_logisimBus51[1];
   assign  s_logisimBus8[2]  =  s_logisimBus51[2];
   assign  s_logisimBus8[3]  =  s_logisimBus51[3];
   assign  s_logisimBus8[4]  =  s_logisimBus51[4];
   assign  s_logisimBus8[5]  =  s_logisimBus51[5];
   assign  s_logisimBus8[6]  =  s_logisimBus51[6];
   assign  s_logisimBus8[7]  =  s_logisimBus51[7];
   assign  s_logisimBus8[8]  =  s_logisimBus51[8];
   assign  s_logisimBus8[9]  =  s_logisimBus51[9];
   assign  s_logisimBus8[10]  =  s_logisimBus51[10];
   assign  s_logisimBus8[11]  =  s_logisimBus51[11];
   assign  s_logisimBus8[12]  =  s_logisimBus51[12];
   assign  s_logisimBus8[13]  =  s_logisimBus51[13];
   assign  s_logisimBus8[14]  =  s_logisimBus51[14];
   assign  s_logisimBus8[15]  =  s_logisimBus51[15];
   assign  s_logisimBus8[16]  =  s_logisimBus51[16];
   assign  s_logisimBus8[17]  =  s_logisimBus51[17];
   assign  s_logisimBus8[18]  =  s_logisimBus51[18];
   assign  s_logisimBus8[19]  =  s_logisimBus51[19];
   assign  s_logisimBus8[20]  =  s_logisimBus51[20];
   assign  s_logisimBus8[21]  =  s_logisimBus51[21];
   assign  s_logisimBus8[22]  =  s_logisimBus51[22];
   assign  s_logisimBus8[23]  =  s_logisimBus51[23];
   assign  s_logisimBus8[24]  =  s_logisimBus51[24];
   assign  s_logisimBus8[25]  =  s_logisimBus51[25];
   assign  s_logisimBus8[26]  =  s_logisimBus51[26];
   assign  s_logisimBus8[27]  =  s_logisimBus51[27];
   assign  s_logisimBus8[28]  =  s_logisimBus51[28];
   assign  s_logisimBus8[29]  =  s_logisimBus51[29];
   assign  s_logisimBus8[30]  =  s_logisimBus51[30];
   assign  s_logisimBus8[31]  =  s_logisimBus51[31];


   // Constant
   assign  s_logisimBus9[63:0]  =  64'h0000000000000000;


   // Constant
   assign  s_logisimBus17[3:0]  =  4'h0;


   // Constant
   assign  s_logisimBus14[63:0]  =  64'h0000000000000000;


   // Constant
   assign  s_logisimNet26  =  1'b1;


   // Constant
   assign  s_logisimNet43  =  1'b1;


   // Constant
   assign  s_logisimNet44  =  1'b1;


   // Constant
   assign  s_logisimNet45  =  1'b1;


   // Constant
   assign  s_logisimNet48  =  1'b0;


   // Constant
   assign  s_logisimNet49  =  1'b0;


   // Constant
   assign  s_logisimNet50  =  1'b0;


   // Constant
   assign  s_logisimBus16[0]  =  1'b0;


   // Constant
   assign  s_logisimBus25[4:0]  =  {1'b0, 4'h2};


   // Constant
   assign  s_logisimBus28[3:0]  =  4'hF;


   // Constant
   assign  s_logisimBus41[3:0]  =  4'h1;


   // Constant
   assign  s_logisimBus42[4:0]  =  {1'b0, 4'h1};


   // NOT Gate
   assign s_logisimNet33 = ~s_logisimNet3;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE #(.BubblesMask(2'b00))
      GATES_1 (.input1(s_logisimNet30),
               .input2(s_logisimNet33),
               .result(s_logisimNet5));

   Multiplexer_bus_4 #(.nrOfBits(64))
      PLEXERS_2 (.enable(1'b1),
                 .muxIn_0(s_logisimBus13[63:0]),
                 .muxIn_1(s_logisimBus27[63:0]),
                 .muxIn_2(s_logisimBus10[63:0]),
                 .muxIn_3(s_logisimBus6[63:0]),
                 .muxOut(s_logisimBus34[63:0]),
                 .sel(s_logisimBus19[1:0]));

   Multiplexer_bus_2 #(.nrOfBits(64))
      PLEXERS_3 (.enable(1'b1),
                 .muxIn_0(s_logisimBus9[63:0]),
                 .muxIn_1(s_logisimBus34[63:0]),
                 .muxOut(s_logisimBus4[63:0]),
                 .sel(s_logisimNet5));

   Multiplexer_bus_2 #(.nrOfBits(64))
      PLEXERS_4 (.enable(1'b1),
                 .muxIn_0(s_logisimBus34[63:0]),
                 .muxIn_1(s_logisimBus14[63:0]),
                 .muxOut(s_logisimBus24[63:0]),
                 .sel(s_logisimNet3));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_5 (.enable(1'b1),
                 .muxIn_0(s_logisimBus15[31:0]),
                 .muxIn_1(s_logisimBus35[31:0]),
                 .muxOut(s_logisimBus0[31:0]),
                 .sel(s_logisimNet3));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_6 (.enable(1'b1),
                 .muxIn_0(s_logisimBus8[31:0]),
                 .muxIn_1(s_logisimBus23[31:0]),
                 .muxOut(s_logisimBus22[31:0]),
                 .sel(s_logisimNet3));

   Multiplexer_bus_2 #(.nrOfBits(4))
      PLEXERS_7 (.enable(1'b1),
                 .muxIn_0(s_logisimBus12[3:0]),
                 .muxIn_1(s_logisimBus17[3:0]),
                 .muxOut(s_logisimBus1[3:0]),
                 .sel(s_logisimNet3));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_8 (.enable(1'b1),
                 .muxIn_0(s_logisimBus22[31:0]),
                 .muxIn_1(s_logisimBus19[31:0]),
                 .muxOut(s_logisimBus29[31:0]),
                 .sel(s_logisimNet5));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_9 (.enable(1'b1),
                 .muxIn_0(s_logisimBus0[31:0]),
                 .muxIn_1(s_logisimBus15[31:0]),
                 .muxOut(s_logisimBus31[31:0]),
                 .sel(s_logisimNet5));

   Multiplexer_bus_2 #(.nrOfBits(4))
      PLEXERS_10 (.enable(1'b1),
                  .muxIn_0(s_logisimBus1[3:0]),
                  .muxIn_1(s_logisimBus7[3:0]),
                  .muxOut(s_logisimBus32[3:0]),
                  .sel(s_logisimNet5));

   Multiplexer_bus_2 #(.nrOfBits(64))
      PLEXERS_11 (.enable(1'b1),
                  .muxIn_0(s_logisimBus24[63:0]),
                  .muxIn_1(s_logisimBus13[63:0]),
                  .muxOut(s_logisimBus2[63:0]),
                  .sel(s_logisimNet5));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_12 (.aEqualsB(s_logisimNet30),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus7[3:0]),
                .dataB(s_logisimBus28[3:0]));

   Adder #(.extendedBits(5),
           .nrOfBits(4))
      ARITH_13 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus7[3:0]),
                .dataB(s_logisimBus41[3:0]),
                .result(s_logisimBus12[3:0]));

   Adder #(.extendedBits(6),
           .nrOfBits(5))
      ARITH_14 (.carryIn(1'b0),
                .carryOut(),
                .dataA(s_logisimBus16[4:0]),
                .dataB(s_logisimBus42[4:0]),
                .result(s_logisimBus21[4:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      multiplier (.clock(s_logisimNet18),
                  .clockEnable(s_logisimNet43),
                  .d(s_logisimBus29[31:0]),
                  .q(s_logisimBus19[31:0]),
                  .reset(s_logisimNet11),
                  .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(64))
      sum (.clock(s_logisimNet18),
           .clockEnable(s_logisimNet44),
           .d(s_logisimBus2[63:0]),
           .q(s_logisimBus13[63:0]),
           .reset(s_logisimNet11),
           .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      counter (.clock(s_logisimNet18),
               .clockEnable(s_logisimNet45),
               .d(s_logisimBus32[3:0]),
               .q(s_logisimBus7[3:0]),
               .reset(s_logisimNet11),
               .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      multiplicand (.clock(s_logisimNet18),
                    .clockEnable(s_logisimNet26),
                    .d(s_logisimBus31[31:0]),
                    .q(s_logisimBus15[31:0]),
                    .reset(s_logisimNet11),
                    .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   S_L_L   c23 (.A(s_logisimBus15[31:0]),
                .res(s_logisimBus46[63:0]),
                .shamt(s_logisimBus16[4:0]));

   S_L_L   c24 (.A(s_logisimBus15[31:0]),
                .res(s_logisimBus47[63:0]),
                .shamt(s_logisimBus21[4:0]));

   Carry_Save_Adder   case_11 (.a(s_logisimBus13[63:0]),
                               .b(s_logisimBus46[63:0]),
                               .c(s_logisimBus47[63:0]),
                               .c_in(s_logisimNet48),
                               .res(s_logisimBus6[63:0]));

   Carry_Select_Adder   case_01 (.a(s_logisimBus46[63:0]),
                                 .b(s_logisimBus13[63:0]),
                                 .c_in(s_logisimNet49),
                                 .res(s_logisimBus27[63:0]));

   Carry_Select_Adder   case_10 (.a(s_logisimBus47[63:0]),
                                 .b(s_logisimBus13[63:0]),
                                 .c_in(s_logisimNet50),
                                 .res(s_logisimBus10[63:0]));

   S_R_L   c25 (.A(s_logisimBus19[31:0]),
                .res(s_logisimBus51[63:0]),
                .shamt(s_logisimBus25[4:0]));

endmodule
