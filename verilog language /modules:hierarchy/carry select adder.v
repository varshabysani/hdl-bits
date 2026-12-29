module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire        carry;
    wire [15:0] sum_c0, sum_c1;

    add16 lo  (.a(a[15:0]),  .b(b[15:0]),  .cin(1'b0), .sum(sum[15:0]), .cout(carry));
    add16 hi0 (.a(a[31:16]), .b(b[31:16]), .cin(1'b0), .sum(sum_c0),    .cout());
    add16 hi1 (.a(a[31:16]), .b(b[31:16]), .cin(1'b1), .sum(sum_c1),    .cout());

    assign sum[31:16] = carry ? sum_c1 : sum_c0;
endmodule
