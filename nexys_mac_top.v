//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2026 21:05:11
// Design Name: 
// Module Name: nexys_mac_top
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

module nexys_mac_top (
    input wire clk,
    input wire rst,
    input wire clr_acc,
    input wire btn_step,
    input wire [7:0] A,
    input wire [7:0] B,
    output reg [23:0] acc_out
);

    wire [15:0] mult_out;

    // Approximate multiplier
    approx_multiplier_8bit mult_inst (
        .A(A),
        .B(B),
        .P(mult_out)
    );

    // Button synchronizer and debouncer
    reg btn_meta;
    reg btn_sync;
    reg btn_stable;

    reg [19:0] debounce_count;
    reg step_pulse;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            btn_meta       <= 0;
            btn_sync       <= 0;
            btn_stable     <= 0;
            debounce_count <= 0;
            step_pulse     <= 0;
        end
        else begin
            btn_meta <= btn_step;
            btn_sync <= btn_meta;
            step_pulse <= 0;

            if (btn_sync != btn_stable) begin
                if (debounce_count == 20'd999999) begin
                    debounce_count <= 0;
                    btn_stable <= btn_sync;

                    // One pulse when button is pressed
                    if (btn_sync && !btn_stable)
                        step_pulse <= 1;
                end
                else begin
                    debounce_count <= debounce_count + 1'b1;
                end
            end
            else begin
                debounce_count <= 0;
            end
        end
    end

    // MAC accumulator
    always @(posedge clk or posedge rst) begin
        if (rst)
            acc_out <= 24'd0;
        else if (clr_acc)
            acc_out <= 24'd0;
        else if (step_pulse)
            acc_out <= acc_out + {8'd0, mult_out};
    end

endmodule
