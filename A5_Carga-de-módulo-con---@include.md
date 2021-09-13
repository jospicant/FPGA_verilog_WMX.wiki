
Una forma de **crear un módulo en IceStudio** es añadir un **fichero** ***.v** con el código verilog completo mediante la **directica INCLUDE**.

Si por ejemplo queremos crear un módulo formado con el siguiente esquemático de puertas lógicas con 3 **entradas A,B,C** y dos **salidas D,E**:

![**Puertas Digitales**](./01_imagenes/A5_include/01.png)

para lo cual se describió usando el siguiente **código verilog** creando un fichero **puertas.v** que contiene el módulo en  concreto:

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

Ahora desde **IceStudio**  creamos un módulo instanciando al módulo creado desde un fichero verilog, **la instancia usa el nombre del módulo de verilog** ( no confundir con el nombre del fichero puertas.v ), lo haríamos como vemos en la figura ( **las casillas de las entradas-salidas se les desmarca que son pines de fpga**, siendo así entradas-salidas genéricas para definir un módulo).

![**Entrada-salida no FPGA**](./01_imagenes/A5_include/01a.png)

![**bloque puertas**](./01_imagenes/A5_include/02.png)

Desde **proyecto-->información** podremos dar nombre e incluso una imagen **svg** al bloque creado.  

![**información del bloque**](./01_imagenes/A5_include/03.png)

Una vez creado el bloque usando la directiva //@include *.v instanciando el módulo y salvándolo con sus datos de información, disponemos de un bloque que podemos reutilizar, abriendo IceStudio, salvando con un nombre de proyecto ( **proyecto.ice** por ejemplo ) y añadiendo el bloque creado desde **File--> Add as block**.

Una vez introducido el bloque podemos mapearle las entradas-salidas reales de la FPGA y usar dicho bloque.

![**Añadir bloque y usar**](./01_imagenes/A5_include/04.png)

**Nota:** todos los ficheros *.ice *.v deben de estar en el mismo directorio.  

Se pueden descargar los ficheros usados en esta presentación desde el siguiente enlace:  

[fichero verilog, ice y proyecto ejemplo](./A5_include/Ejemplo_instancia_verilog.zip)  







