`timescale 1ns/1ps

module encoder4to2_tb;

reg [3:0] D;
wire [1:0] Y;
wire V;

integer i;

encoder4to2 uut(
    .D0(D[0]),
    .D1(D[1]),
    .D2(D[2]),
    .D3(D[3]),
    .Y1(Y[1]),
    .Y0(Y[0]),
    .V(V)
);

initial begin

    $dumpfile("encoder4to2.vcd");
    $dumpvars(0,encoder4to2_tb);

    for(i=0; i<16; i=i+1) begin

        D = i[3:0];

        #10;

        if(V === (D != 4'b0000))
            $display("D=%b Y=%b V=%b PASS",D,Y,V);
        else
            $display("D=%b Y=%b V=%b FAIL",D,Y,V);

    end

    $finish;

end

endmodule