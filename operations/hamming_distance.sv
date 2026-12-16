module hamming_distance(
    input   logic[7:0]  reference,
    input   logic[7:0]  candidate,
    output  wire[7:0]   distance
);

    wire[7:0]   differences;
    assign differences = reference^candidate;

    popcount counter (
        .value_in(differences),
        .value_out(distance)
    );

endmodule
    

    

