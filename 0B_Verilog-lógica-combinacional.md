# Estructura básica de un módulo en Verilog 

* Un módulo en verilog vendrá definido dentro delas palabras claves **module... endmodule**
* **Se definirán los puertos de entrada-salida** así como **el tipo** de señal que manejan.
* Por defecto si no se define el tipo de señal, esta será del tipo **wire**

![01](./01_imagenes/0B_Combinacional/01.png)

# Formas de describir un módulo.

## DESCRIPCIÓN ESTRUCTURAL

![02](./01_imagenes/0B_Combinacional/02.png)

## DESCRIPCIÓN FUNCIONAL

![03](./01_imagenes/0B_Combinacional/03.png)

## DESCRIPCIÓN PROCEDIMENTAL

![04](./01_imagenes/0B_Combinacional/04.png)

![05](./01_imagenes/0B_Combinacional/05.png)
![06](./01_imagenes/0B_Combinacional/06.png)

* Podemos ver la **construcción jerárquica** partiendo de la creación de un módulo **Sumador completo** como el de la siguiente figura:

![07](./01_imagenes/0B_Combinacional/07_A.png)

* Partiendo de dicho **módulo sumador** se pueden crear módulos más complejos a partir de **instancias** de módulos y la unión de estos.

* La **instancia (añadir un módulo)** se puede realizar de **dos formas** con una **conexión posicional** donde en la instancia que se crea, se debe **conocer el orden de las señales** del módulo que se está creando para poner el mismo orden de las señales a crear y coincidan con las del módulo original o **conexión nombrada** donde no haría falta tener en cuenta el orden de las señales del módulo original que se está instanciando, pero se deben relacionar **poniendo un punto** delante del nombre de la señal.

![07](./01_imagenes/0B_Combinacional/07_B.png)

![07](./01_imagenes/0B_Combinacional/07_C.png)

* Aquí podemos ver un ejemplo del **sumador completo** en Icestudio donde vemos dos **sentencias assign** que corren en paralelo ( 2 circuitos combinacionales que describen al sumador completo)

![08](./01_imagenes/0B_Combinacional/08.png)

* Vemos como partiendo de un **módulo sumador completo** podemos crear en **Icestudio** de una forma muy sencilla la estructura jerárquica necesaria para crear un módulo **sumador completo de 4 bits** con su señal de **acarreo de entrada y salida**, IceStudio nos facilita dichas tareas.

![09](./01_imagenes/0B_Combinacional/09.png)

* Podemos ver un ejemplo de **sumador completo de 1 bit** realizado añadiendo el módulo creado como bloque a partir del cual se añaden las señales pertinentes.

![10](./01_imagenes/0B_Combinacional/10.png)

* Podemos descargar la colección **Semana2**, instalarla en IceStudio, donde en **Ejemplos** donde siguiendo los ejemplos por orden veremos la teoría presentada aquí desde IceStudio y el **bloques** los  módulos de sumador completos creados.

[**Colección Curso Semana2**](./A3_Colecciones/Semana2.zip)  

# Sintáxis de Verilog

* A la hora de crear un módulo hay varias formas de definir los puertos y tipo de señal, se pueden definir directamente al definir el nombre del módulo con todos sus parámetros o definir a posteriori.

![11](./01_imagenes/0B_Combinacional/11.png)

* Verilog **distingue** entre **mayúsculas y minúsculas**.
* Los comentarios de una línea de escriben con la doble barra **// comentario** 
* Los comentarios de varias líneas con :
   ~~~
    /* comentario......
       ................ */ 
   ~~~ 
* Los números se pueden expresar en varios formatos:  

  * **binario:** 8'b0010_1010  --> 8 bits **b** binario  y número 
  * **Octal:**   8'o052        --> 8 bits **o** octal 
  * **Hexadecimal:** 8'h2A     --> 8 bits **h** hex
  * **Decimal:** 8'd42 ó 42    --> 8 bits **d** decimal

* Podríamos **crear una constante** simplemente asignando el valor numérico en el formato que se desee a una salida concreta, como ejemplos:

~~~
module numero_doce( output [3:0] out1, output [3:0] out2);
  assign out1 = 12;
  assign out2 =4'b1100; // 12 en binario
endmodule

~~~

* Podemos ver como creamos un valor constante de valor 33 en hexadecimal

![16](./01_imagenes/0B_Combinacional/16.png)

* Y como usamos dicho módulo (añadiendo como bloque ) en un ejemplo donde mostramos dicho valor por los leds de la Alhambra II.

![17](./01_imagenes/0B_Combinacional/17.png)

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

* En **DigitalJS** obtendríamos:

![31](./01_imagenes/0B_Combinacional/31.png)

## La sentencia always @(lista de sensibildad)

* Tanto los bloques **always** como las sentencias de asignación **assign** se ejecutan todas de forma concurrente.
* la **lista de sensibilidad* es una lista de señales y el bloque se ejecuta si alguna de las señales de sensibilidad cambia.
* Si hay varias sentencias dentro del bloque **always** --> se delimita el bloque con las palabras reservadas **begin** ... **end**
* **NOTA:** Si se está describiendo un bloque combinacional, la lista de sensibilidad **debe contener todas las entradas del componente** para evitar errores, se puede usar **always @(*)** donde con * quedan todas las señales incluidas.

## Operadores

