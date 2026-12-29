// Seven independent I2C register reads, 7-bit address 0x5a.
// Open-drain pins; failure releases input state and retries. Hardware must be
// verified with the module, including its event-queue and register semantics.
module joystick_i2c #(parameter integer DIVIDER=500, RETRY_TICKS=1250, STRETCH_LIMIT=2000)(
 input wire clk,reset, inout wire scl,sda, output reg sample,failed,
 output reg [7:0] x,y,a,b,c,d,ok
);
 reg scl_low=0,sda_low=0;
 wire scl_pad;
 IOBUF scl_buf(.IO(scl),.I(1'b0),.T(~scl_low),.O(scl_pad));
 wire sda_pad;
 IOBUF sda_buf(.IO(sda),.I(1'b0),.T(~sda_low),.O(sda_pad));
 (* ASYNC_REG="TRUE" *) reg [1:0] scl_sync=2'b11,sda_sync=2'b11;
 always @(posedge clk) begin scl_sync<={scl_sync[0],scl_pad};sda_sync<={sda_sync[0],sda_pad};end
 wire scl_in=scl_sync[1],sda_in=sda_sync[1];
 localparam IDLE=0,START=1,SEND_LOW=2,SEND_HIGH=3,SEND_FALL=4,ACK_LOW=5,ACK_HIGH=6,ACK_FALL=7,
 RESTART_LOW=8,RESTART_HIGH=9,RESTART_START=10,READ_LOW=11,READ_HIGH=12,READ_FALL=13,
 NACK_LOW=14,NACK_HIGH=15,NACK_FALL=16,STOP_LOW=17,STOP_HIGH=18,STOP_END=19,WAIT_NEXT=20;
 reg [4:0] state=IDLE; reg [2:0] bitidx=7, phase=0, index=0;
 reg [7:0] tx=0,rx=0; reg fault=0; integer divcount=0, waitcount=0, stretchcount=0;
 reg [7:0] buf_x,buf_y,buf_a,buf_b,buf_c,buf_d;
 function automatic [7:0] reg_address(input [2:0] n);
  case(n) 0:reg_address=8'h10;1:reg_address=8'h11;2:reg_address=8'h22;3:reg_address=8'h23;4:reg_address=8'h21;5:reg_address=8'h24;default:reg_address=8'h20;endcase
 endfunction
 always @(posedge clk) begin
  sample<=0;failed<=0;
  if(reset) begin state<=IDLE;divcount<=0;waitcount<=0;stretchcount<=0;index<=0;scl_low<=0;sda_low<=0;fault<=0;x<=128;y<=128;a<=8;b<=8;c<=8;d<=8;ok<=8;end
  else if(divcount<DIVIDER-1) divcount<=divcount+1;
  else begin
   divcount<=0;
   case(state)
    IDLE: begin scl_low<=0;sda_low<=0;fault<=0;phase<=0;tx<=8'hb4;bitidx<=7;state<=START;end
    START: begin if(scl_in===1'b1 && sda_in===1'b1)begin sda_low<=1;state<=SEND_LOW;end else begin fault<=1;state<=STOP_LOW;end end
    SEND_LOW: begin scl_low<=1;sda_low<=~tx[bitidx];state<=SEND_HIGH;end
    SEND_HIGH: begin scl_low<=0;state<=SEND_FALL;end
    SEND_FALL: begin if(scl_in!==1'b1)begin if(stretchcount>=STRETCH_LIMIT)begin fault<=1;stretchcount<=0;state<=STOP_LOW;end else stretchcount<=stretchcount+1;end else begin stretchcount<=0;scl_low<=1;if(bitidx==0)state<=ACK_LOW;else begin bitidx<=bitidx-1;state<=SEND_LOW;end end end
    ACK_LOW: begin scl_low<=1;sda_low<=0;state<=ACK_HIGH;end
    ACK_HIGH: begin scl_low<=0;state<=ACK_FALL;end
    ACK_FALL: begin if(scl_in!==1'b1)begin if(stretchcount>=STRETCH_LIMIT)begin fault<=1;stretchcount<=0;state<=STOP_LOW;end else stretchcount<=stretchcount+1;end else if(sda_in!==1'b0)begin scl_low<=1;fault<=1;stretchcount<=0;state<=STOP_LOW;end else if(phase==0)begin stretchcount<=0;scl_low<=1;phase<=1;tx<=reg_address(index);bitidx<=7;state<=SEND_LOW;end else if(phase==1)begin stretchcount<=0;scl_low<=1;state<=RESTART_LOW;end else begin stretchcount<=0;scl_low<=1;bitidx<=7;rx<=0;state<=READ_LOW;end end
    RESTART_LOW: begin scl_low<=1;sda_low<=0;state<=RESTART_HIGH;end
    RESTART_HIGH: begin scl_low<=0;state<=RESTART_START;end
    RESTART_START: begin if(scl_in!==1'b1)begin if(stretchcount>=STRETCH_LIMIT)begin fault<=1;stretchcount<=0;state<=STOP_LOW;end else stretchcount<=stretchcount+1;end else if(sda_in!==1'b1)begin fault<=1;state<=STOP_LOW;end else begin stretchcount<=0;sda_low<=1;phase<=2;tx<=8'hb5;bitidx<=7;state<=SEND_LOW;end end
    READ_LOW: begin scl_low<=1;sda_low<=0;state<=READ_HIGH;end
    READ_HIGH: begin scl_low<=0;state<=READ_FALL;end
    READ_FALL: begin if(scl_in!==1'b1)begin if(stretchcount>=STRETCH_LIMIT)begin fault<=1;stretchcount<=0;state<=STOP_LOW;end else stretchcount<=stretchcount+1;end else begin stretchcount<=0;rx[bitidx]<=sda_in;scl_low<=1;if(bitidx==0)state<=NACK_LOW;else begin bitidx<=bitidx-1;state<=READ_LOW;end end end
    NACK_LOW: begin scl_low<=1;sda_low<=0;state<=NACK_HIGH;end
    NACK_HIGH: begin scl_low<=0;state<=NACK_FALL;end
    NACK_FALL: begin if(scl_in!==1'b1)begin if(stretchcount>=STRETCH_LIMIT)begin fault<=1;stretchcount<=0;state<=STOP_LOW;end else stretchcount<=stretchcount+1;end else begin stretchcount<=0;scl_low<=1;state<=STOP_LOW;end end
    STOP_LOW: begin scl_low<=1;sda_low<=1;state<=STOP_HIGH;end
    STOP_HIGH: begin scl_low<=0;state<=STOP_END;end
    STOP_END: begin if(scl_in!==1'b1 && stretchcount<STRETCH_LIMIT)stretchcount<=stretchcount+1;else begin stretchcount<=0;sda_low<=0;
      if(fault || scl_in!==1'b1)begin failed<=1;index<=0;waitcount<=0;state<=WAIT_NEXT;end
      else begin
       case(index) 0:buf_x<=rx;1:buf_y<=rx;2:buf_a<=rx;3:buf_b<=rx;4:buf_c<=rx;5:buf_d<=rx;endcase
       if(index==6)begin x<=buf_x;y<=buf_y;a<=buf_a;b<=buf_b;c<=buf_c;d<=buf_d;ok<=rx;sample<=1;index<=0;waitcount<=0;state<=WAIT_NEXT;end
       else begin index<=index+1;state<=IDLE;end
      end
    end end
    WAIT_NEXT: begin if(waitcount>=RETRY_TICKS)state<=IDLE;else waitcount<=waitcount+1;end
    default:state<=IDLE;
   endcase
  end
 end
endmodule
