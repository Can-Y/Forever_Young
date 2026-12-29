// Capture complete 256-pixel lines. Each pair of pixels gives five output
// samples, each line is shown twice. Top and bottom are 16 black rows.
module gng_video(
    input wire clk,reset,ce,ha,va, input wire [11:0] rgb,
    output wire [23:0] data, output reg valid,sof,eol, input wire ready,
    output reg fault
);
    reg [11:0] ram[0:511];
    reg [11:0] pixel;
    reg [1:0] full;
    reg [8:0] x,oy;
    reg [7:0] y,src;
    reg [9:0] ox;
    reg [2:0] frac;
    reg prev_va,armed,emit,pending;
    wire border=oy<16 || oy>=464;
    wire send=emit && (border || full[oy[1]]) && (!valid || ready);
    assign data={{2{pixel[11:8]}},{2{pixel[7:4]}},{2{pixel[3:0]}}};

    always @(posedge clk) begin
        if (ce && armed && va && ha && !x[8] && !full[y[0]])
            ram[{y[0],x[7:0]}]<=rgb;
        if (send) pixel<=border ? 12'd0 : ram[{oy[1],src}];
        if (reset) begin
            prev_va<=0; armed<=0; emit<=0; valid<=0; fault<=0; pending<=0;
            full<=0; x<=0; y<=0; ox<=0; oy<=0; src<=0; frac<=0;
            sof<=0; eol<=0;
        end else if (!fault) begin
            if (valid && ready) valid<=0;
            if (ce) begin
                prev_va<=va;
                if (prev_va && !va) begin
                    // GNG drops both blanks on the same pixel at line 224.
                    if (armed && x==256 && y==223) full[y[0]]<=1;
                    else if (armed && (x!=0 || y!=224)) fault<=1;
                    if (pending) fault<=1;
                    armed<=1; pending<=1; y<=0; x<=0;
                end
                if (armed && va) begin
                    if (ha) begin
                        if (x[8] || y>=224 || full[y[0]]) fault<=1;
                        x<=x+1'b1;
                    end else if (x!=0) begin
                        if (x!=256) fault<=1;
                        full[y[0]]<=1; y<=y+1'b1; x<=0;
                    end
                end
            end
            if (!emit && pending) begin
                pending<=0; emit<=1; oy<=0;
            end
            if (send) begin
                valid<=1; sof<=ox==0 && oy==0; eol<=ox==639;
                if (ox==639) begin
                    ox<=0; frac<=0; src<=0;
                    if (!border && oy[0]) full[oy[1]]<=0;
                    if (oy==479) emit<=0;
                    else oy<=oy+1'b1;
                end else begin
                    ox<=ox+1'b1;
                    frac<=frac>=3 ? frac-3'd3 : frac+3'd2;
                    if (frac>=3) src<=src+1'b1;
                end
            end
        end
    end
endmodule
