// Two signed FM and two unsigned PSG channels. Average 1000 clocks
// per 48 kHz sample, then remove the PSG DC offset with a slow IIR.
module gng_audio(
    input wire clk, reset, input wire signed [15:0] fm0,fm1,
    input wire [9:0] psg0,psg1, output reg signed [15:0] pcm
);
    wire signed [17:0] mix = fm0 + fm1 + $signed({1'b0,psg0,5'd0}) +
        $signed({1'b0,psg1,5'd0});
    reg [9:0] count;
    reg signed [27:0] acc;
    reg signed [26:0] dc;
    wire signed [27:0] total=acc+mix;
    wire signed [26:0] avg=total[27:1];
    wire signed [27:0] ac=avg-dc;
    always @(posedge clk) begin
        if (reset) begin count<=0; acc<=0; dc<=0; pcm<=0; end
        else if (count==999) begin
            count<=0; acc<=0;
            dc<=dc+(ac>>>9);
            if (ac>28'sd33553408) pcm<=16'sh7fff;
            else if (ac< -28'sd33554432) pcm<=16'sh8000;
            else pcm<=ac[25:10];
        end else begin
            count<=count+1'b1; acc<=total;
        end
    end
endmodule
