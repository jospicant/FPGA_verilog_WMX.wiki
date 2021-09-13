
module puertas(A,B,C,D,E);
 output D,E;
 input  A,B,C;
 wire   w1;

  and    G1(w1,A,B);  //and A-B
  not    G2(E,C);     // not C
  or     G3(D,w1,E);  // or w1-E
endmodule