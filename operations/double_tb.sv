`timescale 1ns/1ps

module double_tb;
    logic [7:0] test_input;
    wire [7:0] test_output;

    double dut (
        .value_in(test_input),
        .value_out(test_output)
    );

    initial begin
        test_input = 8'd5;
        #1;

        if (test_output != 8'd10)
            $fatal(1, "Expected 10, got %0d", test_output);

        $display("PASS: 5 x 2 = %0d", test_output);
        $finish;
    end
endmodule