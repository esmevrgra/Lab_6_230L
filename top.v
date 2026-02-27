
// Implement top level module
module top(
    input [7:0] sw,
    output [5:0] led
);
wire One;

    light cir1 (
        .downstairs(sw[0]), 
        .upstairs(sw[1]),
        .stair_light(led[0])
    ); 
    
    //one-bit adder
   adder cir2 ( 
       .A(sw[2]),
       .B(sw[3]),
       .Y(led[1]),
       .carry(led[2]) 
    
);   
 


    full_adder cir3(
         .A(sw[4]),
         .B(sw[6]),
         .Cin(0),
         .Y(led[3]),
         .Cout(One)

);

    full_adder cir4(
         .A(sw[5]),
         .B(sw[7]),
         .Cin(One),
         .Y(led[4]),
        .Cout(led[5])

);

        
   

    
endmodule