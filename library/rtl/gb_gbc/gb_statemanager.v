// TV24 Game Boy save/rewind arbiter. Preserve the positional base-address
// parameters, original priority and slot stride (65536 dwords).
module gb_statemanager #(
    parameter [31:0] Softmap_SaveState_ADDR=58720256, Softmap_Rewind_ADDR=33554432
)(
    input clk, reset, rewind_on, rewind_active,
    input [1:0] savestate_number, input save, load,
    output reg sleep_rewind, input vsync,
    output reg request_savestate, request_loadstate,
    output reg [31:0] request_address, input request_busy
);
    initial begin sleep_rewind=0; request_savestate=0; request_loadstate=0; end
    reg prev_save=0, prev_load=0, prev_vsync;
    reg save_pending=0, load_pending=0, rewind_enabled=0, rewind_next=0;
    reg [23:0] capture_timer=0;
    reg [22:0] rewind_timer=0;
    reg [7:0] used=0;
    reg [6:0] slot=0;
    reg [1:0] syncs=0;
    wire [31:0] user_addr=Softmap_SaveState_ADDR+{14'b0,savestate_number,16'b0};
    wire [31:0] rewind_addr=Softmap_Rewind_ADDR+{9'b0,slot,16'b0};
    always @(posedge clk) begin
        request_savestate<=0;
        request_loadstate<=0;
        rewind_next<=0;
        prev_vsync<=vsync;
        prev_save<=save;
        prev_load<=load;
        if(save && !prev_save) save_pending<=1;
        if(load && !prev_load) load_pending<=1;
        if(!rewind_on || reset) rewind_enabled<=0;
        if(!rewind_active) rewind_timer<=0;
        else if(rewind_timer<5000000) rewind_timer<=rewind_timer+1'b1;
        if(rewind_active) capture_timer<=0;
        else if(capture_timer<10000000) capture_timer<=capture_timer+1'b1;
        if(syncs<2 && vsync && !prev_vsync) syncs<=syncs+1'b1;
        sleep_rewind<=syncs==2 && rewind_active;

        if(!reset && !request_busy) begin
            if(save_pending) begin
                request_address<=user_addr;
                request_savestate<=1;
                save_pending<=0;
            end else if(load_pending) begin
                request_address<=user_addr;
                request_loadstate<=1;
                load_pending<=0;
            end else if(!rewind_enabled && rewind_on) begin
                request_address<=Softmap_Rewind_ADDR;
                request_savestate<=1;
                rewind_enabled<=1;
                capture_timer<=0;
                used<=1;
                slot<=1;
            end else if(rewind_enabled && capture_timer==10000000) begin
                request_address<=rewind_addr;
                request_savestate<=1;
                capture_timer<=0;
                if(used<128) used<=used+1'b1;
                slot<=slot+1'b1;
            end else if(rewind_enabled && rewind_timer==5000000) begin
                if(used>1) begin
                    used<=used-1'b1;
                    slot<=slot-1'b1;
                    rewind_next<=1;
                end
                rewind_timer<=0;
            end else if(rewind_next) begin
                request_address<=rewind_addr;
                request_loadstate<=1;
                syncs<=0;
            end
        end
    end
endmodule
