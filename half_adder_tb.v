module half_adder_tb;
reg a,b;
wire s,cout;
half_adder ha(.a(a),.b(b),.s(s),.cout(cout));
initial begin
    $monitor("at the time %d: a=%b,b=%b,s=%b,cout=%b",$time,a,b,s,cout);
     a=0;b=0;
     #1 a=0;b=1;
     #1 a=1;b=0;
     #1 a=1;b=1;
end
initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0,half_adder_tb);
    #50 $finish;
end
endmodule
