/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : ALU                                                          **
 **                                                                          **
 *****************************************************************************/

module ALU( a,
            aluop,
            b,
            clk,
            done,
            output_inc,
            output_inverted,
            res_high,
            res_low,
            rst,
            zero );

   /*******************************************************************************
   ** The inputs are defined here                                                **
   *******************************************************************************/
   input [31:0] a;
   input [3:0]  aluop;
   input [31:0] b;
   input        clk;
   input        output_inc;
   input        output_inverted;
   input        rst;

   /*******************************************************************************
   ** The outputs are defined here                                               **
   *******************************************************************************/
   output        done;
   output [31:0] res_high;
   output [31:0] res_low;
   output        zero;

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [63:0] s_logisimBus0;
   wire [3:0]  s_logisimBus102;
   wire [63:0] s_logisimBus107;
   wire [31:0] s_logisimBus111;
   wire [3:0]  s_logisimBus115;
   wire [3:0]  s_logisimBus117;
   wire [63:0] s_logisimBus12;
   wire [3:0]  s_logisimBus120;
   wire [3:0]  s_logisimBus13;
   wire [63:0] s_logisimBus14;
   wire [63:0] s_logisimBus15;
   wire [63:0] s_logisimBus17;
   wire [3:0]  s_logisimBus2;
   wire [31:0] s_logisimBus21;
   wire [3:0]  s_logisimBus22;
   wire [31:0] s_logisimBus23;
   wire [4:0]  s_logisimBus25;
   wire [63:0] s_logisimBus27;
   wire [31:0] s_logisimBus3;
   wire [63:0] s_logisimBus30;
   wire [63:0] s_logisimBus35;
   wire [63:0] s_logisimBus37;
   wire [63:0] s_logisimBus39;
   wire [63:0] s_logisimBus41;
   wire [63:0] s_logisimBus42;
   wire [4:0]  s_logisimBus43;
   wire [63:0] s_logisimBus44;
   wire [3:0]  s_logisimBus47;
   wire [3:0]  s_logisimBus51;
   wire [63:0] s_logisimBus56;
   wire [63:0] s_logisimBus67;
   wire [63:0] s_logisimBus68;
   wire [63:0] s_logisimBus7;
   wire [63:0] s_logisimBus73;
   wire [31:0] s_logisimBus76;
   wire [31:0] s_logisimBus81;
   wire [63:0] s_logisimBus86;
   wire [31:0] s_logisimBus87;
   wire [63:0] s_logisimBus88;
   wire [63:0] s_logisimBus89;
   wire [31:0] s_logisimBus9;
   wire [63:0] s_logisimBus90;
   wire [3:0]  s_logisimBus97;
   wire [3:0]  s_logisimBus98;
   wire        s_logisimNet1;
   wire        s_logisimNet100;
   wire        s_logisimNet101;
   wire        s_logisimNet103;
   wire        s_logisimNet104;
   wire        s_logisimNet105;
   wire        s_logisimNet106;
   wire        s_logisimNet108;
   wire        s_logisimNet109;
   wire        s_logisimNet11;
   wire        s_logisimNet110;
   wire        s_logisimNet112;
   wire        s_logisimNet113;
   wire        s_logisimNet114;
   wire        s_logisimNet116;
   wire        s_logisimNet118;
   wire        s_logisimNet119;
   wire        s_logisimNet121;
   wire        s_logisimNet122;
   wire        s_logisimNet123;
   wire        s_logisimNet124;
   wire        s_logisimNet16;
   wire        s_logisimNet18;
   wire        s_logisimNet20;
   wire        s_logisimNet24;
   wire        s_logisimNet26;
   wire        s_logisimNet28;
   wire        s_logisimNet29;
   wire        s_logisimNet31;
   wire        s_logisimNet32;
   wire        s_logisimNet33;
   wire        s_logisimNet34;
   wire        s_logisimNet36;
   wire        s_logisimNet38;
   wire        s_logisimNet40;
   wire        s_logisimNet45;
   wire        s_logisimNet46;
   wire        s_logisimNet48;
   wire        s_logisimNet49;
   wire        s_logisimNet5;
   wire        s_logisimNet50;
   wire        s_logisimNet52;
   wire        s_logisimNet53;
   wire        s_logisimNet54;
   wire        s_logisimNet55;
   wire        s_logisimNet57;
   wire        s_logisimNet59;
   wire        s_logisimNet6;
   wire        s_logisimNet60;
   wire        s_logisimNet61;
   wire        s_logisimNet62;
   wire        s_logisimNet63;
   wire        s_logisimNet64;
   wire        s_logisimNet65;
   wire        s_logisimNet66;
   wire        s_logisimNet69;
   wire        s_logisimNet70;
   wire        s_logisimNet71;
   wire        s_logisimNet72;
   wire        s_logisimNet74;
   wire        s_logisimNet75;
   wire        s_logisimNet77;
   wire        s_logisimNet78;
   wire        s_logisimNet79;
   wire        s_logisimNet8;
   wire        s_logisimNet80;
   wire        s_logisimNet82;
   wire        s_logisimNet83;
   wire        s_logisimNet84;
   wire        s_logisimNet85;
   wire        s_logisimNet91;
   wire        s_logisimNet93;
   wire        s_logisimNet94;
   wire        s_logisimNet95;
   wire        s_logisimNet96;
   wire        s_logisimNet99;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** Here all input connections are defined                                     **
   *******************************************************************************/
   assign s_logisimBus3[31:0] = a;
   assign s_logisimBus51[3:0] = aluop;
   assign s_logisimBus9[31:0] = b;
   assign s_logisimNet121     = clk;
   assign s_logisimNet70      = output_inverted;
   assign s_logisimNet72      = rst;
   assign s_logisimNet8       = output_inc;

   /*******************************************************************************
   ** Here all output connections are defined                                    **
   *******************************************************************************/
   assign done     = s_logisimNet82;
   assign res_high = s_logisimBus76[31:0];
   assign res_low  = s_logisimBus23[31:0];
   assign zero     = s_logisimNet40;

   /*******************************************************************************
   ** Here all in-lined components are defined                                   **
   *******************************************************************************/

   // Bit Extender
   assign  s_logisimBus107[0]  =  s_logisimBus25[0];
   assign  s_logisimBus107[1]  =  s_logisimBus25[1];
   assign  s_logisimBus107[2]  =  s_logisimBus25[2];
   assign  s_logisimBus107[3]  =  s_logisimBus25[3];
   assign  s_logisimBus107[4]  =  s_logisimBus25[4];
   assign  s_logisimBus107[5]  =  s_logisimBus25[4];
   assign  s_logisimBus107[6]  =  s_logisimBus25[4];
   assign  s_logisimBus107[7]  =  s_logisimBus25[4];
   assign  s_logisimBus107[8]  =  s_logisimBus25[4];
   assign  s_logisimBus107[9]  =  s_logisimBus25[4];
   assign  s_logisimBus107[10]  =  s_logisimBus25[4];
   assign  s_logisimBus107[11]  =  s_logisimBus25[4];
   assign  s_logisimBus107[12]  =  s_logisimBus25[4];
   assign  s_logisimBus107[13]  =  s_logisimBus25[4];
   assign  s_logisimBus107[14]  =  s_logisimBus25[4];
   assign  s_logisimBus107[15]  =  s_logisimBus25[4];
   assign  s_logisimBus107[16]  =  s_logisimBus25[4];
   assign  s_logisimBus107[17]  =  s_logisimBus25[4];
   assign  s_logisimBus107[18]  =  s_logisimBus25[4];
   assign  s_logisimBus107[19]  =  s_logisimBus25[4];
   assign  s_logisimBus107[20]  =  s_logisimBus25[4];
   assign  s_logisimBus107[21]  =  s_logisimBus25[4];
   assign  s_logisimBus107[22]  =  s_logisimBus25[4];
   assign  s_logisimBus107[23]  =  s_logisimBus25[4];
   assign  s_logisimBus107[24]  =  s_logisimBus25[4];
   assign  s_logisimBus107[25]  =  s_logisimBus25[4];
   assign  s_logisimBus107[26]  =  s_logisimBus25[4];
   assign  s_logisimBus107[27]  =  s_logisimBus25[4];
   assign  s_logisimBus107[28]  =  s_logisimBus25[4];
   assign  s_logisimBus107[29]  =  s_logisimBus25[4];
   assign  s_logisimBus107[30]  =  s_logisimBus25[4];
   assign  s_logisimBus107[31]  =  s_logisimBus25[4];
   assign  s_logisimBus107[32]  =  s_logisimBus25[4];
   assign  s_logisimBus107[33]  =  s_logisimBus25[4];
   assign  s_logisimBus107[34]  =  s_logisimBus25[4];
   assign  s_logisimBus107[35]  =  s_logisimBus25[4];
   assign  s_logisimBus107[36]  =  s_logisimBus25[4];
   assign  s_logisimBus107[37]  =  s_logisimBus25[4];
   assign  s_logisimBus107[38]  =  s_logisimBus25[4];
   assign  s_logisimBus107[39]  =  s_logisimBus25[4];
   assign  s_logisimBus107[40]  =  s_logisimBus25[4];
   assign  s_logisimBus107[41]  =  s_logisimBus25[4];
   assign  s_logisimBus107[42]  =  s_logisimBus25[4];
   assign  s_logisimBus107[43]  =  s_logisimBus25[4];
   assign  s_logisimBus107[44]  =  s_logisimBus25[4];
   assign  s_logisimBus107[45]  =  s_logisimBus25[4];
   assign  s_logisimBus107[46]  =  s_logisimBus25[4];
   assign  s_logisimBus107[47]  =  s_logisimBus25[4];
   assign  s_logisimBus107[48]  =  s_logisimBus25[4];
   assign  s_logisimBus107[49]  =  s_logisimBus25[4];
   assign  s_logisimBus107[50]  =  s_logisimBus25[4];
   assign  s_logisimBus107[51]  =  s_logisimBus25[4];
   assign  s_logisimBus107[52]  =  s_logisimBus25[4];
   assign  s_logisimBus107[53]  =  s_logisimBus25[4];
   assign  s_logisimBus107[54]  =  s_logisimBus25[4];
   assign  s_logisimBus107[55]  =  s_logisimBus25[4];
   assign  s_logisimBus107[56]  =  s_logisimBus25[4];
   assign  s_logisimBus107[57]  =  s_logisimBus25[4];
   assign  s_logisimBus107[58]  =  s_logisimBus25[4];
   assign  s_logisimBus107[59]  =  s_logisimBus25[4];
   assign  s_logisimBus107[60]  =  s_logisimBus25[4];
   assign  s_logisimBus107[61]  =  s_logisimBus25[4];
   assign  s_logisimBus107[62]  =  s_logisimBus25[4];
   assign  s_logisimBus107[63]  =  s_logisimBus25[4];


   // Bit Extender
   assign  s_logisimBus44[0]  =  s_logisimBus43[0];
   assign  s_logisimBus44[1]  =  s_logisimBus43[1];
   assign  s_logisimBus44[2]  =  s_logisimBus43[2];
   assign  s_logisimBus44[3]  =  s_logisimBus43[3];
   assign  s_logisimBus44[4]  =  s_logisimBus43[4];
   assign  s_logisimBus44[5]  =  s_logisimBus43[4];
   assign  s_logisimBus44[6]  =  s_logisimBus43[4];
   assign  s_logisimBus44[7]  =  s_logisimBus43[4];
   assign  s_logisimBus44[8]  =  s_logisimBus43[4];
   assign  s_logisimBus44[9]  =  s_logisimBus43[4];
   assign  s_logisimBus44[10]  =  s_logisimBus43[4];
   assign  s_logisimBus44[11]  =  s_logisimBus43[4];
   assign  s_logisimBus44[12]  =  s_logisimBus43[4];
   assign  s_logisimBus44[13]  =  s_logisimBus43[4];
   assign  s_logisimBus44[14]  =  s_logisimBus43[4];
   assign  s_logisimBus44[15]  =  s_logisimBus43[4];
   assign  s_logisimBus44[16]  =  s_logisimBus43[4];
   assign  s_logisimBus44[17]  =  s_logisimBus43[4];
   assign  s_logisimBus44[18]  =  s_logisimBus43[4];
   assign  s_logisimBus44[19]  =  s_logisimBus43[4];
   assign  s_logisimBus44[20]  =  s_logisimBus43[4];
   assign  s_logisimBus44[21]  =  s_logisimBus43[4];
   assign  s_logisimBus44[22]  =  s_logisimBus43[4];
   assign  s_logisimBus44[23]  =  s_logisimBus43[4];
   assign  s_logisimBus44[24]  =  s_logisimBus43[4];
   assign  s_logisimBus44[25]  =  s_logisimBus43[4];
   assign  s_logisimBus44[26]  =  s_logisimBus43[4];
   assign  s_logisimBus44[27]  =  s_logisimBus43[4];
   assign  s_logisimBus44[28]  =  s_logisimBus43[4];
   assign  s_logisimBus44[29]  =  s_logisimBus43[4];
   assign  s_logisimBus44[30]  =  s_logisimBus43[4];
   assign  s_logisimBus44[31]  =  s_logisimBus43[4];
   assign  s_logisimBus44[32]  =  s_logisimBus43[4];
   assign  s_logisimBus44[33]  =  s_logisimBus43[4];
   assign  s_logisimBus44[34]  =  s_logisimBus43[4];
   assign  s_logisimBus44[35]  =  s_logisimBus43[4];
   assign  s_logisimBus44[36]  =  s_logisimBus43[4];
   assign  s_logisimBus44[37]  =  s_logisimBus43[4];
   assign  s_logisimBus44[38]  =  s_logisimBus43[4];
   assign  s_logisimBus44[39]  =  s_logisimBus43[4];
   assign  s_logisimBus44[40]  =  s_logisimBus43[4];
   assign  s_logisimBus44[41]  =  s_logisimBus43[4];
   assign  s_logisimBus44[42]  =  s_logisimBus43[4];
   assign  s_logisimBus44[43]  =  s_logisimBus43[4];
   assign  s_logisimBus44[44]  =  s_logisimBus43[4];
   assign  s_logisimBus44[45]  =  s_logisimBus43[4];
   assign  s_logisimBus44[46]  =  s_logisimBus43[4];
   assign  s_logisimBus44[47]  =  s_logisimBus43[4];
   assign  s_logisimBus44[48]  =  s_logisimBus43[4];
   assign  s_logisimBus44[49]  =  s_logisimBus43[4];
   assign  s_logisimBus44[50]  =  s_logisimBus43[4];
   assign  s_logisimBus44[51]  =  s_logisimBus43[4];
   assign  s_logisimBus44[52]  =  s_logisimBus43[4];
   assign  s_logisimBus44[53]  =  s_logisimBus43[4];
   assign  s_logisimBus44[54]  =  s_logisimBus43[4];
   assign  s_logisimBus44[55]  =  s_logisimBus43[4];
   assign  s_logisimBus44[56]  =  s_logisimBus43[4];
   assign  s_logisimBus44[57]  =  s_logisimBus43[4];
   assign  s_logisimBus44[58]  =  s_logisimBus43[4];
   assign  s_logisimBus44[59]  =  s_logisimBus43[4];
   assign  s_logisimBus44[60]  =  s_logisimBus43[4];
   assign  s_logisimBus44[61]  =  s_logisimBus43[4];
   assign  s_logisimBus44[62]  =  s_logisimBus43[4];
   assign  s_logisimBus44[63]  =  s_logisimBus43[4];


   // Bit Extender
   assign  s_logisimBus7[0]  =  s_logisimNet50;
   assign  s_logisimBus7[1]  =  1'b0;
   assign  s_logisimBus7[2]  =  1'b0;
   assign  s_logisimBus7[3]  =  1'b0;
   assign  s_logisimBus7[4]  =  1'b0;
   assign  s_logisimBus7[5]  =  1'b0;
   assign  s_logisimBus7[6]  =  1'b0;
   assign  s_logisimBus7[7]  =  1'b0;
   assign  s_logisimBus7[8]  =  1'b0;
   assign  s_logisimBus7[9]  =  1'b0;
   assign  s_logisimBus7[10]  =  1'b0;
   assign  s_logisimBus7[11]  =  1'b0;
   assign  s_logisimBus7[12]  =  1'b0;
   assign  s_logisimBus7[13]  =  1'b0;
   assign  s_logisimBus7[14]  =  1'b0;
   assign  s_logisimBus7[15]  =  1'b0;
   assign  s_logisimBus7[16]  =  1'b0;
   assign  s_logisimBus7[17]  =  1'b0;
   assign  s_logisimBus7[18]  =  1'b0;
   assign  s_logisimBus7[19]  =  1'b0;
   assign  s_logisimBus7[20]  =  1'b0;
   assign  s_logisimBus7[21]  =  1'b0;
   assign  s_logisimBus7[22]  =  1'b0;
   assign  s_logisimBus7[23]  =  1'b0;
   assign  s_logisimBus7[24]  =  1'b0;
   assign  s_logisimBus7[25]  =  1'b0;
   assign  s_logisimBus7[26]  =  1'b0;
   assign  s_logisimBus7[27]  =  1'b0;
   assign  s_logisimBus7[28]  =  1'b0;
   assign  s_logisimBus7[29]  =  1'b0;
   assign  s_logisimBus7[30]  =  1'b0;
   assign  s_logisimBus7[31]  =  1'b0;
   assign  s_logisimBus7[32]  =  1'b0;
   assign  s_logisimBus7[33]  =  1'b0;
   assign  s_logisimBus7[34]  =  1'b0;
   assign  s_logisimBus7[35]  =  1'b0;
   assign  s_logisimBus7[36]  =  1'b0;
   assign  s_logisimBus7[37]  =  1'b0;
   assign  s_logisimBus7[38]  =  1'b0;
   assign  s_logisimBus7[39]  =  1'b0;
   assign  s_logisimBus7[40]  =  1'b0;
   assign  s_logisimBus7[41]  =  1'b0;
   assign  s_logisimBus7[42]  =  1'b0;
   assign  s_logisimBus7[43]  =  1'b0;
   assign  s_logisimBus7[44]  =  1'b0;
   assign  s_logisimBus7[45]  =  1'b0;
   assign  s_logisimBus7[46]  =  1'b0;
   assign  s_logisimBus7[47]  =  1'b0;
   assign  s_logisimBus7[48]  =  1'b0;
   assign  s_logisimBus7[49]  =  1'b0;
   assign  s_logisimBus7[50]  =  1'b0;
   assign  s_logisimBus7[51]  =  1'b0;
   assign  s_logisimBus7[52]  =  1'b0;
   assign  s_logisimBus7[53]  =  1'b0;
   assign  s_logisimBus7[54]  =  1'b0;
   assign  s_logisimBus7[55]  =  1'b0;
   assign  s_logisimBus7[56]  =  1'b0;
   assign  s_logisimBus7[57]  =  1'b0;
   assign  s_logisimBus7[58]  =  1'b0;
   assign  s_logisimBus7[59]  =  1'b0;
   assign  s_logisimBus7[60]  =  1'b0;
   assign  s_logisimBus7[61]  =  1'b0;
   assign  s_logisimBus7[62]  =  1'b0;
   assign  s_logisimBus7[63]  =  1'b0;


   // Constant
   assign  s_logisimBus73[63:0]  =  64'h0000000000000000;


   // Constant
   assign  s_logisimBus111[31:0]  =  32'h00000000;


   // Constant
   assign  s_logisimBus21[31:0]  =  32'h00000000;


   // Constant
   assign  s_logisimBus2[3:0]  =  4'h2;


   // Constant
   assign  s_logisimBus97[3:0]  =  4'h3;


   // Constant
   assign  s_logisimBus47[3:0]  =  4'h7;


   // Constant
   assign  s_logisimBus98[3:0]  =  4'h8;


   // Constant
   assign  s_logisimBus22[3:0]  =  4'h2;


   // Constant
   assign  s_logisimBus117[3:0]  =  4'h2;


   // Constant
   assign  s_logisimNet110  =  1'b1;


   // Bit Extender
   assign  s_logisimBus68[0]  =  s_logisimBus9[0];
   assign  s_logisimBus68[1]  =  s_logisimBus9[1];
   assign  s_logisimBus68[2]  =  s_logisimBus9[2];
   assign  s_logisimBus68[3]  =  s_logisimBus9[3];
   assign  s_logisimBus68[4]  =  s_logisimBus9[4];
   assign  s_logisimBus68[5]  =  s_logisimBus9[5];
   assign  s_logisimBus68[6]  =  s_logisimBus9[6];
   assign  s_logisimBus68[7]  =  s_logisimBus9[7];
   assign  s_logisimBus68[8]  =  s_logisimBus9[8];
   assign  s_logisimBus68[9]  =  s_logisimBus9[9];
   assign  s_logisimBus68[10]  =  s_logisimBus9[10];
   assign  s_logisimBus68[11]  =  s_logisimBus9[11];
   assign  s_logisimBus68[12]  =  s_logisimBus9[12];
   assign  s_logisimBus68[13]  =  s_logisimBus9[13];
   assign  s_logisimBus68[14]  =  s_logisimBus9[14];
   assign  s_logisimBus68[15]  =  s_logisimBus9[15];
   assign  s_logisimBus68[16]  =  s_logisimBus9[16];
   assign  s_logisimBus68[17]  =  s_logisimBus9[17];
   assign  s_logisimBus68[18]  =  s_logisimBus9[18];
   assign  s_logisimBus68[19]  =  s_logisimBus9[19];
   assign  s_logisimBus68[20]  =  s_logisimBus9[20];
   assign  s_logisimBus68[21]  =  s_logisimBus9[21];
   assign  s_logisimBus68[22]  =  s_logisimBus9[22];
   assign  s_logisimBus68[23]  =  s_logisimBus9[23];
   assign  s_logisimBus68[24]  =  s_logisimBus9[24];
   assign  s_logisimBus68[25]  =  s_logisimBus9[25];
   assign  s_logisimBus68[26]  =  s_logisimBus9[26];
   assign  s_logisimBus68[27]  =  s_logisimBus9[27];
   assign  s_logisimBus68[28]  =  s_logisimBus9[28];
   assign  s_logisimBus68[29]  =  s_logisimBus9[29];
   assign  s_logisimBus68[30]  =  s_logisimBus9[30];
   assign  s_logisimBus68[31]  =  s_logisimBus9[31];
   assign  s_logisimBus68[32]  =  1'b0;
   assign  s_logisimBus68[33]  =  1'b0;
   assign  s_logisimBus68[34]  =  1'b0;
   assign  s_logisimBus68[35]  =  1'b0;
   assign  s_logisimBus68[36]  =  1'b0;
   assign  s_logisimBus68[37]  =  1'b0;
   assign  s_logisimBus68[38]  =  1'b0;
   assign  s_logisimBus68[39]  =  1'b0;
   assign  s_logisimBus68[40]  =  1'b0;
   assign  s_logisimBus68[41]  =  1'b0;
   assign  s_logisimBus68[42]  =  1'b0;
   assign  s_logisimBus68[43]  =  1'b0;
   assign  s_logisimBus68[44]  =  1'b0;
   assign  s_logisimBus68[45]  =  1'b0;
   assign  s_logisimBus68[46]  =  1'b0;
   assign  s_logisimBus68[47]  =  1'b0;
   assign  s_logisimBus68[48]  =  1'b0;
   assign  s_logisimBus68[49]  =  1'b0;
   assign  s_logisimBus68[50]  =  1'b0;
   assign  s_logisimBus68[51]  =  1'b0;
   assign  s_logisimBus68[52]  =  1'b0;
   assign  s_logisimBus68[53]  =  1'b0;
   assign  s_logisimBus68[54]  =  1'b0;
   assign  s_logisimBus68[55]  =  1'b0;
   assign  s_logisimBus68[56]  =  1'b0;
   assign  s_logisimBus68[57]  =  1'b0;
   assign  s_logisimBus68[58]  =  1'b0;
   assign  s_logisimBus68[59]  =  1'b0;
   assign  s_logisimBus68[60]  =  1'b0;
   assign  s_logisimBus68[61]  =  1'b0;
   assign  s_logisimBus68[62]  =  1'b0;
   assign  s_logisimBus68[63]  =  1'b0;


   // Bit Extender
   assign  s_logisimBus56[0]  =  s_logisimBus9[0];
   assign  s_logisimBus56[1]  =  s_logisimBus9[1];
   assign  s_logisimBus56[2]  =  s_logisimBus9[2];
   assign  s_logisimBus56[3]  =  s_logisimBus9[3];
   assign  s_logisimBus56[4]  =  s_logisimBus9[4];
   assign  s_logisimBus56[5]  =  s_logisimBus9[5];
   assign  s_logisimBus56[6]  =  s_logisimBus9[6];
   assign  s_logisimBus56[7]  =  s_logisimBus9[7];
   assign  s_logisimBus56[8]  =  s_logisimBus9[8];
   assign  s_logisimBus56[9]  =  s_logisimBus9[9];
   assign  s_logisimBus56[10]  =  s_logisimBus9[10];
   assign  s_logisimBus56[11]  =  s_logisimBus9[11];
   assign  s_logisimBus56[12]  =  s_logisimBus9[12];
   assign  s_logisimBus56[13]  =  s_logisimBus9[13];
   assign  s_logisimBus56[14]  =  s_logisimBus9[14];
   assign  s_logisimBus56[15]  =  s_logisimBus9[15];
   assign  s_logisimBus56[16]  =  s_logisimBus9[16];
   assign  s_logisimBus56[17]  =  s_logisimBus9[17];
   assign  s_logisimBus56[18]  =  s_logisimBus9[18];
   assign  s_logisimBus56[19]  =  s_logisimBus9[19];
   assign  s_logisimBus56[20]  =  s_logisimBus9[20];
   assign  s_logisimBus56[21]  =  s_logisimBus9[21];
   assign  s_logisimBus56[22]  =  s_logisimBus9[22];
   assign  s_logisimBus56[23]  =  s_logisimBus9[23];
   assign  s_logisimBus56[24]  =  s_logisimBus9[24];
   assign  s_logisimBus56[25]  =  s_logisimBus9[25];
   assign  s_logisimBus56[26]  =  s_logisimBus9[26];
   assign  s_logisimBus56[27]  =  s_logisimBus9[27];
   assign  s_logisimBus56[28]  =  s_logisimBus9[28];
   assign  s_logisimBus56[29]  =  s_logisimBus9[29];
   assign  s_logisimBus56[30]  =  s_logisimBus9[30];
   assign  s_logisimBus56[31]  =  s_logisimBus9[31];
   assign  s_logisimBus56[32]  =  1'b0;
   assign  s_logisimBus56[33]  =  1'b0;
   assign  s_logisimBus56[34]  =  1'b0;
   assign  s_logisimBus56[35]  =  1'b0;
   assign  s_logisimBus56[36]  =  1'b0;
   assign  s_logisimBus56[37]  =  1'b0;
   assign  s_logisimBus56[38]  =  1'b0;
   assign  s_logisimBus56[39]  =  1'b0;
   assign  s_logisimBus56[40]  =  1'b0;
   assign  s_logisimBus56[41]  =  1'b0;
   assign  s_logisimBus56[42]  =  1'b0;
   assign  s_logisimBus56[43]  =  1'b0;
   assign  s_logisimBus56[44]  =  1'b0;
   assign  s_logisimBus56[45]  =  1'b0;
   assign  s_logisimBus56[46]  =  1'b0;
   assign  s_logisimBus56[47]  =  1'b0;
   assign  s_logisimBus56[48]  =  1'b0;
   assign  s_logisimBus56[49]  =  1'b0;
   assign  s_logisimBus56[50]  =  1'b0;
   assign  s_logisimBus56[51]  =  1'b0;
   assign  s_logisimBus56[52]  =  1'b0;
   assign  s_logisimBus56[53]  =  1'b0;
   assign  s_logisimBus56[54]  =  1'b0;
   assign  s_logisimBus56[55]  =  1'b0;
   assign  s_logisimBus56[56]  =  1'b0;
   assign  s_logisimBus56[57]  =  1'b0;
   assign  s_logisimBus56[58]  =  1'b0;
   assign  s_logisimBus56[59]  =  1'b0;
   assign  s_logisimBus56[60]  =  1'b0;
   assign  s_logisimBus56[61]  =  1'b0;
   assign  s_logisimBus56[62]  =  1'b0;
   assign  s_logisimBus56[63]  =  1'b0;


   // Bit Extender
   assign  s_logisimBus14[0]  =  s_logisimBus3[0];
   assign  s_logisimBus14[1]  =  s_logisimBus3[1];
   assign  s_logisimBus14[2]  =  s_logisimBus3[2];
   assign  s_logisimBus14[3]  =  s_logisimBus3[3];
   assign  s_logisimBus14[4]  =  s_logisimBus3[4];
   assign  s_logisimBus14[5]  =  s_logisimBus3[5];
   assign  s_logisimBus14[6]  =  s_logisimBus3[6];
   assign  s_logisimBus14[7]  =  s_logisimBus3[7];
   assign  s_logisimBus14[8]  =  s_logisimBus3[8];
   assign  s_logisimBus14[9]  =  s_logisimBus3[9];
   assign  s_logisimBus14[10]  =  s_logisimBus3[10];
   assign  s_logisimBus14[11]  =  s_logisimBus3[11];
   assign  s_logisimBus14[12]  =  s_logisimBus3[12];
   assign  s_logisimBus14[13]  =  s_logisimBus3[13];
   assign  s_logisimBus14[14]  =  s_logisimBus3[14];
   assign  s_logisimBus14[15]  =  s_logisimBus3[15];
   assign  s_logisimBus14[16]  =  s_logisimBus3[16];
   assign  s_logisimBus14[17]  =  s_logisimBus3[17];
   assign  s_logisimBus14[18]  =  s_logisimBus3[18];
   assign  s_logisimBus14[19]  =  s_logisimBus3[19];
   assign  s_logisimBus14[20]  =  s_logisimBus3[20];
   assign  s_logisimBus14[21]  =  s_logisimBus3[21];
   assign  s_logisimBus14[22]  =  s_logisimBus3[22];
   assign  s_logisimBus14[23]  =  s_logisimBus3[23];
   assign  s_logisimBus14[24]  =  s_logisimBus3[24];
   assign  s_logisimBus14[25]  =  s_logisimBus3[25];
   assign  s_logisimBus14[26]  =  s_logisimBus3[26];
   assign  s_logisimBus14[27]  =  s_logisimBus3[27];
   assign  s_logisimBus14[28]  =  s_logisimBus3[28];
   assign  s_logisimBus14[29]  =  s_logisimBus3[29];
   assign  s_logisimBus14[30]  =  s_logisimBus3[30];
   assign  s_logisimBus14[31]  =  s_logisimBus3[31];
   assign  s_logisimBus14[32]  =  1'b0;
   assign  s_logisimBus14[33]  =  1'b0;
   assign  s_logisimBus14[34]  =  1'b0;
   assign  s_logisimBus14[35]  =  1'b0;
   assign  s_logisimBus14[36]  =  1'b0;
   assign  s_logisimBus14[37]  =  1'b0;
   assign  s_logisimBus14[38]  =  1'b0;
   assign  s_logisimBus14[39]  =  1'b0;
   assign  s_logisimBus14[40]  =  1'b0;
   assign  s_logisimBus14[41]  =  1'b0;
   assign  s_logisimBus14[42]  =  1'b0;
   assign  s_logisimBus14[43]  =  1'b0;
   assign  s_logisimBus14[44]  =  1'b0;
   assign  s_logisimBus14[45]  =  1'b0;
   assign  s_logisimBus14[46]  =  1'b0;
   assign  s_logisimBus14[47]  =  1'b0;
   assign  s_logisimBus14[48]  =  1'b0;
   assign  s_logisimBus14[49]  =  1'b0;
   assign  s_logisimBus14[50]  =  1'b0;
   assign  s_logisimBus14[51]  =  1'b0;
   assign  s_logisimBus14[52]  =  1'b0;
   assign  s_logisimBus14[53]  =  1'b0;
   assign  s_logisimBus14[54]  =  1'b0;
   assign  s_logisimBus14[55]  =  1'b0;
   assign  s_logisimBus14[56]  =  1'b0;
   assign  s_logisimBus14[57]  =  1'b0;
   assign  s_logisimBus14[58]  =  1'b0;
   assign  s_logisimBus14[59]  =  1'b0;
   assign  s_logisimBus14[60]  =  1'b0;
   assign  s_logisimBus14[61]  =  1'b0;
   assign  s_logisimBus14[62]  =  1'b0;
   assign  s_logisimBus14[63]  =  1'b0;


   // Constant
   assign  s_logisimNet122  =  1'b1;


   // Constant
   assign  s_logisimNet91  =  1'b1;


   // Constant
   assign  s_logisimNet109  =  1'b1;


   // Constant
   assign  s_logisimNet20  =  1'b1;


   // Constant
   assign  s_logisimNet96  =  1'b1;


   // Constant
   assign  s_logisimNet123  =  1'b1;


   // Constant
   assign  s_logisimBus102[3:0]  =  4'h3;


   // Constant
   assign  s_logisimBus120[3:0]  =  4'h3;


   // NOT Gate
   assign s_logisimBus86 = ~s_logisimBus17;

   // NOT Gate
   assign s_logisimNet53 = ~s_logisimNet112;

   // NOT Gate
   assign s_logisimNet77 = ~s_logisimNet52;

   // NOT Gate
   assign s_logisimNet33 = ~s_logisimNet106;

   // NOT Gate
   assign s_logisimNet40 = ~s_logisimNet104;

   // NOT Gate
   assign s_logisimBus27 = ~s_logisimBus68;

   // NOT Gate
   assign s_logisimNet32 = ~s_logisimNet118;

   // NOT Gate
   assign s_logisimNet38 = ~s_logisimNet119;

   // NOT Gate
   assign s_logisimNet99 = ~s_logisimNet95;

   /*******************************************************************************
   ** Here all normal components are defined                                     **
   *******************************************************************************/
   OR_GATE_4_INPUTS #(.BubblesMask(4'h0))
      GATES_1 (.input1(s_logisimNet52),
               .input2(s_logisimNet71),
               .input3(s_logisimNet48),
               .input4(s_logisimNet112),
               .result(s_logisimNet116));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_2 (.input1(s_logisimNet36),
               .input2(s_logisimNet33),
               .result(s_logisimNet83));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_3 (.input1(s_logisimNet124),
               .input2(s_logisimNet112),
               .result(s_logisimNet78));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_4 (.input1(s_logisimNet103),
               .input2(s_logisimNet52),
               .result(s_logisimNet108));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_5 (.input1(s_logisimNet77),
               .input2(s_logisimNet53),
               .result(s_logisimNet16));

   OR_GATE_32_INPUTS #(.BubblesMask(32'h00000000))
      GATES_6 (.input1(s_logisimBus23[0]),
               .input10(s_logisimBus23[9]),
               .input11(s_logisimBus23[10]),
               .input12(s_logisimBus23[11]),
               .input13(s_logisimBus23[12]),
               .input14(s_logisimBus23[13]),
               .input15(s_logisimBus23[14]),
               .input16(s_logisimBus23[15]),
               .input17(s_logisimBus23[16]),
               .input18(s_logisimBus23[17]),
               .input19(s_logisimBus23[18]),
               .input2(s_logisimBus23[1]),
               .input20(s_logisimBus23[19]),
               .input21(s_logisimBus23[20]),
               .input22(s_logisimBus23[21]),
               .input23(s_logisimBus23[22]),
               .input24(s_logisimBus23[23]),
               .input25(s_logisimBus23[24]),
               .input26(s_logisimBus23[25]),
               .input27(s_logisimBus23[26]),
               .input28(s_logisimBus23[27]),
               .input29(s_logisimBus23[28]),
               .input3(s_logisimBus23[2]),
               .input30(s_logisimBus23[29]),
               .input31(s_logisimBus23[30]),
               .input32(s_logisimBus23[31]),
               .input4(s_logisimBus23[3]),
               .input5(s_logisimBus23[4]),
               .input6(s_logisimBus23[5]),
               .input7(s_logisimBus23[6]),
               .input8(s_logisimBus23[7]),
               .input9(s_logisimBus23[8]),
               .result(s_logisimNet104));

   OR_GATE_3_INPUTS #(.BubblesMask(3'b000))
      GATES_7 (.input1(s_logisimNet78),
               .input2(s_logisimNet108),
               .input3(s_logisimNet16),
               .result(s_logisimNet82));

   AND_GATE_BUS #(.BubblesMask(2'b00),
                  .NrOfBits(64))
      GATES_8 (.input1(s_logisimBus14[63:0]),
               .input2(s_logisimBus56[63:0]),
               .result(s_logisimBus15[63:0]));

   OR_GATE_BUS #(.BubblesMask(2'b00),
                 .NrOfBits(64))
      GATES_9 (.input1(s_logisimBus14[63:0]),
               .input2(s_logisimBus56[63:0]),
               .result(s_logisimBus41[63:0]));

   XOR_GATE_BUS_ONEHOT #(.BubblesMask(2'b00),
                         .NrOfBits(64))
      GATES_10 (.input1(s_logisimBus14[63:0]),
                .input2(s_logisimBus56[63:0]),
                .result(s_logisimBus39[63:0]));

   OR_GATE #(.BubblesMask(2'b00))
      GATES_11 (.input1(s_logisimNet32),
                .input2(s_logisimNet38),
                .result(s_logisimNet79));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_12 (.input1(s_logisimNet31),
                .input2(s_logisimNet99),
                .result(s_logisimNet11));

   AND_GATE #(.BubblesMask(2'b00))
      GATES_13 (.input1(s_logisimNet79),
                .input2(s_logisimNet116),
                .result(s_logisimNet80));

   Multiplexer_bus_16 #(.nrOfBits(64))
      PLEXERS_14 (.enable(1'b1),
                  .muxIn_0(s_logisimBus89[63:0]),
                  .muxIn_1(s_logisimBus30[63:0]),
                  .muxIn_10(s_logisimBus37[63:0]),
                  .muxIn_11(s_logisimBus67[63:0]),
                  .muxIn_12(s_logisimBus90[63:0]),
                  .muxIn_13(s_logisimBus7[63:0]),
                  .muxIn_14(64'd0),
                  .muxIn_15(64'd0),
                  .muxIn_2(s_logisimBus12[63:0]),
                  .muxIn_3(s_logisimBus42[63:0]),
                  .muxIn_4(s_logisimBus15[63:0]),
                  .muxIn_5(s_logisimBus41[63:0]),
                  .muxIn_6(s_logisimBus39[63:0]),
                  .muxIn_7(s_logisimBus107[63:0]),
                  .muxIn_8(s_logisimBus44[63:0]),
                  .muxIn_9(s_logisimBus35[63:0]),
                  .muxOut(s_logisimBus17[63:0]),
                  .sel(s_logisimBus51[3:0]));

   Multiplexer_bus_2 #(.nrOfBits(64))
      PLEXERS_15 (.enable(1'b1),
                  .muxIn_0(s_logisimBus17[63:0]),
                  .muxIn_1(s_logisimBus86[63:0]),
                  .muxOut(s_logisimBus88[63:0]),
                  .sel(s_logisimNet70));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_16 (.enable(1'b1),
                  .muxIn_0(s_logisimBus0[63:32]),
                  .muxIn_1(s_logisimBus21[31:0]),
                  .muxOut(s_logisimBus76[31:0]),
                  .sel(s_logisimNet72));

   Multiplexer_bus_2 #(.nrOfBits(32))
      PLEXERS_17 (.enable(1'b1),
                  .muxIn_0(s_logisimBus0[31:0]),
                  .muxIn_1(s_logisimBus111[31:0]),
                  .muxOut(s_logisimBus23[31:0]),
                  .sel(s_logisimNet72));

   Adder #(.extendedBits(65),
           .nrOfBits(64))
      ARITH_18 (.carryIn(s_logisimNet8),
                .carryOut(),
                .dataA(s_logisimBus88[63:0]),
                .dataB(s_logisimBus73[63:0]),
                .result(s_logisimBus0[63:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_19 (.aEqualsB(s_logisimNet52),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus2[3:0]),
                .dataB(s_logisimBus51[3:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_20 (.aEqualsB(s_logisimNet112),
                .aGreaterThanB(),
                .aLessThanB(s_logisimNet69),
                .dataA(s_logisimBus51[3:0]),
                .dataB(s_logisimBus97[3:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_21 (.aEqualsB(s_logisimNet71),
                .aGreaterThanB(),
                .aLessThanB(s_logisimNet105),
                .dataA(s_logisimBus51[3:0]),
                .dataB(s_logisimBus47[3:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_22 (.aEqualsB(s_logisimNet48),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus51[3:0]),
                .dataB(s_logisimBus98[3:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_23 (.aEqualsB(s_logisimNet106),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus115[3:0]),
                .dataB(s_logisimBus117[3:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_24 (.aEqualsB(s_logisimNet36),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus51[3:0]),
                .dataB(s_logisimBus22[3:0]));

   Comparator #(.nrOfBits(32),
                .twosComplement(0))
      ARITH_25 (.aEqualsB(s_logisimNet118),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus87[31:0]),
                .dataB(s_logisimBus3[31:0]));

   Comparator #(.nrOfBits(32),
                .twosComplement(0))
      ARITH_26 (.aEqualsB(s_logisimNet119),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus81[31:0]),
                .dataB(s_logisimBus9[31:0]));

   Comparator #(.nrOfBits(32),
                .twosComplement(1))
      ARITH_27 (.aEqualsB(),
                .aGreaterThanB(),
                .aLessThanB(s_logisimNet50),
                .dataA(s_logisimBus3[31:0]),
                .dataB(s_logisimBus9[31:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_28 (.aEqualsB(s_logisimNet95),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus13[3:0]),
                .dataB(s_logisimBus120[3:0]));

   Comparator #(.nrOfBits(4),
                .twosComplement(0))
      ARITH_29 (.aEqualsB(s_logisimNet31),
                .aGreaterThanB(),
                .aLessThanB(),
                .dataA(s_logisimBus51[3:0]),
                .dataB(s_logisimBus102[3:0]));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      MEMORY_30 (.clock(s_logisimNet121),
                 .clockEnable(s_logisimNet110),
                 .d(s_logisimBus51[3:0]),
                 .q(s_logisimBus115[3:0]),
                 .reset(s_logisimNet72),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_31 (.clock(s_logisimNet121),
                 .clockEnable(1'b1),
                 .d(s_logisimBus3[31:0]),
                 .q(s_logisimBus87[31:0]),
                 .reset(s_logisimNet72),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(32))
      MEMORY_32 (.clock(s_logisimNet121),
                 .clockEnable(1'b1),
                 .d(s_logisimBus9[31:0]),
                 .q(s_logisimBus81[31:0]),
                 .reset(s_logisimNet72),
                 .tick(1'b1));

   REGISTER_FLIP_FLOP #(.invertClock(0),
                        .nrOfBits(4))
      MEMORY_33 (.clock(s_logisimNet121),
                 .clockEnable(s_logisimNet96),
                 .d(s_logisimBus51[3:0]),
                 .q(s_logisimBus13[3:0]),
                 .reset(s_logisimNet72),
                 .tick(1'b1));


   /*******************************************************************************
   ** Here all sub-circuits are defined                                          **
   *******************************************************************************/

   Carry_Select_Adder   c0 (.a(s_logisimBus14[63:0]),
                            .b(s_logisimBus56[63:0]),
                            .c_in(1'b0),
                            .res(s_logisimBus89[63:0]));

   Carry_Select_Adder   c1 (.a(s_logisimBus14[63:0]),
                            .b(s_logisimBus27[63:0]),
                            .c_in(s_logisimNet122),
                            .res(s_logisimBus30[63:0]));

   S_L_L   c9 (.A(s_logisimBus3[31:0]),
               .res(s_logisimBus35[63:0]),
               .shamt(s_logisimBus9[4:0]));

   S_R_L   c10 (.A(s_logisimBus3[31:0]),
                .res(s_logisimBus37[63:0]),
                .shamt(s_logisimBus9[4:0]));

   S_R_A   c11 (.A(s_logisimBus3[31:0]),
                .res(s_logisimBus67[63:0]),
                .shamt(s_logisimBus9[4:0]));

   ROTR2   c12 (.A(s_logisimBus3[31:0]),
                .res(s_logisimBus90[63:0]),
                .shamt(s_logisimBus9[4:0]));

   M_U_L   c2 (.a(s_logisimBus3[31:0]),
               .b(s_logisimBus9[31:0]),
               .clk(s_logisimNet121),
               .done(s_logisimNet103),
               .res(s_logisimBus12[63:0]),
               .rst(s_logisimNet72),
               .start(s_logisimNet83));

   C_L_O   c7 (.D(),
               .En(s_logisimNet109),
               .S(s_logisimNet91),
               .clk(s_logisimNet121),
               .cnt(s_logisimBus25[4:0]),
               .in1(s_logisimBus3[31:0]),
               .rst(s_logisimNet49));

   C_L_Z   c8 (.D(),
               .En(s_logisimNet20),
               .S(s_logisimNet123),
               .clk(s_logisimNet121),
               .cnt(s_logisimBus43[4:0]),
               .in1(s_logisimBus3[31:0]),
               .rst(s_logisimNet49));

   divisor   c3 (.clk(s_logisimNet121),
                 .dividend(s_logisimBus3[31:0]),
                 .divisor(s_logisimBus9[31:0]),
                 .done(s_logisimNet124),
                 .quotient(s_logisimBus42[31:0]),
                 .remainder(s_logisimBus42[63:32]),
                 .start(s_logisimNet11));

endmodule
