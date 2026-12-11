//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire stage1_q;
    wire stage2_q;
    wire stage3_q;
    wire stage4_q;
    wire stage5_q;
    wire stage6_q;
    wire D1;
    wire D2;
    wire D3;
    wire D4;
    wire D5;
    wire D6;
    wire [5:0] data;
    wire [5:0] mux_transfer;
    
    d_flip_flop d0 (
        .data(data[0]),
        .store(clk),
        .reset(reset_c),
        .Q(stage1_q)
    );
    
    d_flip_flop d1 (
        .data(data[1]),
        .store(clk),
        .reset(reset_c),
        .Q(stage2_q)
    );
    
    d_flip_flop d2 (
        .data(data[2]),
        .store(clk),
        .reset(reset_c),
        .Q(stage3_q)
    );
    
    d_flip_flop d3 (
        .data(data[3]),
        .store(clk),
        .reset(reset_c),
        .Q(stage4_q)
    );
    
    d_flip_flop d4 (
        .data(data[4]),
        .store(clk),
        .reset(reset_c),
        .Q(stage5_q)
    );
    
    d_flip_flop d5 (
        .data(data[5]),
        .store(clk),
        .reset(reset_c),
        .Q(stage6_q)
    );
    
        
    assign D1 = ~stage1_q;
    assign D2 = stage2_q ^ ~stage1_q;
    assign D3 = stage3_q ^ (~stage1_q & ~stage2_q);
    assign D4 = stage4_q ^ (~stage1_q & ~stage2_q & ~stage3_q);
    assign D5 = stage5_q ^ (~stage1_q & ~stage2_q & ~stage3_q & ~stage4_q);
    assign D6 = stage6_q ^ (~stage1_q & ~stage2_q & ~stage3_q & ~stage4_q & ~stage5_q);
    
    mux m1(
        .first({stage6_q, stage5_q, stage4_q, stage3_q, stage2_q, stage1_q}),
        .second({D6, D5, D4, D3, D2, D1}),
        .Enable({1'b0, en}),
        .dout(mux_transfer)
    );
    
    mux m2(
        .first(mux_transfer),
        .second(load_value),
        .Enable({1'b0, load}),
        .dout(data[5:0])
    );
    
    assign state[0] = stage1_q;
    assign state[1] = stage2_q;
    assign state[2] = stage3_q;
    assign state[3] = stage4_q;
    assign state[4] = stage5_q;
    assign state[5] = stage6_q;

endmodule