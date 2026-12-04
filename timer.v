//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input [1:0] en,               //Enables or Disables clock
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
    reg D1;
    reg D2;
    reg D3;
    reg D4;
    reg D5;
    reg D6;
    wire [5:0] data;
    wire stage1_c;
    wire stage2_c;
    wire stage3_c;
    wire stage4_c;
    wire stage5_c;
    wire reset_c;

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
    
    always @(posedge en) begin
        if (en == 2'b11) begin
            D1 <= ~stage1_q;
            D2 <= stage2_q ^ ~stage1_q;
            D3 <= stage3_q ^ (~stage1_q & ~stage2_q);
            D4 <= stage4_q ^ (~stage1_q & ~stage2_q & ~stage3_q);
            D5 <= stage5_q ^ (~stage1_q & ~stage2_q & ~stage3_q & ~stage4_q);
            D6 <= stage6_q ^ (~stage1_q & ~stage2_q & ~stage3_q & ~stage4_q & ~stage5_q);
        end
        else begin
            D1 <= stage1_q;
            D2 <= stage2_q;
            D3 <= stage3_q;
            D4 <= stage4_q;
            D5 <= stage5_q;
            D6 <= stage6_q;
        end
        
    end
    
    mux m(
        .stop({D6, D5, D4, D3, D2, D1}),
        .tim(load_value),
        .Enable({1'b1, load}),
        .dout(data[5:0])
    );
    
    assign state[0] = stage1_q;
    assign state[1] = stage2_q;
    assign state[2] = stage3_q;
    assign state[3] = stage4_q;
    assign state[4] = stage5_q;
    assign state[5] = stage6_q;

endmodule