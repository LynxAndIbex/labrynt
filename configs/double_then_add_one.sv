module double_then_add_one(
    input logic[7:0]    value_in,
    output wire[7:0]     value_out
);
    wire[7:0]   doubled;

    double first(
        .value_in(value_in),
        .value_out(doubled)
    );

    add_one second(
        .value_in(doubled),
        .value_out(value_out)
    );

endmodule