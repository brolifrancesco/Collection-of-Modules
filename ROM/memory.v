`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.11.2025 12:21:16
// Design Name: 
// Module Name: memory
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module memory(
/* synthesis syn_black_box black_box_pad_pin="clka,ena,addra[14:0],douta[15:0],clkb,enb,addrb[14:0],doutb[15:0]" */
  input clk,
  input en,
  input [14:0]addra,
  output [15:0]douta,

  input [14:0]addrb,
  output [15:0]doutb
  );
  blk_mem_gen_0 mem (
  .clka(clk),    // input wire clka
  .ena(en),      // input wire ena
  .addra(addra),  // input wire [14 : 0] addra
  .douta(douta),  // output wire [15 : 0] douta
  .clkb(clk),    // input wire clkb
  .enb(en),      // input wire enb
  .addrb(addrb),  // input wire [14 : 0] addrb
  .doutb(doutb)  // output wire [15 : 0] doutb
    );
endmodule
