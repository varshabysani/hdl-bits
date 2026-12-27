module top_module( 
    input wire [31:0] in,
    output wire [31:0] out );

    assign out[31:24] = in[7:0];     // D
    assign out[23:16] = in[15:8];    // C
    assign out[15:8]  = in[23:16];   // B
    assign out[7:0]   = in[31:24];   // A

endmodule
