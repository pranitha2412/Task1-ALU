`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 08:40:02 PM
// Design Name: 
// Module Name: alu_project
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


module alu_project (
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic [2:0] op,

    output logic [7:0] result,
    output logic       zero,
    output logic       carry,
    output logic       overflow,
    output logic       negative
);

logic [8:0] temp;

always_comb begin

    result   = 8'd0;
    carry    = 1'b0;
    overflow = 1'b0;

    case(op)

        // ADD
        3'b000: begin
            temp     = a + b;
            result   = temp[7:0];
            carry    = temp[8];

            overflow =
                (~a[7] & ~b[7] & result[7]) |
                ( a[7] &  b[7] & ~result[7]);
        end

        // SUB
        3'b001: begin
            temp     = a - b;
            result   = temp[7:0];
            carry    = temp[8];

            overflow =
                (~a[7] &  b[7] & result[7]) |
                ( a[7] & ~b[7] & ~result[7]);
        end

        // AND
        3'b010: result = a & b;

        // OR
        3'b011: result = a | b;

        // XOR
        3'b100: result = a ^ b;

        // SHIFT LEFT
        3'b101: begin
            result = a << 1;
            carry  = a[7];
        end

        // SHIFT RIGHT
        3'b110: begin
            result = a >> 1;
            carry  = a[0];
        end

        // COMPARE
        3'b111: begin
            result = (a == b) ? 8'd1 : 8'd0;
        end

        default: begin
            result = 8'd0;
        end
    endcase
end

assign zero     = (result == 8'd0);
assign negative = result[7];

endmodule
