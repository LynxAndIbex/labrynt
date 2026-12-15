module popcount(
    input   logic[7:0]  value_in,
    output  logic[7:0]  value_out
);

    always_comb begin
    value_out = 0;

    for(int i = 0; i < 8; i++)  begin
        if (value_in[i] == 1)
            value_out++;
    end
end
endmodule