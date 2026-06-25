`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 08:40:29 PM
// Design Name: 
// Module Name: alu_tb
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




module alu_tb;

logic [7:0] a;
logic [7:0] b;
logic [2:0] op;

logic [7:0] result;
logic zero;
logic carry;
logic overflow;
logic negative;

logic [7:0] expected;

integer i;

alu_project dut (
    .a(a),
    .b(b),
    .op(op),
    .result(result),
    .zero(zero),
    .carry(carry),
    .overflow(overflow),
    .negative(negative)
);

task automatic check_result;

begin

    case(op)
        3'b000: expected = a + b;
        3'b001: expected = a - b;
        3'b010: expected = a & b;
        3'b011: expected = a | b;
        3'b100: expected = a ^ b;
        3'b101: expected = a << 1;
        3'b110: expected = a >> 1;
        3'b111: expected = (a == b) ? 8'd1 : 8'd0;
        default: expected = 8'd0;
    endcase

    #1;

    if(result !== expected)
    begin
        $display("--------------------------------");
        $display("TEST FAILED");
        $display("a        = %h", a);
        $display("b        = %h", b);
        $display("op       = %b", op);
        $display("expected = %h", expected);
        $display("got      = %h", result);
        $display("--------------------------------");
        $finish;
    end

end

endtask

initial begin

    $display("================================");
    $display("ALU VERIFICATION STARTED");
    $display("================================");

    //------------------------------------------------
    // Directed Tests
    //------------------------------------------------

    a = 8'd10; b = 8'd5;  op = 3'b000; check_result(); // ADD
    a = 8'd20; b = 8'd5;  op = 3'b001; check_result(); // SUB
    a = 8'hAA; b = 8'h55; op = 3'b010; check_result(); // AND
    a = 8'hAA; b = 8'h55; op = 3'b011; check_result(); // OR
    a = 8'hF0; b = 8'h0F; op = 3'b100; check_result(); // XOR
    a = 8'h08; b = 0;     op = 3'b101; check_result(); // SHL
    a = 8'h08; b = 0;     op = 3'b110; check_result(); // SHR
    a = 8'd55; b = 8'd55; op = 3'b111; check_result(); // CMP

    //------------------------------------------------
    // Random Tests
    //------------------------------------------------

    for(i = 0; i < 1000; i++)
    begin
        a  = $urandom_range(0,255);
        b  = $urandom_range(0,255);
        op = $urandom_range(0,7);

        check_result();
    end

    $display("================================");
    $display("ALL TESTS PASSED");
    $display("Directed Tests : 8");
    $display("Random Tests   : 1000");
    $display("================================");

    $finish;

end

endmodule
