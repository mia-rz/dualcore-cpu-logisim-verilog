/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : Control                                                      **
 **                                                                          **
 *****************************************************************************/

module Control( ALUOp,
                ALUdone,
                AluSrc,
                MemToReg,
                MemWrite,
                RegDst,
                RegWrite,
                beq,
                bne,
                clk,
                cpuid,
                dedicated_reg,
                done,
                jmp,
                opcode,
                reset,
                s0,
                s1,
                s2,
                s3,
                s4,
                sync,
                write_src );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input       ALUdone;
   input       clk;
   input [5:0] opcode;
   input       reset;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [5:0] ALUOp;
   output       AluSrc;
   output       MemToReg;
   output       MemWrite;
   output       RegDst;
   output       RegWrite;
   output       beq;
   output       bne;
   output       cpuid;
   output       dedicated_reg;
   output       done;
   output       jmp;
   output       s0;
   output       s1;
   output       s2;
   output       s3;
   output       s4;
   output       sync;
   output       write_src;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [5:0] s_logisimBus15;
   wire [5:0] s_logisimBus22;
   wire [5:0] s_logisimBus23;
   wire [5:0] s_logisimBus25;
   wire [5:0] s_logisimBus35;
   wire [5:0] s_logisimBus36;
   wire [5:0] s_logisimBus39;
   wire [5:0] s_logisimBus4;
   wire [5:0] s_logisimBus62;
   wire [5:0] s_logisimBus63;
   wire       s_logisimNet0;
   wire       s_logisimNet1;
   wire       s_logisimNet10;
   wire       s_logisimNet11;
   wire       s_logisimNet12;
   wire       s_logisimNet13;
   wire       s_logisimNet14;
   wire       s_logisimNet16;
   wire       s_logisimNet17;
   wire       s_logisimNet18;
   wire       s_logisimNet19;
   wire       s_logisimNet2;
   wire       s_logisimNet20;
   wire       s_logisimNet21;
   wire       s_logisimNet24;
   wire       s_logisimNet26;
   wire       s_logisimNet27;
   wire       s_logisimNet28;
   wire       s_logisimNet29;
   wire       s_logisimNet3;
   wire       s_logisimNet30;
   wire       s_logisimNet31;
   wire       s_logisimNet32;
   wire       s_logisimNet33;
   wire       s_logisimNet34;
   wire       s_logisimNet37;
   wire       s_logisimNet38;
   wire       s_logisimNet40;
   wire       s_logisimNet41;
   wire       s_logisimNet42;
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
   wire       s_logisimNet53;
   wire       s_logisimNet54;
   wire       s_logisimNet55;
   wire       s_logisimNet56;
   wire       s_logisimNet57;
   wire       s_logisimNet58;
   wire       s_logisimNet59;
   wire       s_logisimNet6;
   wire       s_logisimNet60;
   wire       s_logisimNet61;
   wire       s_logisimNet64;
   wire       s_logisimNet65;
   wire       s_logisimNet66;
   wire       s_logisimNet67;
   wire       s_logisimNet7;
   wire       s_logisimNet8;
   wire       s_logisimNet9;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus4[5:0] = opcode;
   assign s_logisimNet48     = reset;
   assign s_logisimNet59     = ALUdone;
   assign s_logisimNet67     = clk;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALUOp         = s_logisimBus4[5:0];
   assign AluSrc        = s_logisimNet21;
   assign MemToReg      = s_logisimNet60;
   assign MemWrite      = s_logisimNet45;
   assign RegDst        = s_logisimNet40;
   assign RegWrite      = s_logisimNet26;
   assign beq           = s_logisimNet52;
   assign bne           = s_logisimNet16;
   assign cpuid         = s_logisimNet56;
   assign dedicated_reg = s_logisimNet50;
   assign done          = s_logisimNet53;
   assign jmp           = s_logisimNet46;
   assign s0            = s_logisimNet65;
   assign s1            = s_logisimNet54;
   assign s2            = s_logisimNet58;
   assign s3            = s_logisimNet61;
   assign s4            = s_logisimNet64;
   assign sync          = s_logisimNet8;
   assign write_src     = s_logisimNet50;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus22[5:0]  =  {2'b00, 4'h3};


   // Constant
   assign  s_logisimBus39[5:0]  =  {2'b01, 4'hC};


   // Constant
   assign  s_logisimBus23[5:0]  =  {2'b11, 4'hF};


   // Constant
   assign  s_logisimBus15[5:0]  =  {2'b00, 4'h5};


   // Constant
   assign  s_logisimBus25[5:0]  =  {2'b00, 4'h2};


   // Constant
   assign  s_logisimBus36[5:0]  =  {2'b10, 4'h3};


   // Constant
   assign  s_logisimBus62[5:0]  =  {2'b10, 4'hB};


   // Constant
   assign  s_logisimBus63[5:0]  =  {2'b00, 4'h4};


   // Constant
   assign  s_logisimBus35[5:0]  =  {2'b11, 4'hE};


   // Constant
   assign  s_logisimNet6  =  1'b0;


   // NOT Gate
   assign s_logisimNet13 = ~s_logisimNet44;

   // NOT Gate
   assign s_logisimNet37 = ~s_logisimNet60;

   // NOT Gate
   assign s_logisimNet10 = ~s_logisimNet45;

   // NOT Gate
   assign s_logisimNet5 = ~s_logisimNet60;

   // NOT Gate
   assign s_logisimNet18 = ~s_logisimNet59;

   // NOT Gate
   assign s_logisimNet19 = ~s_logisimNet60;

   // NOT Gate
   assign s_logisimNet27 = ~s_logisimNet44;

   // NOT Gate
   assign s_logisimNet49 = ~s_logisimNet33;

   // NOT Gate
   assign s_logisimNet17 = ~s_logisimNet24;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_1 (.input1(s_logisimNet58),
               .input2(s_logisimNet59),
               .input3(s_logisimNet47),
               .result(s_logisimNet31));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet58),
               .input2(s_logisimNet46),
               .result(s_logisimNet7));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet61),
               .input2(s_logisimNet5),
               .result(s_logisimNet0));

   AND_GATE_4_INPUTS #(.BubblesMask(4'h0))
      GATES_4 (.input1(s_logisimNet61),
               .input2(s_logisimNet37),
               .input3(s_logisimNet13),
               .input4(s_logisimNet10),
               .result(s_logisimNet9));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet64),
               .input2(s_logisimNet60),
               .result(s_logisimNet2));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_6 (.input1(s_logisimNet58),
               .input2(s_logisimNet50),
               .result(s_logisimNet14));

   OR_GATE_4_INPUTS #(.BubblesMask(4'h0))
      GATES_7 (.input1(s_logisimNet7),
               .input2(s_logisimNet31),
               .input3(s_logisimNet0),
               .input4(s_logisimNet64),
               .result(s_logisimNet53));

   OR_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_8 (.input1(s_logisimNet14),
               .input2(s_logisimNet9),
               .input3(s_logisimNet2),
               .result(s_logisimNet26));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_9 (.input1(s_logisimNet52),
               .input2(s_logisimNet16),
               .result(s_logisimNet47));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_10 (.input1(s_logisimNet47),
                .input2(s_logisimNet46),
                .result(s_logisimNet44));

   NOR_GATE_5_INPUTS #(.BubblesMask({1'b0, 4'h0}))
      GATES_11 (.input1(s_logisimNet54),
                .input2(s_logisimNet58),
                .input3(s_logisimNet65),
                .input4(s_logisimNet61),
                .input5(s_logisimNet64),
                .result(s_logisimNet42));

   NOR_GATE_6_INPUTS #(.BubblesMask({2'b00, 4'h0}))
      GATES_12 (.input1(s_logisimBus4[0]),
                .input2(s_logisimBus4[1]),
                .input3(s_logisimBus4[2]),
                .input4(s_logisimBus4[3]),
                .input5(s_logisimBus4[4]),
                .input6(s_logisimBus4[5]),
                .result(s_logisimNet55));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_13 (.input1(s_logisimNet55),
                .input2(s_logisimNet24),
                .result(s_logisimNet40));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_14 (.input1(s_logisimNet52),
                .input2(s_logisimNet16),
                .result(s_logisimNet33));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_15 (.input1(s_logisimNet58),
                .input2(s_logisimNet18),
                .result(s_logisimNet11));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_16 (.input1(s_logisimNet61),
                .input2(s_logisimNet19),
                .result(s_logisimNet34));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_17 (.input1(s_logisimNet58),
                .input2(s_logisimNet59),
                .input3(s_logisimNet44),
                .result(s_logisimNet28));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_18 (.input1(s_logisimNet58),
                .input2(s_logisimNet59),
                .input3(s_logisimNet27),
                .result(s_logisimNet29));

   NOR_GATE #(.BubblesMask(2'b00))
      GATES_19 (.input1(s_logisimNet55),
                .input2(s_logisimNet16),
                .result(s_logisimNet32));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_20 (.input1(s_logisimNet54),
                .input2(s_logisimNet11),
                .result(s_logisimNet41));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_21 (.input1(s_logisimNet61),
                .input2(s_logisimNet60),
                .result(s_logisimNet1));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_22 (.input1(s_logisimNet20),
                .input2(s_logisimNet50),
                .result(s_logisimNet46));

   OR_GATE_4_INPUTS #(.BubblesMask(4'h0))
      GATES_23 (.input1(s_logisimNet6),
                .input2(s_logisimNet28),
                .input3(s_logisimNet34),
                .input4(s_logisimNet64),
                .result(s_logisimNet51));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_24 (.input1(s_logisimNet65),
                .input2(s_logisimNet42),
                .result(s_logisimNet66));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_25 (.input1(s_logisimNet49),
                .input2(s_logisimNet17),
                .input3(s_logisimNet32),
                .result(s_logisimNet21));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_26 (.aEqualsB(s_logisimNet16),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus15[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_27 (.aEqualsB(s_logisimNet20),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus25[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_28 (.aEqualsB(s_logisimNet60),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus36[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_29 (.aEqualsB(s_logisimNet45),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus62[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_30 (.aEqualsB(s_logisimNet50),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus22[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_31 (.aEqualsB(s_logisimNet24),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus39[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_32 (.aEqualsB(s_logisimNet8),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus23[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_33 (.aEqualsB(s_logisimNet52),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus63[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_34 (.aEqualsB(s_logisimNet56),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus4[5:0]),
                .dataB(s_logisimBus35[5:0]));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_35 (.clock(s_logisimNet67),
                 .d(s_logisimNet29),
                 .preset(s_logisimNet48),
                 .q(s_logisimNet61),
                 .qBar(),
                 .reset(s_logisimNet48),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_36 (.clock(s_logisimNet67),
                 .d(s_logisimNet1),
                 .preset(s_logisimNet48),
                 .q(s_logisimNet64),
                 .qBar(),
                 .reset(s_logisimNet48),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_37 (.clock(s_logisimNet67),
                 .d(s_logisimNet51),
                 .preset(1'b0),
                 .q(s_logisimNet65),
                 .qBar(),
                 .reset(s_logisimNet48),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_38 (.clock(s_logisimNet67),
                 .d(s_logisimNet66),
                 .preset(s_logisimNet48),
                 .q(s_logisimNet54),
                 .qBar(),
                 .reset(s_logisimNet48),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_39 (.clock(s_logisimNet67),
                 .d(s_logisimNet41),
                 .preset(s_logisimNet48),
                 .q(s_logisimNet58),
                 .qBar(),
                 .reset(s_logisimNet48),
                 .tick(1'b1));


endmodule
