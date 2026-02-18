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
   wire [5:0] s_logisimBus16;
   wire [5:0] s_logisimBus24;
   wire [5:0] s_logisimBus25;
   wire [5:0] s_logisimBus27;
   wire [5:0] s_logisimBus28;
   wire [5:0] s_logisimBus3;
   wire [5:0] s_logisimBus39;
   wire [5:0] s_logisimBus40;
   wire [5:0] s_logisimBus43;
   wire [5:0] s_logisimBus69;
   wire [5:0] s_logisimBus70;
   wire       s_logisimNet0;
   wire       s_logisimNet1;
   wire       s_logisimNet10;
   wire       s_logisimNet11;
   wire       s_logisimNet12;
   wire       s_logisimNet13;
   wire       s_logisimNet14;
   wire       s_logisimNet15;
   wire       s_logisimNet17;
   wire       s_logisimNet18;
   wire       s_logisimNet19;
   wire       s_logisimNet2;
   wire       s_logisimNet20;
   wire       s_logisimNet21;
   wire       s_logisimNet22;
   wire       s_logisimNet23;
   wire       s_logisimNet26;
   wire       s_logisimNet29;
   wire       s_logisimNet30;
   wire       s_logisimNet31;
   wire       s_logisimNet32;
   wire       s_logisimNet33;
   wire       s_logisimNet34;
   wire       s_logisimNet35;
   wire       s_logisimNet36;
   wire       s_logisimNet37;
   wire       s_logisimNet38;
   wire       s_logisimNet4;
   wire       s_logisimNet41;
   wire       s_logisimNet42;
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
   wire       s_logisimNet62;
   wire       s_logisimNet63;
   wire       s_logisimNet64;
   wire       s_logisimNet65;
   wire       s_logisimNet66;
   wire       s_logisimNet67;
   wire       s_logisimNet68;
   wire       s_logisimNet7;
   wire       s_logisimNet71;
   wire       s_logisimNet72;
   wire       s_logisimNet73;
   wire       s_logisimNet74;
   wire       s_logisimNet8;
   wire       s_logisimNet9;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus3[5:0] = opcode;
   assign s_logisimNet51     = reset;
   assign s_logisimNet65     = ALUdone;
   assign s_logisimNet74     = clk;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign ALUOp         = s_logisimBus3[5:0];
   assign AluSrc        = s_logisimNet23;
   assign MemToReg      = s_logisimNet0;
   assign MemWrite      = s_logisimNet68;
   assign RegDst        = s_logisimNet44;
   assign RegWrite      = s_logisimNet29;
   assign beq           = s_logisimNet56;
   assign bne           = s_logisimNet17;
   assign cpuid         = s_logisimNet61;
   assign dedicated_reg = s_logisimNet53;
   assign done          = s_logisimNet57;
   assign jmp           = s_logisimNet49;
   assign s0            = s_logisimNet72;
   assign s1            = s_logisimNet58;
   assign s2            = s_logisimNet64;
   assign s3            = s_logisimNet67;
   assign s4            = s_logisimNet71;
   assign sync          = s_logisimNet9;
   assign write_src     = s_logisimNet53;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus24[5:0]  =  {2'b00, 4'h3};


   // Constant
   assign  s_logisimBus43[5:0]  =  {2'b01, 4'hC};


   // Constant
   assign  s_logisimBus25[5:0]  =  {2'b11, 4'hF};


   // Constant
   assign  s_logisimBus16[5:0]  =  {2'b00, 4'h5};


   // Constant
   assign  s_logisimBus28[5:0]  =  {2'b00, 4'h2};


   // Constant
   assign  s_logisimBus40[5:0]  =  {2'b10, 4'h3};


   // Constant
   assign  s_logisimBus69[5:0]  =  {2'b10, 4'hB};


   // Constant
   assign  s_logisimBus70[5:0]  =  {2'b00, 4'h4};


   // Constant
   assign  s_logisimBus27[5:0]  =  {2'b11, 4'hD};


   // Constant
   assign  s_logisimBus39[5:0]  =  {2'b11, 4'hE};


   // Constant
   assign  s_logisimNet7  =  1'b0;


   // NOT Gate
   assign s_logisimNet14 = ~s_logisimNet47;

   // NOT Gate
   assign s_logisimNet41 = ~s_logisimNet66;

   // NOT Gate
   assign s_logisimNet11 = ~s_logisimNet48;

   // NOT Gate
   assign s_logisimNet6 = ~s_logisimNet66;

   // NOT Gate
   assign s_logisimNet19 = ~s_logisimNet65;

   // NOT Gate
   assign s_logisimNet20 = ~s_logisimNet66;

   // NOT Gate
   assign s_logisimNet31 = ~s_logisimNet47;

   // NOT Gate
   assign s_logisimNet52 = ~s_logisimNet37;

   // NOT Gate
   assign s_logisimNet18 = ~s_logisimNet26;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   NOR_GATE_5_INPUTS #(.BubblesMask({1'b0, 4'h0}))
      GATES_1 (.input1(s_logisimNet58),
               .input2(s_logisimNet64),
               .input3(s_logisimNet72),
               .input4(s_logisimNet67),
               .input5(s_logisimNet71),
               .result(s_logisimNet59));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_2 (.input1(s_logisimNet64),
               .input2(s_logisimNet65),
               .input3(s_logisimNet50),
               .result(s_logisimNet35));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet64),
               .input2(s_logisimNet49),
               .result(s_logisimNet8));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet67),
               .input2(s_logisimNet6),
               .result(s_logisimNet1));

   AND_GATE_4_INPUTS #(.BubblesMask(4'h0))
      GATES_5 (.input1(s_logisimNet67),
               .input2(s_logisimNet41),
               .input3(s_logisimNet14),
               .input4(s_logisimNet11),
               .result(s_logisimNet10));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_6 (.input1(s_logisimNet71),
               .input2(s_logisimNet66),
               .result(s_logisimNet22));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_7 (.input1(s_logisimNet71),
               .input2(s_logisimNet54),
               .result(s_logisimNet4));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_8 (.input1(s_logisimNet64),
               .input2(s_logisimNet53),
               .result(s_logisimNet15));

   OR_GATE_5_INPUTS #(.BubblesMask({1'b0, 4'h0}))
      GATES_9 (.input1(s_logisimNet8),
               .input2(s_logisimNet35),
               .input3(s_logisimNet4),
               .input4(s_logisimNet1),
               .input5(s_logisimNet71),
               .result(s_logisimNet57));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_10 (.input1(s_logisimNet22),
                .input2(s_logisimNet54),
                .result(s_logisimNet5));

   OR_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_11 (.input1(s_logisimNet15),
                .input2(s_logisimNet10),
                .input3(s_logisimNet5),
                .result(s_logisimNet29));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_12 (.input1(s_logisimNet56),
                .input2(s_logisimNet17),
                .result(s_logisimNet50));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_13 (.input1(s_logisimNet50),
                .input2(s_logisimNet49),
                .result(s_logisimNet47));

   NOR_GATE_6_INPUTS #(.BubblesMask({2'b00, 4'h0}))
      GATES_14 (.input1(s_logisimBus3[0]),
                .input2(s_logisimBus3[1]),
                .input3(s_logisimBus3[2]),
                .input4(s_logisimBus3[3]),
                .input5(s_logisimBus3[4]),
                .input6(s_logisimBus3[5]),
                .result(s_logisimNet60));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_15 (.input1(s_logisimNet60),
                .input2(s_logisimNet26),
                .result(s_logisimNet44));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_16 (.input1(s_logisimNet56),
                .input2(s_logisimNet17),
                .result(s_logisimNet37));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_17 (.input1(s_logisimNet67),
                .input2(s_logisimNet66),
                .result(s_logisimNet30));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_18 (.input1(s_logisimNet64),
                .input2(s_logisimNet19),
                .result(s_logisimNet12));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_19 (.input1(s_logisimNet67),
                .input2(s_logisimNet20),
                .result(s_logisimNet38));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_20 (.input1(s_logisimNet64),
                .input2(s_logisimNet65),
                .input3(s_logisimNet47),
                .result(s_logisimNet32));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_21 (.input1(s_logisimNet64),
                .input2(s_logisimNet65),
                .input3(s_logisimNet31),
                .result(s_logisimNet33));

   NOR_GATE #(.BubblesMask(2'b00))
      GATES_22 (.input1(s_logisimNet60),
                .input2(s_logisimNet17),
                .result(s_logisimNet36));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_23 (.input1(s_logisimNet30),
                .input2(s_logisimNet54),
                .result(s_logisimNet62));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_24 (.input1(s_logisimNet58),
                .input2(s_logisimNet12),
                .result(s_logisimNet45));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_25 (.input1(s_logisimNet21),
                .input2(s_logisimNet53),
                .result(s_logisimNet49));

   OR_GATE_4_INPUTS #(.BubblesMask(4'h0))
      GATES_26 (.input1(s_logisimNet7),
                .input2(s_logisimNet32),
                .input3(s_logisimNet38),
                .input4(s_logisimNet71),
                .result(s_logisimNet55));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_27 (.input1(s_logisimNet72),
                .input2(s_logisimNet59),
                .result(s_logisimNet73));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_28 (.input1(s_logisimNet48),
                .input2(s_logisimNet54),
                .result(s_logisimNet68));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_29 (.input1(s_logisimNet66),
                .input2(s_logisimNet54),
                .result(s_logisimNet0));

   AND_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_30 (.input1(s_logisimNet52),
                .input2(s_logisimNet18),
                .input3(s_logisimNet36),
                .result(s_logisimNet23));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_31 (.aEqualsB(s_logisimNet17),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus16[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_32 (.aEqualsB(s_logisimNet21),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus28[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_33 (.aEqualsB(s_logisimNet66),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus40[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_34 (.aEqualsB(s_logisimNet48),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus69[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_35 (.aEqualsB(s_logisimNet53),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus24[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_36 (.aEqualsB(s_logisimNet26),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus43[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_37 (.aEqualsB(s_logisimNet9),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus25[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_38 (.aEqualsB(s_logisimNet56),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus70[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_39 (.aEqualsB(s_logisimNet54),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus27[5:0]));

   Comparator #(.nrOfBits(6),
                .twosComplement(1))
      ARITH_40 (.aEqualsB(s_logisimNet61),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus3[5:0]),
                .dataB(s_logisimBus39[5:0]));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_41 (.clock(s_logisimNet74),
                 .d(s_logisimNet33),
                 .preset(s_logisimNet51),
                 .q(s_logisimNet67),
                 .qBar(),
                 .reset(s_logisimNet51),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_42 (.clock(s_logisimNet74),
                 .d(s_logisimNet62),
                 .preset(s_logisimNet51),
                 .q(s_logisimNet71),
                 .qBar(),
                 .reset(s_logisimNet51),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_43 (.clock(s_logisimNet74),
                 .d(s_logisimNet55),
                 .preset(1'b0),
                 .q(s_logisimNet72),
                 .qBar(),
                 .reset(s_logisimNet51),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_44 (.clock(s_logisimNet74),
                 .d(s_logisimNet73),
                 .preset(s_logisimNet51),
                 .q(s_logisimNet58),
                 .qBar(),
                 .reset(s_logisimNet51),
                 .tick(1'b1));

   D_FLIPFLOP #(.invertClockEnable(0))
      MEMORY_45 (.clock(s_logisimNet74),
                 .d(s_logisimNet45),
                 .preset(s_logisimNet51),
                 .q(s_logisimNet64),
                 .qBar(),
                 .reset(s_logisimNet51),
                 .tick(1'b1));


endmodule
