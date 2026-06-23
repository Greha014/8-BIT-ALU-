`timescale 1ns / 1ps

module alu_tb;

reg  [7:0] A;
reg  [7:0] B;
reg  [2:0] sel;

wire [7:0] Y;
wire carry;

alu_8bit DUT(
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y),
    .carry(carry)
);

initial begin

    $display("========== 8-BIT ALU TEST ==========");

    // ADDITION
    A = 8'd20;
    B = 8'd10;
    sel = 3'b000;
    #10;

    // SUBTRACTION
    A = 8'd20;
    B = 8'd10;
    sel = 3'b001;
    #10;

    // AND
    A = 8'b10101010;
    B = 8'b11001100;
    sel = 3'b010;
    #10;

    // OR
    sel = 3'b011;
    #10;

    // XOR
    sel = 3'b100;
    #10;

    // NOT
    sel = 3'b101;
    #10;

    // LEFT SHIFT
    A = 8'd15;
    B = 8'd0;
    sel = 3'b110;
    #10;

    // RIGHT SHIFT
    sel = 3'b111;
    #10;

    $display("========== TEST COMPLETED ==========");
    $finish;

end

initial begin
    $monitor("Time=%0t | A=%b | B=%b | SEL=%b | Y=%b | Carry=%b",
              $time, A, B, sel, Y, carry);
end

endmodule