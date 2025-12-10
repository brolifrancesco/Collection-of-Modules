`timescale 1ns/1ps

module tb_my_mult;

    // Parametri da allineare con l'entity VHDL
    localparam A_SIZE      = 15;
    localparam B_SIZE      = 11;
    localparam PIPE_STAGES = 3;

    // Segnali
    reg clk;
    reg ce;
    reg [A_SIZE-1:0] a;
    reg [B_SIZE-1:0] b;
    wire [(A_SIZE+B_SIZE)-1:0] p;
    wire [(A_SIZE+B_SIZE)-1:0] p2;

   
   mult_gen_0 your_instance_name (
  .CLK(clk),  // input wire CLK
  .A(a),      // input wire [15 : 0] A
  .B(b),      // input wire [10 : 0] B
  .CE(ce),    // input wire CE
  .P(p)      // output wire [15 : 0] P
);
   
    // Istanziazione del DUT (Device Under Test)
    my_mult #(
        .a_size(A_SIZE),
        .b_size(B_SIZE),

        .pipe_stages(PIPE_STAGES)
    ) dut (
        .clk(clk),
        .ce(ce),
        .a(a),
        .b(b),
        .p(p2)
    );

    // Clock generation: periodo 10 ns
    initial clk = 0;
    always #5 clk = ~clk;

    // Stimoli
    initial begin

        // Attendi un po'

        // Abilita CE
        ce = 1;

        // Primo test
        a = 15'd5;
        b = 11'd10;
        #10;

        // Secondo test
        a = 15'd12;
        b = 11'd3;
        #10;

        // Terzo test
        a = 15'd25;
        b = 11'd4;
        #10;

        // Disabilita CE (pipeline si ferma)
        ce = 0;
        a = 15'd7;
        b = 11'd9;
        #30;

        // Riabilita CE
        ce = 1;
        a = 15'd16;
        b = 11'd15;
        #50;

        // Fine simulazione
        $stop;
    end

    // Monitor per vedere i valori
    initial begin
        $monitor("t=%0t | ce=%b | a=%d | b=%d | p=%d", $time, ce, a, b, p);
    end

endmodule
