module model (
    input [7:0] din,
    input clk,
    input resetn,
    output reg [17:0] dout,
    output reg run
);

reg [7:0] A [0:2];
reg [7:0] B [0:2];
reg [2:0] count;
always @(posedge clk)
if(!resetn) begin
    for (int i=0; i<=2;i=i+1 ) begin //initializing A and B
        A[i]<='0;
        B[i]<='0;
    end
    count<='0;
end
else begin
    count<=(count+1)%6; //count 0-5 for din
    case (count)
        3'd0:A[0] <= din;
        3'd1:A[1] <= din;
        3'd2:A[2] <= din;
        3'd3:B[0] <= din;
        3'd4:B[1] <= din;
        3'd5:B[2] <= din;
    endcase
end


assign run = (count==0);
assign dout = (run==1)?(A[0]*B[0])+(A[1]*B[1])+(A[2]*B[2]):dout;


endmodule
