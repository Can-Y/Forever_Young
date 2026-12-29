`timescale 1ns/1ps
// Experimental v1 GBA endpoint, synchronous to the GBA/AXI 100 MHz clock.
// Commands and responses use the destination side of dfx_async_mailbox.
// RESET is permitted only after the core, AXI and mailbox are safely drained.
module gba_mailbox_control_flash(
 input wire clk,reset,
 input wire cmd_valid,output wire cmd_ready,input wire [15:0] cmd_seq,
 input wire [7:0] cmd_opcode,input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output reg rsp_valid,input wire rsp_ready,output reg [15:0] rsp_seq,output reg [7:0] rsp_code,output reg [31:0] rsp_data,
 output reg gb_on,pause_req,output reg [9:0] buttons,
 output reg cart_sram,output wire sram_dirty,input wire sram_write,input wire eeprom_write,input wire flash_write,
 input wire bus_req,bus_rnw,input wire [25:0] sram_word_addr,output reg [1:0] save_kind,output wire flash_1m,
 output reg [31:0] rom_base,rom_window,rom_bytes,data_base,data_window,
 output reg [11:0] bios_addr,output reg [31:0] bios_data,output reg bios_wr,
 input wire quiesced,memory_fault,video_fault
);
 localparam [7:0] OK=0,ERR_PARAM=1,ERR_STATE=2,ERR_UNSUPPORTED=3,ERR_FAULT=4;
 localparam [1:0] IDLE=0,BIOS_COMMIT=1,WAIT_PAUSE=2;
 reg [1:0] state;reg rom_base_set,rom_size_set,rom_bytes_set,data_base_set,data_size_set;
 reg loading,loaded,bios_loading,bios_ready,cart_kind_set,save_size_set;wire sram_range_fault;reg [17:0] save_bytes;reg [12:0] bios_next;
 wire [2:0] save_events={flash_write,eeprom_write,sram_write};
 wire guard_cfg,guard_ok,guard_commit,guard_commit_ok,guard_configured;
 wire [1:0] guard_kind=(cmd_opcode==8'h18)?cmd_data[1:0]:save_kind;
 wire [17:0] guard_size=(cmd_opcode==8'h18)?18'd0:cmd_data[17:0];
 assign guard_cfg=cmd_valid && cmd_ready && cmd_strb==4'hf && cmd_addr==0 && !gb_on && !loading && !bios_loading && !sram_dirty &&
                  ((cmd_opcode==8'h18 && cmd_data==0) || (cmd_opcode==8'h19 && cart_kind_set && save_kind!=0 && cmd_data[31:18]==0));
 assign guard_commit=cmd_valid && cmd_ready && cmd_strb==4'hf && cmd_opcode==8'h1a && cmd_addr==0 && gb_on && pause_req && quiesced && !memory_fault && !video_fault && save_kind!=0;
 assign flash_1m=(save_kind==3 && save_bytes==18'd131072);
 gba_save_guard saveguard(.clk(clk),.reset(reset),.configure(guard_cfg),.core_stopped(!gb_on),.kind_in(guard_kind),.size_in(guard_size),
  .commit(guard_commit),.quiesced(quiesced),.bus_req(bus_req),.bus_rnw(bus_rnw),.word_addr(sram_word_addr),.events(save_events),
  .configured(guard_configured),.dirty(sram_dirty),.fault(sram_range_fault),.config_ok(guard_ok),.commit_ok(guard_commit_ok));
 wire [32:0] rom_end={1'b0,rom_base}+{1'b0,rom_window};
 wire [32:0] data_end={1'b0,data_base}+{1'b0,data_window};
 wire windows_valid=rom_base_set && rom_size_set && rom_bytes_set && data_base_set && data_size_set && cart_kind_set && save_size_set && guard_configured && (save_kind==0 || save_bytes!=0) && rom_bytes<=rom_window && data_window>=32'h000c8000 &&
  !rom_end[32] && !data_end[32] && ((rom_end<={1'b0,data_base}) || (data_end<={1'b0,rom_base}));
 assign cmd_ready=!reset && !rsp_valid && state==IDLE;
 always @(posedge clk) begin
  if(reset)begin
   state<=IDLE;rsp_valid<=0;rsp_seq<=0;rsp_code<=0;rsp_data<=0;gb_on<=0;pause_req<=0;buttons<=0;cart_sram<=0;save_kind<=0;cart_kind_set<=0;save_size_set<=0;save_bytes<=0;
   rom_base<=0;rom_window<=0;rom_bytes<=0;data_base<=0;data_window<=0;bios_addr<=0;bios_data<=0;bios_wr<=0;
   rom_base_set<=0;rom_size_set<=0;rom_bytes_set<=0;data_base_set<=0;data_size_set<=0;loading<=0;loaded<=0;bios_loading<=0;bios_ready<=0;bios_next<=0;
  end else begin
   bios_wr<=0;
   if(rsp_valid && rsp_ready)rsp_valid<=0;
   case(state)
    BIOS_COMMIT:begin rsp_valid<=1;state<=IDLE;end
    WAIT_PAUSE:begin
     if(memory_fault||video_fault)begin rsp_code<=ERR_FAULT;rsp_valid<=1;state<=IDLE;end
     else if(quiesced)begin rsp_valid<=1;state<=IDLE;end
    end
    default: if(cmd_valid && cmd_ready)begin
     rsp_seq<=cmd_seq;rsp_code<=OK;rsp_data<=0;
     if(cmd_strb!=4'hf)begin rsp_code<=ERR_PARAM;rsp_valid<=1;end
     else case(cmd_opcode)
      8'h01:begin rsp_data<=32'h00010004;rsp_valid<=1;end // experimental v1.2
      8'h02:begin // window base; selector 0 ROM, 1 data
       if(gb_on || loading || bios_loading || sram_dirty)rsp_code<=ERR_STATE;
       else if(cmd_addr>1 || cmd_data[2:0]!=0)rsp_code<=ERR_PARAM;
       else if(cmd_addr==0)begin rom_base<=cmd_data;rom_base_set<=1;loaded<=0;end
       else begin data_base<=cmd_data;data_base_set<=1;loaded<=0;end
       rsp_valid<=1;
      end
      8'h03:begin // allocated physical window length
       if(gb_on || loading || bios_loading || sram_dirty)rsp_code<=ERR_STATE;
       else if(cmd_addr>1 || cmd_data<8 || cmd_data[2:0]!=0)rsp_code<=ERR_PARAM;
       else if(cmd_addr==0)begin rom_window<=cmd_data;rom_size_set<=1;loaded<=0;end
       else begin data_window<=cmd_data;data_size_set<=1;loaded<=0;end
       rsp_valid<=1;
      end
      8'h04:begin // PS begins externally loading the DDR windows
       if(gb_on || loading || bios_loading || sram_dirty || !windows_valid)rsp_code<=ERR_STATE;
       else begin loading<=1;loaded<=0;end
       rsp_valid<=1;
      end
      8'h06:begin // PS promises data writes and cache flush have completed
       if(gb_on || !loading)rsp_code<=ERR_STATE;
       else begin loading<=0;loaded<=1;end
       rsp_valid<=1;
      end
      8'h09:begin rsp_data<={sram_dirty,sram_range_fault,12'b0,save_bytes};rsp_valid<=1;end
      8'h0a:begin
       if(memory_fault||video_fault||sram_range_fault)rsp_code<=ERR_FAULT;
       else if(!loaded || !bios_ready || !windows_valid || loading || bios_loading)rsp_code<=ERR_STATE;
       else begin gb_on<=1;pause_req<=0;end
       rsp_valid<=1;
      end
      8'h10:begin // BIOS begin: strict 4096 sequential words
       if(gb_on || loading)rsp_code<=ERR_STATE;
       else begin bios_loading<=1;bios_ready<=0;bios_next<=0;end
       rsp_valid<=1;
      end
      8'h11:begin
       if(gb_on || !bios_loading)begin rsp_code<=ERR_STATE;rsp_valid<=1;end
       else if(bios_next>=4096 || cmd_addr!={17'b0,bios_next,2'b00})begin rsp_code<=ERR_PARAM;rsp_valid<=1;end
       else begin bios_addr<=bios_next[11:0];bios_data<=cmd_data;bios_wr<=1;bios_next<=bios_next+1'b1;state<=BIOS_COMMIT;end
      end
      8'h12:begin
       if(gb_on || !bios_loading || bios_next!=4096)rsp_code<=ERR_STATE;
       else begin bios_loading<=0;bios_ready<=1;end
       rsp_valid<=1;
      end
      8'h13:begin
       if(cmd_addr!=0 || cmd_data[31:10]!=0)rsp_code<=ERR_PARAM;else buttons<=cmd_data[9:0];
       rsp_valid<=1;
      end
      8'h14:begin // core-side pause; static-side drain remains separate
       if(!gb_on)begin rsp_code<=ERR_STATE;rsp_valid<=1;end
       else begin pause_req<=1;state<=WAIT_PAUSE;end
      end
      8'h15:begin rsp_data<={24'b0,video_fault,memory_fault,quiesced,pause_req,gb_on,bios_ready,loaded,loading};rsp_valid<=1;end
      8'h16:begin // STOP allowed only when local pause/bridge/video drained
       if(!gb_on || !pause_req || !quiesced || sram_dirty)rsp_code<=ERR_STATE;
       else begin gb_on<=0;pause_req<=0;end
       rsp_valid<=1;
      end
      8'h17:begin // exact ROM image length, independent of padded window
       if(gb_on || loading || bios_loading || sram_dirty)rsp_code<=ERR_STATE;
       else if(cmd_addr!=0 || cmd_data==0 || cmd_data>32'h02000000)rsp_code<=ERR_PARAM;
       else begin rom_bytes<=cmd_data;rom_bytes_set<=1;loaded<=0;end
       rsp_valid<=1;
      end
      8'h18:begin // 0 none, 1 SRAM, 2 EEPROM, 3 Flash
       if(gb_on || loading || bios_loading || sram_dirty || sram_range_fault)rsp_code<=ERR_STATE;
       else if(cmd_addr!=0)rsp_code<=ERR_PARAM;
       else if(cmd_data>3)rsp_code<=ERR_UNSUPPORTED;
       else if(cmd_data==0 && !guard_ok)rsp_code<=ERR_STATE;
       else begin save_kind<=cmd_data[1:0];cart_sram<=cmd_data==1 || cmd_data==3;cart_kind_set<=1;save_size_set<=cmd_data==0;save_bytes<=0;loaded<=0;end
       rsp_valid<=1;
      end
      8'h19:begin // explicit logical device size, guard checks per-kind ranges
       if(gb_on || loading || bios_loading || sram_dirty || sram_range_fault || !cart_kind_set || save_kind==0)rsp_code<=ERR_STATE;
       else if(cmd_addr!=0 || cmd_data[31:18]!=0 || !guard_ok)rsp_code<=ERR_PARAM;
       else begin save_bytes<=cmd_data[17:0];save_size_set<=1;loaded<=0;end
       rsp_valid<=1;
      end
      8'h1a:begin // caller asserts static-side quiescence and durable save
       if(!gb_on || !pause_req || !quiesced || save_kind==0 || save_events!=0)rsp_code<=ERR_STATE;
       else if(memory_fault || video_fault || sram_range_fault)rsp_code<=ERR_FAULT;
       else if(cmd_addr!=0 || !guard_commit_ok)rsp_code<=ERR_STATE;
       rsp_valid<=1;
      end
      8'h1b:begin rsp_data<={30'b0,save_kind};rsp_valid<=1;end
      default:begin rsp_code<=ERR_UNSUPPORTED;rsp_valid<=1;end
     endcase
    end
   endcase
  end
 end
endmodule
