`timescale 1ns/1ps

module hamming_distance_tb;
    logic   [7:0]   test_reference;
    logic   [7:0]   test_candidate;
    logic   [7:0]   expected;
    wire    [7:0]   distance;

    hamming_distance dut(
        .reference(test_reference),
        .candidate(test_candidate),
        .distance(distance)
    );

    initial begin
        repeat (100) begin
            for(int i = 0; i < 8; i++)
                test_reference[i] = $urandom_range(0,1);
            for(int i = 0; i < 8; i++)
                test_candidate[i] = $urandom_range(0,1);
            expected = $countones(test_reference ^ test_candidate);
            #1;

            if(distance !== expected)
                $fatal(1, "Expected %0d, returned %0d", expected, distance);
    end
    $display("PASS: Passed randomized candidate and reference");
    $finish;
    end
endmodule
