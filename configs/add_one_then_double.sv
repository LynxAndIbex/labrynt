module add_one_then_double(
    input   logic[7:0]  value_in,
    output  wire[7:0]   value_out
);

    wire[7:0]   added;

    add_one first(
        .value_in(value_in),
        .value_out(added)
    );

    double second(
        .value_in(added),
        .value_out(value_out)
    );

endmodule