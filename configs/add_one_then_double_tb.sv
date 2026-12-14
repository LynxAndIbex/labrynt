`timescale 1ns/1ps

module add_one_then_double_tb;
    logic   [7:0]   expected;
    logic   [7:0]   test_input;
    wire   [7:0]   test_output;

    add_one_then_double dut(
        .value_in(test_input),
        .value_out(test_output)
    );

    initial begin
        repeat (100) begin
            test_input = $urandom_range(255);
            expected = (test_input + 8'd1) << 1;
            #1;

            if(test_output !== expected)
                $fatal(1, "Initial input %0d, expected %0d, returned %0d", test_input, expected, test_output);
        end
        $display("PASS: Passed 100 random inputs");
        $finish;
    end
endmodule