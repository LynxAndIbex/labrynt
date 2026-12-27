module comparator #(
    parameter int WIDTH=8
)(
    input   logic[WIDTH-1:0]    a,
    input   logic[WIDTH-1:0]    b,


    output  logic[WIDTH-1:0]    minimum,
    output  logic[WIDTH-1:0]    maximum
);
    always_comb begin
        if (a <= b)
            minimum = a;
            maximum = b;
        end
        else
            minimum = b;
            maximum = a;
        end
    end
endmodule
        