
Una forma de **crear un módulo en IceStudio** es añadir un **fichero** ***.v** con el código verilog completo mediante la **directica INCLUDE**.

Si por ejemplo queremos crear un módulo formado con el siguiente esquemático de puertas lógicas con 3 entradas A,B,C y dos salidas D,E:

![**Puertas Digitales**](./01_imagenes/A5_include/01.png)

para lo cual se describió usando el siguiente código verilog creando un fichero **puertas.v** que contiene el módulo en  concreto:

~~~
module puertas(A,B,C,D,E);
 output D,E;
 input  A,B,C;
 wire   w1;

  and    G1(w1,A,B);  //and A-B
  not    G2(E,C);     // not C
  or     G3(D,w1,E);  // or w1-E
endmodule
~~~


