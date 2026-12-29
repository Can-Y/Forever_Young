// Registered launch points in the 64 MHz domain. The AXI guard and HP1
// converter live outside this bridge. HALT never withdraws an AR offer.
module lynx_tv11(
    input wire clk,reset,host_hold,rom_loaded,capture_enable,invalidate,
    input wire [31:0] rom_base,input wire [23:0] rom_mask,input wire [1:0] cart_mode,
    input wire [15:0] buttons,
    output wire wram_ready,cache_idle,cache_fault,invalidate_ready,
    output reg [31:0] araddr,output reg arvalid,input wire arready,
    input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
    output wire [23:0] axis_data,output wire axis_valid,axis_user,axis_last,input wire axis_ready,
    input wire nv_quiescent,nv_req_valid,nv_req_write,nv_resp_ready,nv_save_committed,
    input wire [14:0] nv_req_addr,input wire [7:0] nv_req_data,
    output wire nv_req_ready,nv_resp_valid,nv_dirty,output wire [7:0] nv_resp_data,
    output wire [15:0] audio_l,audio_r
);
    assign {nv_resp_valid,nv_dirty,nv_resp_data}=0;
    wire [31:0] a;
    wire a_valid, r_ready, idle, run;
    reg pending;
    reg [63:0] word;
    reg [1:0] resp;
    reg last;
    assign rready=!pending && r_ready;
    assign cache_idle=idle && !pending && !arvalid;
    assign invalidate_ready=cache_idle;
    assign wram_ready=!reset;
    always @(posedge clk) begin
        if(reset) begin arvalid<=0; pending<=0; araddr<=0; word<=0; resp<=0; last<=0; end
        else begin
            if(arvalid && arready) arvalid<=0;
            if(a_valid && !arvalid) begin araddr<=a; arvalid<=1; end
            if(pending && r_ready) pending<=0;
            if(rvalid && rready) begin pending<=1; word<=rdata; resp<=rresp; last<=rlast; end
        end
    end

    // Fractional 60 Hz requests with independent backpressure. Two slots
    // break the FIFO ready path and hold all three AXIS fields together.
    reg [25:0] phase;
    reg present;
    reg [25:0] fifo [0:1];
    reg rd,wr;
    reg [1:0] used;
    wire [23:0] pixels;
    wire valid,sof,eol;
    wire space=used!=2;
    wire push=valid && space;
    wire pop=axis_valid && axis_ready;
    assign axis_valid=used!=0 && capture_enable && !host_hold;
    assign {axis_user,axis_last,axis_data}=fifo[rd];
    always @(posedge clk) begin
        present<=0;
        if(reset || host_hold || !capture_enable) begin
            used<=0; rd<=0; wr<=0; phase<=0;
        end else begin
            if(phase>=63999940) begin phase<=phase-63999940; present<=1; end
            else phase<=phase+60;
            if(push) begin fifo[wr]<={sof,eol,pixels}; wr<=!wr; end
            if(pop) rd<=!rd;
            if(push!=pop) used<=push ? used+1'b1 : used-1'b1;
        end
    end
    // BIOS/config come from the registered mailbox endpoint. Move the USB
    // shoulder level into bit 9. Guide is consumed only by the PS.
    wire [31:0] pad={22'd0,buttons[8],1'b0,buttons[7:0]};
    lynx_core core(.clk(clk),.reset(reset),.host_hold(host_hold || !rom_loaded),
        .configured(1'b1),.invalidate(invalidate),.rom_base(rom_base),.rom_mask(rom_mask),
        .cfg_begin(nv_req_valid && !nv_req_write && nv_quiescent),.cfg(nv_req_data),
        .bios_wr(nv_req_valid && nv_req_write && nv_quiescent),.bios_wraddr(nv_req_addr[8:0]),
        .bios_wrdata(nv_req_data),.loaded(nv_req_ready),.run(run),.idle(idle),.fault(cache_fault),
        .araddr(a),.arvalid(a_valid),.arready(!arvalid),.rdata(word),.rresp(resp),
        .rlast(last),.rvalid(pending),.rready(r_ready),.buttons(pad),.present(present),
        .axis_ready(space),.axis_data(pixels),.axis_valid(valid),.axis_user(sof),.axis_last(eol),
        .audio_l(audio_l),.audio_r(audio_r),.sample_ce());
endmodule
