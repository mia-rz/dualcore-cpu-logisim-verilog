/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : insctruction_decode                                          **
 **                                                                          **
 *****************************************************************************/

module insctruction_decode( JAddress,
                            funct,
                            imm,
                            instruction,
                            noOp,
                            opcode,
                            rd,
                            rs,
                            rt,
                            shamt );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input [31:0] instruction;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [25:0] JAddress;
   output [5:0]  funct;
   output [15:0] imm;
   output        noOp;
   output [5:0]  opcode;
   output [4:0]  rd;
   output [4:0]  rs;
   output [4:0]  rt;
   output [4:0]  shamt;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus0;
   wire [31:0] s_logisimBus1;
   wire        s_logisimNet8;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus0[31:0] = instruction;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign JAddress = s_logisimBus0[31:6];
   assign funct    = s_logisimBus0[5:0];
   assign imm      = s_logisimBus0[15:0];
   assign noOp     = s_logisimNet8;
   assign opcode   = s_logisimBus0[31:26];
   assign rd       = s_logisimBus0[15:11];
   assign rs       = s_logisimBus0[25:21];
   assign rt       = s_logisimBus0[20:16];
   assign shamt    = s_logisimBus0[10:6];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Constant
   assign  s_logisimBus1[31:0]  =  32'h00000000;


   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   Comparator #(.nrOfBits(32),
                .twosComplement(1))
      ARITH_1 (.aEqualsB(s_logisimNet8),
               .aGreaterThanB(),
               .aLessThanB(),
               .dataA(s_logisimBus0[31:0]),
               .dataB(s_logisimBus1[31:0]));


endmodule
