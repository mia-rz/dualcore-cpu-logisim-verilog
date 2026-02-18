/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : instruction_fetch                                            **
 **                                                                          **
 *****************************************************************************/

module instruction_fetch( Jen,
                          Jin,
                          Jout,
                          PC,
                          clk,
                          instruction );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input        Jen;
   input [31:0] Jin;
   input [31:0] PC;
   input        clk;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output [31:0] Jout;
   output [31:0] instruction;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_logisimBus0;
   wire [31:0] s_logisimBus1;
   wire [31:0] s_logisimBus4;
   wire [31:0] s_logisimBus5;
   wire [8:0]  s_logisimBus7;
   wire        s_logisimNet2;
   wire        s_logisimNet3;
   wire        s_logisimNet6;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus1[31:0] = PC;
   assign s_logisimBus4[31:0] = Jin;
   assign s_logisimNet3       = clk;
   assign s_logisimNet6       = Jen;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign Jout        = s_logisimBus5[31:0];
   assign instruction = s_logisimBus0[31:0];

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Bit Extender
   assign  s_logisimBus7[0]  =  s_logisimBus1[0];
   assign  s_logisimBus7[1]  =  s_logisimBus1[1];
   assign  s_logisimBus7[2]  =  s_logisimBus1[2];
   assign  s_logisimBus7[3]  =  s_logisimBus1[3];
   assign  s_logisimBus7[4]  =  s_logisimBus1[4];
   assign  s_logisimBus7[5]  =  s_logisimBus1[5];
   assign  s_logisimBus7[6]  =  s_logisimBus1[6];
   assign  s_logisimBus7[7]  =  s_logisimBus1[7];
   assign  s_logisimBus7[8]  =  s_logisimBus1[8];


   // Constant
   assign  s_logisimNet2  =  1'b0;


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   jtag_ram512   I_MEM (.Addr(s_logisimBus7[8:0]),
                        .Din(32'd0),
                        .Dout(s_logisimBus0[31:0]),
                        .Jen(s_logisimNet6),
                        .Jin(s_logisimBus4[31:0]),
                        .Jout(s_logisimBus5[31:0]),
                        .Wen(s_logisimNet2),
                        .clk(s_logisimNet3));

endmodule
