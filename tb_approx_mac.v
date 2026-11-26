//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2026 21:07:03
// Design Name: 
// Module Name: tb_approx_mac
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

`timescale 1ns /1ps

module tb_approx_mac;

    reg clk;
    reg rst;
    reg clr_acc;
    reg [7:0] A, B;

    wire [23:0] acc_out;

    approx_mac uut (
        .clk(clk),
        .rst(rst),
        .clr_acc(clr_acc),
        .A(A),
        .B(B),
        .acc_out(acc_out)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        clr_acc = 0;
        A = 0;
        B = 0;

        repeat (2) @(negedge clk);
        rst = 0;
         A = 8'd1;
        B = 8'd1;
        @(posedge clk);
        #1 $display("Test 1: ACC = %b", acc_out);


        // Test 1
        A = 8'd10;
        B = 8'd5;
        @(posedge clk);
        #1 $display("Test 1: ACC = %b", acc_out);

        // Test 2
        @(negedge clk);
        A = 8'd12;
        B = 8'd8;
        @(posedge clk);
        #1 $display("Test 2: ACC = %b", acc_out);

        // Test 3
        @(negedge clk);
        A = 8'd25;
        B = 8'd15;
        @(posedge clk);
        #1 $display("Test 3: ACC = %b", acc_out);

        // Test 4
        @(negedge clk);
        A = 8'd128;
        B = 8'd64;
        @(posedge clk);
        #1 $display("Test 4: ACC = %b", acc_out);

        // Clear accumulator
        @(negedge clk);
        clr_acc = 1;
        @(posedge clk);
        #1 $display("After clear: ACC = %b", acc_out);

        @(negedge clk);
        clr_acc = 0;

        #20;
        $finish;

    end

endmodule