### Operadores a nivel de bits:
~~~

    &   c = a & b;     // Operación AND de todos los bits
    |   c = a | b;     // Operación OR de todos los bits
    ^   c = a ^ b;     // Operación XOR de todos los bits
    ~   b = ~a;        // Inversión de todo los bits
   ~&   d = a ~& b;    // Operador NAND a nivel de bits
   ~|   d = a ~| b;    // Operador NOR a nivel de bits
   ~^   d = a ~^ b;    // Operador EXNOR a nivel de bits

~~~

* Como ejemplo podemos realizar el complemento a 2 de un número:

~~~
   module Ca2( input [7:0] n, output [7:0] ca2);
      assign ca2 = ~n + 8'b0000_0001 ; // Ca2 = Ca1 + 1;
   endmodule
~~~

### Operadores relacionales.

* Devuelven un **1** lógico si se cumple la condición

~~~
    <    a < b;       //¿Es a menor que b?
    >    a > b;       //¿Es a mayor que b?
    >=   a >= b;      //¿Es a mayor o igual que b?
    <=   a <= b;      //¿Es a menor o igual que b?
    ==   a == b;      //Devuelve 1 si a es igual que b
    !=   a != b;      //Devuelve 1 si a es distinto de b

~~~

### Operadores lógicos

* No confundirlos con los operadores a nivel de bits.

~~~

   &&      a && b;     // Devuelve 1 si a y b son verdaderos
   ||      a || b;     // Devuelve 1 si a ó b es verdadero
    !      !a;         // Devuelve 1 si a es falso ó 0 si a verdadero
                 
~~~

### Operadores aritméticos

~~~

    *    c = a * b; // Multiplicación
    /    c = a / b; // División 
    +    sum = a + b; // Suma de a+b
    -    resta = a - b; // Resta

~~~

### Otros operadores

~~~
    <<      b = a << 1;          //Desplazamiento a la izq. de un bit
    >>      b = a >> 1;          //Desplazamiento a la der. de un bit
    ?:      c = sel ? a : b;     // si sel es cierto c = a, sino c = b
    {}      {a, b, c} = 3'b101;  // Concatenación: 
                                 // Asigna una palabra a bits
                                 // individuales: a=1, b=0 y c=
~~~

## Sentencias condicionales

### if else

* **if.. else..** sólo se puede usar en procedimientos **always @()**
* Se usan los **operadores lógicos y relaciones**.

~~~
  module comparador( input [3:0] a, input [3:0] b, 
                     output mayor,   // si a < b => (mayor,igual,menor) = (0,0,1)
                     output igual,   // si a = b => (mayor,igual,menor) = (0,1,0)
                     output menor );

   reg mayor, menor, igual; // en un always deben ser del tipo reg
 
   always @(a, b)   // la lista contiene a todos las entradas del módulo
     begin
        mayor = 0;      // valores por defecto  
        menor = 0;      // si se diese un caso desconocido estos serían los valores por defecto
        igual = 0; 

        if (a > b)      // Se deben contemplar todas las posibilidades para una buena síntesis
           mayor =1;
        else if (a < b)
           menor = 1;
        else
           igual = 1;
      end
  endmodule

~~~

### Sentencia case().. endcase

* Se usa dentro de un proceso **always**
* Si todas las combinaciones no están disponibles, se debe usas **default** para no dejar nada indefinido y realizar una buena síntensis

* Podemos ver el ejemplo de un mltiplexor:
~~~
  module mux8_1( input [7:0] in, input s[2:0], output out);
  
    reg out;  // las asignaciones de salida deben ser del tipo reg en un always

    always @(s, in)
        case (s)
                3'h0: out = in[0];
                3'h1: out = in[1];
                3'h2: out = in[2];
                3'h3: out = in[3];
                3'h4: out = in[4];
                3'h5: out = in[5];
                3'h6: out = in[6];
             default: out = in[7];
         endcase
  endmodule 

~~~

## Uso de PARAMETER

* dentro de un módulo se pueden definir variables con valores constantes mediante el uso de la palabra clave **parameter** 
* Es muy útil en la definición de máquinas de estados

~~~
   module constante(output [7:0] n)
   
     parameter [7:0] numero = 8'b0101_0101;

     assign n = numero;
  
   endmodule

~~~

* En IceStudio al crear un **bloque de código** se puede definir un campo de parámetros y estos a su vez decirle si es un **parámetro local ( localparam )** o **parámetro global (parameter)** el parámetro local está dentro del propio módulo y no se puede modificar y el parámetro global se puede modificar cambiando así la característica del módulo, podemos ver esto en las siguientes figuras:

### Módulo con parámetro local configurado con valor 85 

![12](./01_imagenes/0B_Combinacional/12.png)

### Uso de dicho módulo con valor 85.

![13](./01_imagenes/0B_Combinacional/13.png)

### Módulo creado con un parámetro global cuyo valor se puede cambiar.
 
![14](./01_imagenes/0B_Combinacional/14.png)

### Uso del módulo con variable global

![15](./01_imagenes/0B_Combinacional/15.png)

[**Colección Curso Semana3**](./A3_Colecciones/Semana3.zip)    

## Algunas notas de Verilog (Extraido del Wiki de IceStudio )  

* Leer hasta llegar al **biestable RS**  

[**Notas Verilog**](https://github.com/jospicant/IceStudio/wiki/Notas-Verilog)  

* Aquí se puede descargar la colección creada para explicar los temas de la **Semana4** siguiendo por orden los ejemplos ( cargada y selecciona la colección en Icestuido).  

[**Colección Curso Semana4**](./A3_Colecciones/Semana4.zip) 







