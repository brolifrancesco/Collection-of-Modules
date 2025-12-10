`timescale 1ns/1ps

module tb_tm_mult_att_tx;

    // Parameters
    localparam NBIT_A   = 30;
    localparam NBIT_PHI = 12;

    // Clock & reset
    reg clk = 0;
    reg rst = 1;

    always #5 clk = ~clk;  // 100 MHz clock

    // Inputs
    reg [NBIT_A-1:0] i_A;
    reg [NBIT_PHI-1:0] i_phi;
    reg i_coe_dv;
    reg [15:0] i_i;
    reg [15:0] i_q;
    reg i_tx_rx;
    reg i_new_batch;

    // Outputs
    wire [47:0] o_data_i;
    wire [47:0] o_data_q;
    wire o_dv;

    // DUT instance
    tm_mult_att_tx #(
        .NBIT_A(NBIT_A),
        .NBIT_PHI(NBIT_PHI)
    ) dut (
        .clk(clk),
        .rst(rst),
        .i_A(i_A),
        .i_phi(i_phi),
        .i_coe_dv(i_coe_dv),
        .i_i(i_i),
        .i_q(i_q),
        .i_tx_rx(i_tx_rx),
        .i_new_batch(i_new_batch),
        .o_data_i(o_data_i),
        .o_data_q(o_data_q),
        .o_dv(o_dv)
    );

    // Stimulus
    initial begin
        // Reset
        rst = 1;
        i_coe_dv = 0;
        i_A = 0;
        i_phi = 0;
        i_i = 0;
        i_q = 0;
        i_tx_rx = 0;
        i_new_batch = 0;
        #20;
        rst = 0;

        
        repeat (100) begin
            @(posedge clk);
            i_A       <= 4;
            i_phi     <= i_phi+1;
            i_coe_dv  <= 1;
            i_i       <= 15'd8192;
            i_q       <= 15'd0;
            i_tx_rx   <= 1;
            i_new_batch <= 0;
        end

        // Toggle new batch
        @(posedge clk);
        i_new_batch <= 1;
        @(posedge clk);
        i_new_batch <= 0;

        
    end

endmodule
