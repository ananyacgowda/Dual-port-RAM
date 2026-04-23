`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.06.2025 19:07:27
// Design Name: 
// Module Name: dual_port_ram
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


module dual_port_ram (
    input [31:0] data_a, data_b,    // Data inputs for Port A and B
    input clk,
    input [3:0] addr_a, addr_b,     // 4-bit addresses (16 locations)
    input w_a, r_a,                 // Write/Read enable for Port A
    input w_b, r_b,                 // Write/Read enable for Port B
    output reg [31:0] data_out_a,   // Data outputs for Port A and B
    output reg [31:0] data_out_b
);

    // Memory: 16 locations, each 32-bit wide
    reg [31:0] spmem [0:15];

    always @(posedge clk) begin
        // Port A operations
        if (w_a)
            spmem[addr_a] <= data_a;  // Write
        if (r_a)
            data_out_a <= spmem[addr_a]; // Read
        else
            data_out_a <= 32'd0; // Zero when not reading

        // Port B operations
        if (w_b)
            spmem[addr_b] <= data_b;  // Write
        if (r_b)
            data_out_b <= spmem[addr_b]; // Read
        else
            data_out_b <= 32'd0; // Zero when not reading
    end

endmodule
