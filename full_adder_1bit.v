// full_adder_1bit.v
module full_adder_1bit(
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    wire axb, a_and_b, axb_and_cin;

    xor (axb, a, b);
    xor (sum, axb, cin);

    and (a_and_b, a, b);
    and (axb_and_cin, axb, cin);
    or  (cout, a_and_b, axb_and_cin);
endmodule


module fulladder1(
    input wire a,
    input wire b,
    input wire cin,
    output wire sum,
    output wire cout
);

/*
so to add 2 1 bit number , we ahve to figure out how to get cout
ans sum.
for sum , we need to take account of cout , a and b.
so to get result , 10 1 , 00 , 0 , 01 , 1 , 11 0. this is result.
but for get carry out , we have to xor this result with carry in.
sum is axor b xor cin

for carry out , a and b is one. then and also 
 1 1 and cin 1. cout 1.
 1 0 and cin 1. cout 1.
 0 1 and cin 1. cout 1. 
 0 0 and cin 1. cout 0.


*/
wire axb , sum;

xor(axb,a,b);
xor(sum,axb,cin);

wire a_and_b;
and(a_and_b,a,b);
wire all_or;
wire axborcin;
and(axborcin,axb,cin);
or(cout,a_and_b,axborcin);
endmodule