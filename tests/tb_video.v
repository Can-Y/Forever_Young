// Standalone reference counts the ones in the complete 10-bit transmitted word.
`timescale 1ns/1ps
module tb_codec;
    reg clk=0, de=0;
    reg [7:0] data;
    reg [1:0] ctrl;
    wire [9:0] out;
    tv24_tmds dut(clk,data,de,ctrl,out);
    always #5 clk=~clk;
    integer balance=0,n=0,i,j,ones,xn,delta,flip,total;
    reg [9:0] prev,older,expected;
    reg [7:0] transition;
    task check;
        input en;
        input [7:0] x;
        begin
            @(negedge clk);
            data=x;de=en;ctrl=x[1:0];
            if(!en)begin
                balance=0;
                case(ctrl)
                    0:expected=10'h354;
                    1:expected=10'h0ab;
                    2:expected=10'h154;
                    3:expected=10'h2ab;
                endcase
            end else begin
                ones=0;
                for(j=0;j<8;j=j+1)ones=ones+x[j];
                xn=ones>4 || (ones==4&&!x[0]);
                transition[0]=x[0];
                for(j=1;j<8;j=j+1)transition[j]=transition[j-1]^x[j]^xn[0];
                delta=-8;
                for(j=0;j<8;j=j+1)delta=delta+2*transition[j];
                flip=balance*delta==0 ? xn : balance*delta>0;
                expected={flip[0],!xn,transition^{8{flip[0]}}};
                total=0;
                for(j=0;j<10;j=j+1)total=total+expected[j];
                balance=balance+2*total-10;
            end
            @(posedge clk);#1;
            if(n>=2 && out!==older)begin
                $display("FAIL cycle=%d actual=%h expected=%h",n,out,older);$finish;
            end
            older=prev;prev=expected;n=n+1;
        end
    endtask
    initial begin
        for(i=0;i<4;i=i+1)check(0,i);
        for(i=0;i<65536;i=i+1)begin
            check(0,i);check(1,i[15:8]);check(1,i[7:0]);
        end
        for(i=0;i<10000;i=i+1)check(1,$random);
        check(0,2);check(0,3);
        $display("PASS TMDS checks=%d",n-2);$finish;
    end
endmodule
