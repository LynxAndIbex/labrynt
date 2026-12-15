module invert_bits(
    input   logic[7:0]  value_in,
    output  logic[7:0]  value_out
);

    assign value_out = ~value_in;
endmodule