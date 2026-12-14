`timescale 1ns/1ps

module double_then_add_one_tb;
    logic   [7:0]  expected;
    logic   [7:0]   test_input;
    logic   [7:0]   test_output;

    double_then_add_one dut (
        .value_in(test_input),
        .value_out(test_output)
    );

    initial begin
        repeat (100) begin
            test_input = $urandom_range(255,0);
            expected = (test_input << 1) + 8'd1;
            #1;
            
            if  (test_output !== expected)
                $fatal(1, "Initial input %0d, expected %0d, got %0d", test_input, expected, test_output);
        end
        $display("PASS: 100 random test inputs");
        $finish;
    end
endmodule