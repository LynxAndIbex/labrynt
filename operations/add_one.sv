module add_one(
    input   logic[7:0]  value_in,
    output  logic[7:0]  value_out

);

    assign value_out = value_in + 8'd1;
endmodule