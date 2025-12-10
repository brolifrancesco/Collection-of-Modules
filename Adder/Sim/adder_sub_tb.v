`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.11.2025 10:47:53
// Design Name: 
// Module Name: adder_sub_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Testbench per c_addsub_0
// 
//////////////////////////////////////////////////////////////////////////////////

module adder_sub_tb;

    reg clk;
    reg ce;
    reg [47:0] A;
    reg [47:0] B;   
    wire [48:0] S;
    wire [48:0] S2;

    // Istanziazione IP
    c_addsub_0 IP_adder (
        .A(A),      
        .B(B),      
        .CLK(clk),  
        .CE(ce),    
        .S(S)       
    );
    
    add_sub_2dly #(
    .N (48),
    .init (1024)
    
    )
    add_sub_2dly (
    .A (A),
    .B (B),
    .S (S2),
    .clk (clk),
    .addsub(1'b0),
    .ce (ce)
    );

    // Generazione clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // clock con periodo di 10 ns
    end

    // Stimoli
    initial begin
        ce = 1;
        A = 48'h0f00000000000;
        B = 48'h0f00000000000;

        #50;   // aspetta qualche ciclo
        A = 48'd999999;
        B = 46'd123456;

        #50;
        $stop; // termina la simulazione
    end

endmodule
