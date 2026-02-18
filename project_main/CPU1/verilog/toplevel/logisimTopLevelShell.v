/******************************************************************************
 ** Logisim-evolution goes FPGA automatic generated Verilog code             **
 ** https://github.com/logisim-evolution/                                    **
 **                                                                          **
 ** Component : logisimTopLevelShell                                         **
 **                                                                          **
 *****************************************************************************/

module logisimTopLevelShell(  );

   /*******************************************************************************
   ** The wires are defined here                                                 **
   *******************************************************************************/
   wire [31:0] s_ALU_res_CPU;
   wire        s_InstDone;
   wire        s_MGHI;
   wire        s_MemToReg;
   wire        s_MemWrite;
   wire [31:0] s_R1;
   wire [31:0] s_R10;
   wire [31:0] s_R11;
   wire [31:0] s_R12;
   wire [31:0] s_R13;
   wire [31:0] s_R14;
   wire [31:0] s_R15;
   wire [31:0] s_R16;
   wire [31:0] s_R17;
   wire [31:0] s_R18;
   wire [31:0] s_R19;
   wire [31:0] s_R2;
   wire [31:0] s_R20;
   wire [31:0] s_R21;
   wire [31:0] s_R22;
   wire [31:0] s_R23;
   wire [31:0] s_R24;
   wire [31:0] s_R25;
   wire [31:0] s_R26;
   wire [31:0] s_R27;
   wire [31:0] s_R28;
   wire [31:0] s_R29;
   wire [31:0] s_R3;
   wire [31:0] s_R30;
   wire [31:0] s_R31;
   wire [31:0] s_R4;
   wire [31:0] s_R5;
   wire [31:0] s_R6;
   wire [31:0] s_R7;
   wire [31:0] s_R8;
   wire [31:0] s_R9;
   wire        s_RegWrite;
   wire        s_clk;
   wire        s_cpuid_result;
   wire [31:0] s_hi1;
   wire [31:0] s_instruction_fetch;
   wire [31:0] s_instruction_reg;
   wire [31:0] s_pc1;
   wire [31:0] s_read1;
   wire        s_rst;
   wire        s_s0;
   wire        s_s1;
   wire        s_s2;
   wire        s_s3;
   wire        s_s4;
   wire        s_sync;
   wire        s_synch_in;

   /*******************************************************************************
   ** The module functionality is described here                                 **
   *******************************************************************************/

   /*******************************************************************************
   ** All signal adaptations are performed here                                  **
   *******************************************************************************/
   assign s_clk                   = 1'b0;
   assign s_instruction_fetch[0]  = 1'b0;
   assign s_instruction_fetch[10] = 1'b0;
   assign s_instruction_fetch[11] = 1'b0;
   assign s_instruction_fetch[12] = 1'b0;
   assign s_instruction_fetch[13] = 1'b0;
   assign s_instruction_fetch[14] = 1'b0;
   assign s_instruction_fetch[15] = 1'b0;
   assign s_instruction_fetch[16] = 1'b0;
   assign s_instruction_fetch[17] = 1'b0;
   assign s_instruction_fetch[18] = 1'b0;
   assign s_instruction_fetch[19] = 1'b0;
   assign s_instruction_fetch[1]  = 1'b0;
   assign s_instruction_fetch[20] = 1'b0;
   assign s_instruction_fetch[21] = 1'b0;
   assign s_instruction_fetch[22] = 1'b0;
   assign s_instruction_fetch[23] = 1'b0;
   assign s_instruction_fetch[24] = 1'b0;
   assign s_instruction_fetch[25] = 1'b0;
   assign s_instruction_fetch[26] = 1'b0;
   assign s_instruction_fetch[27] = 1'b0;
   assign s_instruction_fetch[28] = 1'b0;
   assign s_instruction_fetch[29] = 1'b0;
   assign s_instruction_fetch[2]  = 1'b0;
   assign s_instruction_fetch[30] = 1'b0;
   assign s_instruction_fetch[31] = 1'b0;
   assign s_instruction_fetch[3]  = 1'b0;
   assign s_instruction_fetch[4]  = 1'b0;
   assign s_instruction_fetch[5]  = 1'b0;
   assign s_instruction_fetch[6]  = 1'b0;
   assign s_instruction_fetch[7]  = 1'b0;
   assign s_instruction_fetch[8]  = 1'b0;
   assign s_instruction_fetch[9]  = 1'b0;
   assign s_rst                   = 1'b0;
   assign s_synch_in              = 1'b0;

   /*******************************************************************************
   ** The toplevel component is connected here                                   **
   *******************************************************************************/
   CPU1   CIRCUIT_0 (.ALU_res_CPU(s_ALU_res_CPU),
                     .InstDone(s_InstDone),
                     .MGHI(s_MGHI),
                     .MemToReg(s_MemToReg),
                     .MemWrite(s_MemWrite),
                     .R1(s_R1),
                     .R10(s_R10),
                     .R11(s_R11),
                     .R12(s_R12),
                     .R13(s_R13),
                     .R14(s_R14),
                     .R15(s_R15),
                     .R16(s_R16),
                     .R17(s_R17),
                     .R18(s_R18),
                     .R19(s_R19),
                     .R2(s_R2),
                     .R20(s_R20),
                     .R21(s_R21),
                     .R22(s_R22),
                     .R23(s_R23),
                     .R24(s_R24),
                     .R25(s_R25),
                     .R26(s_R26),
                     .R27(s_R27),
                     .R28(s_R28),
                     .R29(s_R29),
                     .R3(s_R3),
                     .R30(s_R30),
                     .R31(s_R31),
                     .R4(s_R4),
                     .R5(s_R5),
                     .R6(s_R6),
                     .R7(s_R7),
                     .R8(s_R8),
                     .R9(s_R9),
                     .RegWrite(s_RegWrite),
                     .clk(s_clk),
                     .cpuid_result(s_cpuid_result),
                     .hi1(s_hi1),
                     .instruction_fetch(s_instruction_fetch),
                     .instruction_reg(s_instruction_reg),
                     .pc1(s_pc1),
                     .read1(s_read1),
                     .rst(s_rst),
                     .s0(s_s0),
                     .s1(s_s1),
                     .s2(s_s2),
                     .s3(s_s3),
                     .s4(s_s4),
                     .sync(s_sync),
                     .synch_in(s_synch_in));
endmodule
