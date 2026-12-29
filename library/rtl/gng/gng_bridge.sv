// TV11 PS DDR -> JT GNG. All signals synchronous to clk (48 MHz).
// reset is a bus reset. Use enable=0 and wait for read_idle for a soft stop.
module gng_bridge(
    input wire clk, reset, enable,
    input wire [31:0] rom_base, rom_size,
    output reg [31:0] araddr, output wire [7:0] arlen,
    output wire [2:0] arsize, output wire [1:0] arburst,
    output wire arvalid, input wire arready,
    input wire [63:0] rdata, input wire [1:0] rresp,
    input wire rvalid, rlast, output wire rready,
    output wire running, read_idle, output reg [2:0] fault,

    input wire main_cs, snd_cs, LVBL,
    input wire [16:0] main_addr, input wire [14:0] snd_addr,
    input wire [12:0] char_addr, input wire [14:0] scr_addr,
    input wire [15:0] obj_addr,
    output wire [7:0] main_data, snd_data,
    output wire [15:0] char_data, obj_data,
    output wire [31:0] scr_data,
    output wire main_ok, snd_ok, char_ok, scr_ok, obj_ok,

    input wire [31:0] pad1, pad2, input wire service_pressed,
    output wire [5:0] joystick1, joystick2,
    output wire [3:0] coin, cab_1p, output wire service
);
    // TV11 split32 -> JT active-low {jump,fire,up,down,left,right}.
    function automatic [5:0] joy(input [31:0] p);
        joy = ~{p[1:0],p[4],p[5],p[6],p[7]};
    endfunction
    assign joystick1 = joy(pad1);
    assign joystick2 = joy(pad2);
    assign coin = {2'b11,~pad2[2],~pad1[2]};
    assign cab_1p = {2'b11,~pad2[3],~pad1[3]};
    assign service = !service_pressed;

    localparam [18:0] CHARS=19'h14000, SOUND=19'h18000,
                      TILES=19'h20000, SPRITES=19'h40000, END_ROM=19'h60000;
    localparam [2:0] OFF=0, ADDRESS=1, RESPONSE=2, COPY=3, PLAY=4, ERROR=5;
    reg [2:0] state;
    reg [31:0] base;
    reg [18:0] pos;
    reg [63:0] shift, line;
    reg [13:0] tag;
    reg loaded, cancelled, valid;

    assign arlen = 0;
    assign arsize = 3;
    assign arburst = 1;
    assign arvalid = state==ADDRESS;
    assign rready = state==RESPONSE;
    assign read_idle = !arvalid && !rready;
    assign running = enable && loaded && !cancelled && fault==0 && !reset;
    assign main_ok = running && main_cs && valid && tag==main_addr[16:3];
    assign main_data = line[main_addr[2:0]*8 +: 8];

    // Consume one native word per cycle. All regions and AXI beats are aligned.
    wire in_char = pos < SOUND;
    wire in_snd = pos >= SOUND && pos < TILES;
    wire in_scr = pos >= TILES && pos < SPRITES;
    wire [3:0] step = in_snd ? 4'd1 : in_scr ? 4'd4 : 4'd2;
    wire [18:0] next_pos = pos + {15'd0,step};
    wire copy = state==COPY && enable;
    // JTFRAME gfx_sort hvvvvxx rotates byte address bits [6:2] left.
    wire [15:0] obj_wr = {pos[16:7],pos[5:2],pos[6],pos[1]};

    gng_bank #(13,16) chars(clk,copy && in_char,pos[13:1],shift[15:0],
        running && LVBL,char_addr,char_data,char_ok);
    gng_bank #(15,8) sound(clk,copy && in_snd,pos[14:0],shift[7:0],
        running && snd_cs,snd_addr,snd_data,snd_ok);
    gng_bank #(15,32) tiles(clk,copy && in_scr,pos[16:2],shift[31:0],
        running && LVBL,scr_addr,scr_data,scr_ok);
    gng_bank #(16,16) sprites(clk,copy && pos>=SPRITES,obj_wr,shift[15:0],
        running,obj_addr,obj_data,obj_ok);

    always @(posedge clk) begin
        if (reset) begin
            state <= OFF;
            loaded <= 0;
            cancelled <= 0;
            valid <= 0;
            fault <= 0;
            araddr <= 0;
            pos <= 0;
        end else if (!enable && read_idle) begin
            state <= OFF;
            loaded <= 0;
            cancelled <= 0;
            valid <= 0;
            fault <= 0;
        end else begin
            // An AR offered to the bus cannot be withdrawn. Discard its
            // response even if enable rises again before RLAST.
            if (!enable) cancelled <= 1;
            case (state)
                OFF: begin
                    loaded <= 0;
                    cancelled <= 0;
                    valid <= 0;
                    if (rom_size!=32'h60000 || rom_base[2:0]!=0 ||
                        rom_base>32'hfffa0000) begin
                        fault <= 1;
                        state <= ERROR;
                    end else begin
                        base <= rom_base;
                        pos <= CHARS;
                        araddr <= rom_base + {13'd0,CHARS};
                        state <= ADDRESS;
                    end
                end
                ADDRESS: if (arready) state <= RESPONSE;
                RESPONSE: if (rvalid) begin
                    if (!rlast) begin
                        fault <= 2;
                        loaded <= 0;
                    end else if (fault!=0 || rresp!=0) begin
                        fault <= 2;
                        loaded <= 0;
                        state <= ERROR;
                    end else if (!enable || cancelled) begin
                        state <= OFF;
                        loaded <= 0;
                    end else if (loaded) begin
                        line <= rdata;
                        valid <= 1;
                        state <= PLAY;
                    end else begin
                        shift <= rdata;
                        state <= COPY;
                    end
                end
                COPY: begin
                    pos <= next_pos;
                    shift <= shift >> {step,3'b000};
                    if (next_pos==END_ROM) begin
                        loaded <= 1;
                        state <= PLAY;
                    end else if (next_pos[2:0]==0) begin
                        araddr <= base + {13'd0,next_pos};
                        state <= ADDRESS;
                    end
                end
                PLAY: if (main_cs && !main_ok) begin
                    if (main_addr>=17'h14000) begin
                        fault <= 3;
                        loaded <= 0;
                        state <= ERROR;
                    end else begin
                        araddr <= base + {15'd0,main_addr[16:3],3'b000};
                        tag <= main_addr[16:3];
                        valid <= 0;
                        state <= ADDRESS;
                    end
                end
                ERROR: state <= ERROR;
                default: state <= OFF;
            endcase
        end
    end
endmodule

// No RAM reset. A response is qualified by both CS and the sampled address.
module gng_bank #(parameter AW=13, DW=16)(
    input wire clk, we, input wire [AW-1:0] wa, input wire [DW-1:0] wd,
    input wire cs, input wire [AW-1:0] addr,
    output reg [DW-1:0] data, output wire ok
);
    (* ram_style="block" *) reg [DW-1:0] mem[0:(1<<AW)-1];
    reg [AW-1:0] rd_addr;
    reg rd;
    always @(posedge clk) begin
        if (we) mem[wa] <= wd;
        data <= mem[addr];
        rd_addr <= addr;
        rd <= cs;
    end
    assign ok = cs && rd && rd_addr==addr;
endmodule
