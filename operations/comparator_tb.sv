module comparator_tb;

    parameter int WIDTH = 8;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic [WIDTH-1:0] minimum;
    logic [WIDTH-1:0] maximum;

    comparator #(
        .WIDTH(WIDTH)
    ) dut (
        .a(a),
        .b(b),
        .minimum(minimum),
        .maximum(maximum)
    );

    initial begin
        for (int i = 0; i < 2**WIDTH; i++)   begin
            for (int j = 0; j < 2**WIDTH, j++)   begin
                a = i;
                b = j;
                #1;
            end
        end
        $finish
    end



endmodule
