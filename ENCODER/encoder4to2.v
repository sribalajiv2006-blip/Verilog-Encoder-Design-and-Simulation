module encoder4to2(
    input D0,D1,D2,D3,
    output Y0,Y1,V
);
wire A;
or g1 (Y1,D2,D3);
or g2 (Y0,D1,D3);
or g3 (A,D0,D1);
or g4 (V,A,Y1);
endmodule