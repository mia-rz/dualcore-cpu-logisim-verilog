// Dual-processor internal registers duplication
module tb;
    // clock, reset, and load enables for two processors
    reg clk, rst;
    reg Jen1, Jen2;

    // instruction & data memories for each processor
    reg [31:0] instructions1[0:512];
    reg [31:0] data_mem1    [0:512];
    reg [31:0] instructions2[0:512];
    reg [31:0] data_mem2    [0:512];

    // memory input streams
    reg [31:0] Jin1;
    reg [31:0] Jin2;

    // outputs and done signals
    wire [31:0] Jout1, Jout2;
    wire        InstDone1, InstDone2;

    // register files outputs
    wire [31:0] R1_1[32];
    wire [31:0] R2_1[32];
    assign R1_1[0] = 0;
    assign R2_1[0] = 0;

    // ===== Internal TB registers for processor 1 =====
    reg [31:0] inst_reg1;
    reg [4:0]  inst_rs1, inst_rt1, inst_rd1;
    reg [31:0] val_rs1, val_rt1;
    reg [15:0] inst_imm1;
    reg signed [31:0] inst_imm_sext1;
    reg [8:0]  ipc1;
    reg [31:0] ireg1[32];
    reg [31:0] ireghi1, ireglo1;
    reg [31:0] data_addr1;
    reg signed [31:0] val_signed_rs1;
    reg signed [31:0] val_signed_rt1;

    // write task for processor 1
    task write2reg1(input [4:0] reg_dest, input [31:0] val);
        if (reg_dest !== 0) ireg1[reg_dest] = val;
    endtask

    // ===== Internal TB registers for processor 2 =====
    reg [31:0] inst_reg2;
    reg [4:0]  inst_rs2, inst_rt2, inst_rd2;
    reg [31:0] val_rs2, val_rt2;
    reg [15:0] inst_imm2;
    reg signed [31:0] inst_imm_sext2;
    reg [8:0]  ipc2;
    reg [31:0] ireg2[32];
    reg [31:0] ireghi2, ireglo2;
    reg [31:0] data_addr2;
    reg signed [31:0] val_signed_rs2;
    reg signed [31:0] val_signed_rt2;

    // write task for processor 2
    task write2reg2(input [4:0] reg_dest, input [31:0] val);
        if (reg_dest !== 0) ireg2[reg_dest] = val;
    endtask
    //========================================================
        function [31:0] sra(input [31:0] a, input [4:0] b);
        begin
            sra = ({{32{a[31]}}, a} >> b);
        end
    endfunction
    // exec_internal for core1
    task exec_internal1;
        begin
            inst_reg1 = instructions1[ipc1];
            ipc1 = ipc1 + 1;
            inst_rs1 = inst_reg1[25:21];
            inst_rt1 = inst_reg1[20:16];
            inst_rd1 = inst_reg1[15:11];
            inst_imm1 = inst_reg1[15:0];
            inst_imm_sext1 = {{16{inst_imm1[15]}}, inst_imm1};
            val_rs1 = ireg1[inst_rs1];
            val_rt1 = ireg1[inst_rt1];
            val_signed_rs1 = val_rs1;
            val_signed_rt1 = val_rt1;
            case (inst_reg1[31:26])
                6'b000000: begin  // R-type
                    case (inst_reg1[5:0])
                        6'b100000: write2reg1(inst_rd1, val_rs1 + val_rt1);
                        6'b100010: write2reg1(inst_rd1, val_rs1 - val_rt1);
                        6'b100100: write2reg1(inst_rd1, val_rs1 & val_rt1);
                        6'b100101: write2reg1(inst_rd1, val_rs1 | val_rt1);
                        6'b100110: write2reg1(inst_rd1, val_rs1 ^ val_rt1);
                        6'b000100: write2reg1(inst_rd1, val_rs1 << val_rt1[4:0]);
                        6'b000110: write2reg1(inst_rd1, val_rs1 >> val_rt1[4:0]);
                        6'b000111: write2reg1(inst_rd1, sra(val_rs1, val_rt1[4:0]));
                        6'b000000: write2reg1(inst_rd1, val_rt1 << inst_reg1[10:6]);
                        6'b011010: begin ireghi1 = val_rs1 % val_rt1; ireglo1 = val_rs1 / val_rt1; end
                        6'b010000: write2reg1(inst_rd1, ireghi1);
                        6'b010010: write2reg1(inst_rd1, ireglo1);
                        6'b001000: ipc1 = val_rs1;
                        default: $display("Unimplemented R1 func %b", inst_reg1[5:0]);
                    endcase
                end
                6'b001000: write2reg1(inst_rt1, val_rs1 + inst_imm_sext1);
                6'b101011: begin
                    data_addr1 = val_rs1 + inst_imm_sext1;
                    data_mem1[(data_addr1>>2)&511] = val_rt1;
                end
                6'b100011: begin
                    data_addr1 = val_rs1 + inst_imm_sext1;
                    write2reg1(inst_rt1, data_mem1[(data_addr1>>2)&511]);
                end
                6'b000101: ipc1 = ipc1 + (val_rs1 != val_rt1 ? inst_imm_sext1 : 0);
                6'b000100: ipc1 = ipc1 + (val_rs1 == val_rt1 ? inst_imm_sext1 : 0);
                6'b001010: write2reg1(inst_rt1, val_rs1 < inst_imm_sext1 ? 1 : 0);
                6'b000010: ipc1 = inst_imm1;
                6'b000011: begin write2reg1(31, ipc1); ipc1 = inst_imm1; end
                6'b011100: write2reg1(inst_rd1, val_signed_rs1 * val_signed_rt1);
                6'b111110: write2reg1(inst_rt1, 0);
                default: $display("Unimplemented opcode1 %b", inst_reg1[31:26]);
            endcase
        end
    endtask

    // exec_internal for core2
    task exec_internal2;
        begin
            inst_reg2 = instructions2[ipc2];
            ipc2 = ipc2 + 1;
            inst_rs2 = inst_reg2[25:21];
            inst_rt2 = inst_reg2[20:16];
            inst_rd2 = inst_reg2[15:11];
            inst_imm2 = inst_reg2[15:0];
            inst_imm_sext2 = {{16{inst_imm2[15]}}, inst_imm2};
            val_rs2 = ireg2[inst_rs2];
            val_rt2 = ireg2[inst_rt2];
            val_signed_rs2 = val_rs2;
            val_signed_rt2 = val_rt2;
            case (inst_reg2[31:26])
                6'b000000: begin
                    case (inst_reg2[5:0])
                        6'b100000: write2reg2(inst_rd2, val_rs2 + val_rt2);
                        6'b100010: write2reg2(inst_rd2, val_rs2 - val_rt2);
                        6'b100100: write2reg2(inst_rd2, val_rs2 & val_rt2);
                        6'b100101: write2reg2(inst_rd2, val_rs2 | val_rt2);
                        6'b100110: write2reg2(inst_rd2, val_rs2 ^ val_rt2);
                        6'b000100: write2reg2(inst_rd2, val_rs2 << val_rt2[4:0]);
                        6'b000110: write2reg2(inst_rd2, val_rs2 >> val_rt2[4:0]);
                        6'b000111: write2reg2(inst_rd2, sra(val_rs2, val_rt2[4:0]));
                        6'b000000: write2reg2(inst_rd2, val_rt2 << inst_reg2[10:6]);
                        6'b011010: begin ireghi2 = val_rs2 % val_rt2; ireglo2 = val_rs2 / val_rt2; end
                        6'b010000: write2reg2(inst_rd2, ireghi2);
                        6'b010010: write2reg2(inst_rd2, ireglo2);
                        6'b001000: ipc2 = val_rs2;
                        6'b111110: write2reg2(inst_rt2, 1);
                        default: $display("Unimplemented R2 func %b", inst_reg2[5:0]);
                    endcase
                end
                6'b001000: write2reg2(inst_rt2, val_rs2 + inst_imm_sext2);
                6'b101011: begin
                    data_addr2 = val_rs2 + inst_imm_sext2;
                    data_mem2[(data_addr2>>2)&511] = val_rt2;
                end
                6'b100011: begin
                    data_addr2 = val_rs2 + inst_imm_sext2;
                    write2reg2(inst_rt2, data_mem2[(data_addr2>>2)&511]);
                end
                6'b000101: ipc2 = ipc2 + (val_rs2 != val_rt2 ? inst_imm_sext2 : 0);
                6'b000100: ipc2 = ipc2 + (val_rs2 == val_rt2 ? inst_imm_sext2 : 0);
                6'b001010: write2reg2(inst_rt2, val_rs2 < inst_imm_sext2 ? 1 : 0);
                6'b000010: ipc2 = inst_imm2;
                6'b000011: begin write2reg2(31, ipc2); ipc2 = inst_imm2; end
                6'b011100: write2reg2(inst_rd2, val_signed_rs2 * val_signed_rt2);
                default: $display("");
            endcase
        end
    endtask
