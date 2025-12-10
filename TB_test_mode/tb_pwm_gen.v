`timescale 1ns / 1ps

module tb_pwm_gen;

// -----------------------------------------------------------------------------
// Parameters
// -----------------------------------------------------------------------------
parameter N_TARGET = 4;
parameter NBIT_A   = 30;
parameter NBIT_PHI = 12;
parameter NBIT_LUT = 16;

// -----------------------------------------------------------------------------
// DUT Inputs
// -----------------------------------------------------------------------------
reg clk;
reg srst;
reg i_enable;
reg i_tx_strobe;

reg [2:0]  i_mop_type;
reg [11:0] i_mop_dtime;
reg [3:0]  i_n_batch;
reg [10:0] i_n_sweep;
reg [20:0] i_pw;
reg [14:0] i_phase_sh;
reg [14:0] i_phi0_i;
reg [14:0] i_phi0_q;
reg [45:0] i_noise_data_i;
reg [45:0] i_noise_data_q;
reg [19:0] i_echo_dly;
reg [10:0] i_tm_signal_att;
reg [29:0] i_att_amp;
reg [11:0] i_att_ph;
reg        i_batch_target_we;
reg [20:0] i_pri;
reg [14:0] i_freq;

// -----------------------------------------------------------------------------
// DUT Outputs
// -----------------------------------------------------------------------------
wire        o_tx_rx;
wire [15:0] o_data_i;
wire [15:0] o_data_q;
wire        o_running;

// -----------------------------------------------------------------------------
// Instantiate DUT
// -----------------------------------------------------------------------------
pwm_gen #(
    .N_TARGET(N_TARGET),
    .NBIT_A(NBIT_A),
    .NBIT_PHI(NBIT_PHI),
    .NBIT_LUT(NBIT_LUT)
) DUT (
    .clk(clk),
    .srst(srst),

    .i_enable(i_enable),
    .i_tx_strobe(i_tx_strobe),
    .i_mop_type(i_mop_type),
    .i_mop_dtime(i_mop_dtime),
    .i_n_batch(i_n_batch),
    .i_n_sweep(i_n_sweep),
    .i_pw(i_pw),
    .i_phase_sh(i_phase_sh),
    .i_phi0_i(i_phi0_i),
    .i_phi0_q(i_phi0_q),
    .i_noise_data_i(i_noise_data_i),
    .i_noise_data_q(i_noise_data_q),
    .i_echo_dly(i_echo_dly),
    .i_tm_signal_att(i_tm_signal_att),
    .i_att_amp(i_att_amp),
    .i_att_ph(i_att_ph),

    .o_running(o_running),

    .i_batch_target_we(i_batch_target_we),
    .i_pri(i_pri),
    .i_freq(i_freq),

    .o_tx_rx(o_tx_rx),
    .o_data_i(o_data_i),
    .o_data_q(o_data_q)
);

// -----------------------------------------------------------------------------
// Clock generation: 100 MHz
// -----------------------------------------------------------------------------
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period = 100MHz
end

// -----------------------------------------------------------------------------
// Reset and Initialization
// -----------------------------------------------------------------------------
initial begin
    // Initial defaults
    srst = 1;
    i_enable = 0;
    i_tx_strobe = 0;
    i_batch_target_we = 0;

    // Configuration values 
    i_mop_type = 3'd1;
    i_mop_dtime = 12'd20;
    i_n_batch = 4'd5;
    i_n_sweep = 11'd2;
    i_pw = 21'd256;
    i_phase_sh = 15'd0;
    i_phi0_i = 15'd8192;
    i_phi0_q = 15'd0;
    i_echo_dly = 20'd0;
    i_tm_signal_att = 11'd1;
    i_att_amp = 30'd268435455;
    i_att_ph = 12'd0;
    i_pri = 21'd900;          // your chosen PRI value
    i_freq = 15'd1024;       // your chosen frequency
    i_noise_data_i = 46'd0;
    i_noise_data_q = 46'd0;

    // Hold reset active for some cycles
    repeat(10) @(posedge clk);
    srst = 0;

    // Enable module after reset
    repeat(5) @(posedge clk);
    i_enable = 1;
end

// -----------------------------------------------------------------------------
// Stimulus Process
// -----------------------------------------------------------------------------
initial begin
    // Wait until reset completes
    @(negedge srst);
    repeat(10) @(posedge clk);

    // Load one batch safely
    i_batch_target_we = 1;
    @(posedge clk);
    i_batch_target_we = 0;

    // Wait a bit before starting transmission
    repeat(200) @(posedge clk);

    // Trigger transmit strobe for one cycle
    i_tx_strobe = 1;
    @(posedge clk);
    i_tx_strobe = 0;

    // Let it run for some time to generate output

    $display("Simulation complete at %0t ns", $time);
 
end

FileExport # ( 
    .n_bit (16),
    .File_name("sim_output.txt"))
    logger_inst(
    .clk(clk),
    .enable(1'b1),
    .data_i (o_data_q)
    );

endmodule
