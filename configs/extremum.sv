module extremum(
    input   logic[7:0]  process_signature   [0:4],
    output  logic[7:0]  min_distance,
    output  logic[7:0]  max_distance,
    output  logic[7:0]  min_index,
    output  logic[7:0]  max_index
);

    wire[7:0]   distances[0:3];

    for (genvar i = 0; i<4; i++) begin: distance_pairs
        hamming_distance counter(
            .reference(process_signature[i]),
            .candidate(process_signature[i+1]),
            .distance(distances[i])
        );
    end
    always_comb begin
        min_distance = distances[0];
        max_distance = distances[0];
        min_index = 0;
        max_index = 0;
        for (int i = 0; i<4; i++)   begin
            if(distances[i] < min_distance) begin
                min_distance = distances[i];
                min_index = i;
            end
            if(distances[i] > max_distance) begin
                max_distance = distances[i];
                max_index = i;
            end
        end
    end
    
endmodule
            

