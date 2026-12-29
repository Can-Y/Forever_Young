`ifndef CPS2
`define CPS2 
`endif
`ifndef JTFRAME_MCLK
`define JTFRAME_MCLK 96000000
`endif
`ifndef JTFRAME_MEMGEN
`define JTFRAME_MEMGEN 
`endif
`ifndef JTFRAME_CLK48
`define JTFRAME_CLK48 
`endif
`ifndef JTFRAME_SDRAM96
`define JTFRAME_SDRAM96 
`endif
`ifndef JTFRAME_PXLCLK
`define JTFRAME_PXLCLK 8
`endif
`ifndef JTFRAME_COLORW
`define JTFRAME_COLORW 8
`endif
`ifndef JTFRAME_BUTTONS
`define JTFRAME_BUTTONS 6
`endif
`ifndef CPS_VRAM
`define CPS_VRAM 
`endif
`ifndef JTFRAME_VZ80
`define JTFRAME_VZ80 
`endif
`ifndef CPS1_NOOBJ
`define CPS1_NOOBJ 
`endif
`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT 
`endif
`ifndef CPS15_TV11
`define CPS15_TV11 
`endif

// Read-only telemetry on the actual firmware bus and stereo sample interface.
// No sample data is sent to the processor.
module cps15_monitor(
    input wire clk,reset,running,write_fw,sample,
    input wire [7:0] fw_byte,
    input wire [15:0] left,right,
    output wire [31:0] fw_crc,counts
);
    reg [31:0] crc, previous;
    reg [13:0] bytes;
    reg [15:0] changes;
    reg valid;
    reg [7:0] captured;
    function automatic [31:0] step(input [31:0] old_crc,input [7:0] value);
        reg [31:0] c;
        begin
            c=old_crc^{24'd0,value};
            for(integer k=0;k<8;k=k+1) c=(c>>1)^(c[0] ? 32'hedb88320 : 32'd0);
            step=c;
        end
    endfunction
    assign fw_crc=~crc;
    assign counts={2'b00,bytes,changes};
    always @(posedge clk) begin
        if(reset) begin
            crc<=32'hffffffff;bytes<=0;changes<=0;
            valid<=0;captured<=0;previous<=0;
        end else begin
            valid<=write_fw;
            captured<=fw_byte;
            if(valid) begin
                crc<=step(crc,captured);
                bytes<=bytes+1'b1;
            end
            if(running && sample) begin
                if(previous!={left,right} && !(&changes)) changes<=changes+1'b1;
                previous<={left,right};
            end
        end
    end
endmodule

