`timescale 1ns/1ps

module invert_bits_tb;
    logic[7:0]  expected;
    logic[7:0]  test_input;
    wire[7:0]   test_output;

    invert_bits dut(
        .value_in(test_input),
        .value_out(test_output)
    );

    initial begin
        repeat (100) begin
            test_input = $urandom_range(255);
            expected = ~test_input;
            #1;

            if(test_output !== expected)
                $fatal(1, "Fatal. Input %0d, Expected %0d, Returned %0d", test_input, expected, test_output);
        end
    $display("PASS: Passed 100 random I/O pairs");
    $finish;
    end
endmodule