`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
// Native 160x152 RGB444 to 640x480 RGB888, 3x nearest neighbour with borders.
// Ping-pong lines. An overrun is sticky and invalidates the frame.
module ngp_axis(
    input wire clk,reset,ce,ha,va,
    input wire [11:0] rgb,
    output reg [23:0] video_data,
    output reg video_valid,video_sof,video_eol,
    input wire video_ready,
    output reg video_fault
);
    reg [11:0] pixels[0:511];
    reg [1:0] full;
    reg prev_va,armed,emit,pending;
    reg [7:0] x,y,src;
    reg [9:0] ox;
    reg [8:0] oy;
    reg [1:0] phase,rep;
    reg bank;
    wire border = oy<12 || oy>=468;
    wire [11:0] pixel=pixels[{bank,src}];
    wire take=!video_valid || video_ready;
    always @(posedge clk) begin
        if(reset) begin
            prev_va<=0; armed<=0; emit<=0; pending<=0; full<=0;
            x<=0; y<=0; ox<=0; oy<=0; src<=0; phase<=0; rep<=0; bank<=0;
            video_valid<=0; video_fault<=0; video_sof<=0; video_eol<=0;
        end else begin
            if(take) video_valid<=0;
            if(ce) begin
                prev_va<=va;
                if(prev_va && !va) begin
                    if(armed && (y!=152 || x!=0 || pending)) video_fault<=1;
                    armed<=1; pending<=1; y<=0;
                end
                if(va && pending) video_fault<=1;
                if(armed && va && ha) begin
                    if(x>=160 || y>=152 || full[y[0]]) video_fault<=1;
                    else begin
                        pixels[{y[0],x}]<=rgb;
                        x<=x+1'b1;
                    end
                end else if(x!=0) begin
                    if(x!=160) video_fault<=1;
                    full[y[0]]<=1; x<=0; y<=y+1'b1;
                end
            end
            // The final source line is still buffered at the falling VA edge.
            // Finish it and the bottom border before starting the next frame.
            if(pending && !emit && take) begin
                emit<=1; pending<=0; bank<=0;
            end
            if(emit && take && (border || full[bank]) && !video_fault) begin
                video_valid<=1;
                video_sof<=ox==0 && oy==0;
                video_eol<=ox==639;
                video_data<=border || ox<80 || ox>=560 ? 24'd0 :
                    {{2{pixel[11:8]}},{2{pixel[7:4]}},{2{pixel[3:0]}}};
                if(ox>=80 && ox<560) begin
                    phase<=phase==2 ? 0 : phase+1'b1;
                    if(phase==2) src<=src+1'b1;
                end
                if(ox==639) begin
                    ox<=0; src<=0; phase<=0;
                    if(!border) begin
                        if(rep==2) begin full[bank]<=0; bank<=!bank; rep<=0; end
                        else rep<=rep+1'b1;
                    end
                    if(oy==479) begin oy<=0; emit<=0; end
                    else oy<=oy+1'b1;
                end else ox<=ox+1'b1;
            end
        end
    end
endmodule