main _main (
    .clk(clk),
    .rst(rst),
    .Jen1(Jen1),
    .Jen2(Jen2),
    .Jin1(Jin1),
    .jin2(Jin2),
    .Jout(Jout1),
    .R1_1(R1_1[1]),
    .R2_1(R1_1[2]),
    .R3_1(R1_1[3]),
    .R4_1(R1_1[4]),
    .R5_1(R1_1[5]),
    .R6_1(R1_1[6]),
    .R7_1(R1_1[7]),
    .R8_1(R1_1[8]),
    .R9_1(R1_1[9]),
    .R10_1(R1_1[10]),
    .R11_1(R1_1[11]),
    .R12_1(R1_1[12]),
    .R13_1(R1_1[13]),
    .R14_1(R1_1[14]),
    .R15_1(R1_1[15]),
    .R16_1(R1_1[16]),
    .R17_1(R1_1[17]),
    .R18_1(R1_1[18]),
    .R19_1(R1_1[19]),
    .R20_1(R1_1[20]),
    .R21_1(R1_1[21]),
    .R22_1(R1_1[22]),
    .R23_1(R1_1[23]),
    .R24_1(R1_1[24]),
    .R25_1(R1_1[25]),
    .R26_1(R1_1[26]),
    .R27_1(R1_1[27]),
    .R28_1(R1_1[28]),
    .R29_1(R1_1[29]),
    .R30_1(R1_1[30]),
    .R31_1(R1_1[31]),
    .R1_2(R2_1[1]),
    .R2_2(R2_1[2]),
    .R3_2(R2_1[3]),
    .R4_2(R2_1[4]),
    .R5_2(R2_1[5]),
    .R6_2(R2_1[6]),
    .R7_2(R2_1[7]),
    .R8_2(R2_1[8]),
    .R9_2(R2_1[9]),
    .R10_2(R2_1[10]),
    .R11_2(R2_1[11]),
    .R12_2(R2_1[12]),
    .R13_2(R2_1[13]),
    .R14_2(R2_1[14]),
    .R15_2(R2_1[15]),
    .R16_2(R2_1[16]),
    .R17_2(R2_1[17]),
    .R18_2(R2_1[18]),
    .R19_2(R2_1[19]),
    .R20_2(R2_1[20]),
    .R21_2(R2_1[21]),
    .R22_2(R2_1[22]),
    .R23_2(R2_1[23]),
    .R24_2(R2_1[24]),
    .R25_2(R2_1[25]),
    .R26_2(R2_1[26]),
    .R27_2(R2_1[27]),
    .R28_2(R2_1[28]),
    .R29_2(R2_1[29]),
    .R30_2(R2_1[30]),
    .R31_2(R2_1[31])
);

  initial begin
        clk = 0;
        forever #1 clk = ~clk;
    end

    
    int i;
    int last_instr;
    int nsteps;
    int j;
    int fail_flag;
    
    initial begin
    rst      = 1;
    Jen1     = 1;
    Jen2     = 1;
    fail_flag= 0;
    ipc1     = 0;
    ipc2     = 0;
    for (i = 0; i < 512; i = i+1) begin
        instructions1[i] = 0;
        data_mem1[i]     = 0;
        instructions2[i] = 0;
        data_mem2[i]     = 0;
    end
    for (i = 0; i < 32; i = i+1) begin
        ireg1[i] = 0;
        ireg2[i] = 0;
    end
    ireghi1 = 0;
    ireglo1 = 0;
    ireghi2 = 0;
    ireglo2 = 0;
    
    instructions1[0] = 32'b111110_00000_00001_0000000000000000;
    instructions1[1] = 32'b000100_00001_00001_0000000000000011;
    instructions1[2] = 32'b001000_00000_00010_0000000000000101;
    instructions1[3]  = 32'b111111_00000_00000_0000000000000000;
    instructions1[4] = 32'b000010_00000000000000000000000101;
    instructions1[5] = 32'b001000_00000_00010_0000000000001010;
    instructions1[6]  = 32'b111111_00000_00000_0000000000000000;
    instructions1[7] = 32'b000000_00010_00100_00011_00000_100000;
    instructions1[8] = 32'b00000000000000000000000000000000;
    
    for (i = 0; i <= 8; i = i+1) begin
        instructions2[i] = instructions1[i];
    end

    last_instr = 8;
    
    #8 rst = 0;
    for (i = 0; i < 512; i = i+1) begin
        Jin1 = data_mem1[511-i];
        Jin2 = data_mem2[511-i];
        #2;
    end
    for (i = 0; i < 512; i = i+1) begin
        Jin1 = instructions1[511-i];
        Jin2 = instructions2[511-i];
        #2;
    end
    Jen1 = 0;
    Jen2 = 0;
    rst  = 1;
    #2 rst = 0;
