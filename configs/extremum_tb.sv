`timescale 1ns/1ps

module extremum_tb;
    logic[7:0]  test_signatures [0:4];
    wire[7:0]  min_distance;
    wire[7:0]  max_distance;
    wire[7:0]  min_index;
    wire[7:0]  max_index;

    extremum dut(
        .process_signature(test_signatures),
        .min_distance(min_distance),
        .max_distance(max_distance),
        .min_index(min_index),
        .max_index(max_index)
    );

    initial begin
        test_signatures[0] = 8'd0;//$urandom_range(255,0)
        test_signatures[1] = 8'd1;//$urandom_range(255,0)
        test_signatures[2] = 8'd3;//$urandom_range(255,0)
        test_signatures[3] = 8'd252;//$urandom_range(255,0)
        test_signatures[4] = 8'd252;//$urandom_range(255, 0)
        #1;

    if(min_distance !== 8'd0)
        $fatal(1, "Expected 0, returned %0d", min_distance);
    if(min_index !== 8'd3)
        $fatal(1, "Expected 3, returned %0d", min_index);
    if(max_distance !== 8'd8)
        $fatal(1, "Expected 8, returned %0d", max_distance);
    if(max_index !== 8'd2)
        $fatal(1, "Expected 2, returned %0d", max_index);
    
    $display("PASS: Passed all 4 expected operations with %0d at %0d, and %0d at %0d", min_distance, min_index, max_distance, max_index);
    $finish;
    end
endmodule