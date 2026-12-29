module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire [31:0] b_x = b ^ {32{sub}};
    wire carry;

    add16 lo (.a(a[15:0]),  .b(b_x[15:0]),  .cin(sub),   .sum(sum[15:0]),  .cout(carry));
    add16 hi (.a(a[31:16]), .b(b_x[31:16]), .cin(carry), .sum(sum[31:16]), .cout());
endmodule