end
initial begin
    #2060;
    for (i = 0; ipc1 != last_instr && i < 1000; i = i+1) begin
        exec_internal1();
        #2;
        // Register check for internal consistency (optional)
        for (j = 1; j < 32; j = j+1)
            if (R1_1[j] !== ireg1[j]) 
                fail_flag = 1;
        if (fail_flag) $display("FAILED CORE0: Register mismatch");
    end
    if (ipc1 == last_instr && !fail_flag) 
        $display("ACCEPTED CORE0, steps: %0d", i);
    else 
        $display("FAILED CORE0: Timeout or error");
end

initial begin
    #2060;
    for (i = 0; ipc2 != last_instr && i < 1000; i = i+1) begin
        exec_internal2();
        #2;
        // Register check for internal consistency (optional)
        for (j = 1; j < 32; j = j+1)
            if (R2_1[j] !== ireg2[j]) 
                fail_flag = 1;
        if (fail_flag) $display("FAILED CORE1: Register mismatch");
    end
    if (ipc2 == last_instr && !fail_flag) 
        $display("ACCEPTED CORE1, steps: %0d", i);
    else 
        $display("FAILED CORE1: Timeout or error");
end

// Add a timeout to prevent infinite simulation
initial begin
    #5000; // Adjust timeout as needed
    $display("Simulation timed out");
    $finish;
end
endmodule

