`timescale 1ns/1ps
// Input is the already polled/held Emakefun joystick state in the 100 MHz PS
// domain. OK is additionally debounced. return_pending is a level, held until
// software acknowledges it; it is not a pulse that PS polling could miss.
// Bits 7:0 of joystick are Right Left Down Up Start Select B Y. With OK held,
// physical A/X map to GBA L/R and the ordinary Y/B/Select/Start are
// suppressed. After a combo, releasing OK before a face keeps face lockout
// until every face is released, preventing accidental ordinary key events.
module gba_joystick_combo #(parameter integer DEBOUNCE_CYCLES=2000000,SHORT_MAX_CYCLES=100000000)(
 input wire clk,reset,input wire [8:0] joystick,input wire return_ack,
 output reg return_pending,output wire [15:0] buttons_p1,buttons_p2
);
 localparam integer CW=(DEBOUNCE_CYCLES<=1)?1:$clog2(DEBOUNCE_CYCLES+1);
 localparam integer TW=(SHORT_MAX_CYCLES<=1)?1:$clog2(SHORT_MAX_CYCLES+1);
 reg [CW-1:0] debounce=0;reg [TW-1:0] held=0;reg ok_stable=0,chord=0;
 wire ok=joystick[8];wire [3:0] face=joystick[3:0];
 wire chord_active=chord || ((ok || ok_stable) && |face);
 wire ordinary_enable=!ok && !ok_stable && !chord_active;
 wire chord_enable=ok_stable && (ok || ok_stable) && chord_active;
 wire [7:0] normal={joystick[7:4],ordinary_enable ? face[3:2] : 2'b0,
                    1'b0,ordinary_enable && face[1]};
 // Common snapshot bits [11:8] = R,L,unused,A; bit 0 is B.
 assign buttons_p1={4'b0,chord_enable && face[3],chord_enable && face[2],1'b0,ordinary_enable && face[0],normal};
 assign buttons_p2=16'b0;
 always @(posedge clk)begin
  if(reset)begin debounce<=0;held<=0;ok_stable<=0;chord<=0;return_pending<=0;end
  else begin
   if(return_ack)return_pending<=0;
   if(!ok_stable)held<=0;else if(held<SHORT_MAX_CYCLES)held<=held+1'b1;
   if((ok || ok_stable) && |face)chord<=1;
   else if(!ok && !ok_stable && !(|face))chord<=0;
   if(ok==ok_stable)debounce<=0;
   else if(DEBOUNCE_CYCLES<=1 || debounce==DEBOUNCE_CYCLES-1)begin
    debounce<=0;ok_stable<=ok;
    if(ok_stable && !ok && !chord_active && held<SHORT_MAX_CYCLES)return_pending<=1;
   end else debounce<=debounce+1'b1;
  end
 end
endmodule

