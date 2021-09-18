
* Verilog distingue entre mayúsculas y minúsculas
* Los comentarios de una línea de escriben con la doble barra **// comentario** 
* Los comentarios de varias líneas con /* comentario...... */ 
* Los números se pueden expresar en varios formatos:  

  * **binario:** 8'b0010_1010  --> 8 bits **b** binario  y número 
  * **Octal:**   8'o052        --> 8 bits **o** octal 
  * **Hexadecimal:** 8'h2A     --> 8 bits **h** hex
  * **Decimal:** 8'd42 ó 42    --> 8 bits **d** decimal

* Podríamos crear un valor constante simplemente asignando el valor numérico en el formato que se desee a una salida concreta, como ejemplos:

~~~
module numero_doce( output [3:0] out1, output [3:0] out2);
  assign out1 = 12;
  assign out2 =4'b1100; // 12 en binario
endmodule

~~~
* Todas las sentencias **assign** se ejecutan de forma concurrente

~~~

module otro_ejemplo (
 input x, y, z,
 output f1, f2
 );
 assign f1 = x & y;          
 assign f2 = f1 & z;   //   f2 = x & y & z 

endmodule


~~~



