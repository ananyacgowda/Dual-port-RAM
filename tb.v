`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.06.2025 19:09:54
// Design Name: 
// Module Name: tb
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



module tb();
    reg clk;
    reg [3:0] addr_a, addr_b;
    reg [31:0] data_a, data_b; // data_b is not used for writing in this test
    reg w_a, r_a, w_b, r_b;
    wire [31:0] data_out_a, data_out_b;
    integer i;

    // Instantiate DUT
    dual_port_ram dut (
        .data_a(data_a), .data_b(data_b),
        .clk(clk),
        .addr_a(addr_a), .addr_b(addr_b),
        .w_a(w_a), .r_a(r_a),
        .w_b(w_b), .r_b(r_b),
        .data_out_a(data_out_a), .data_out_b(data_out_b)
    );

    // Clock generation: 10 time units period
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        addr_a = 0; addr_b = 0;
        data_a = 0; data_b = 0;
        w_a = 0; r_a = 0;
        w_b = 0; r_b = 0;

        // STEP 1: Write initial data to Port A
        $display("STEP 1: Write via Port A");
        for(i = 0; i < 16; i = i + 1) begin
            @(posedge clk);
            addr_a = i;
            data_a = 32'hA000 + i; // Data pattern: A000, A001, A002, ...
            w_a = 1; r_a = 0;
        end
        @(posedge clk);
        w_a = 0;

        // STEP 2: Simultaneous Write via Port A and Read via Port B
        $display("\nSTEP 2: Simultaneous Write (Port A) and Read (Port B)");
        for(i = 0; i < 16; i = i + 1) begin
            @(posedge clk);
            addr_a = i;
            data_a = 32'hB000 + i; // New data to write
            w_a = 1; r_a = 0;

            addr_b = i;
            w_b = 0; r_b = 1;      // Read from same address

            #1 $display("Time=%0t | Port A WRITE Addr=%0d : Data = %h | Port B READ Addr=%0d : Data = %h",
                        $time, addr_a, data_a, addr_b, data_out_b);
        end
        @(posedge clk);
        w_a = 0; r_b = 0;

        $finish;
    end

endmodule
