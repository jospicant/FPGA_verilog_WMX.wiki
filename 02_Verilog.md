## Lectura_6. Características del lenguaje Verilog (I)

* Un **módulo en verilog** viene definido entre las palabras claves **module ...endmodule**, se definirá un **nombre de módulo**, una **lista de entradas-salidas** como mínimo.  
* En un módulo no se puede definir otros módulos pero desde un módulo si se pueden instanciar a otros módulos (el equivalente a crear un objeto en programación orientada a objetos con la diferencia que aquí el objeto que se crea es hardware)
* la **instanciación** permite crear jerarquías, habrá como un módulo superior (**top**) de donde pueden haber otros módulos de los cuales cuelgan a su vez otros módulos, todos ellos conectados crean un sistema hardware completo.

![**Lec06_03**](./01_imagenes/02_Verilog/lec06_01.png) 

En IceStudio la creación del modulo viene implícito al crear un caja de código (**Basic-->Code**)
**caja de código = module ... endmodule **

![**Lec06_03**](./01_imagenes/02_Verilog/lec06_01A.png) 

* Una simple puerta **AND** la podemos ver definida en IceStudio con  un bloque verilog como:

![**Lec06_04**](./01_imagenes/02_Verilog/lec06_04A.png) 

* La declaración **assign** representa una **asignación continua**  y sigue la estructura:
~~~
  assign  variable = expresión;   --> CIRCUITO COMBINACIONAL
          ( LHS     =   RHS )
~~~
 La asignación continua significa que en cuanto cambie alguna variable de la expresión (RHS) la asignación a la variable (LHS ) cambia de inmediato.

 * **LHS** debe ser del **tipo Net** típicamente del tipo **wire** que sería igual a un cable.
 * **RHS** puede ser del **tipo Reg** o del **tipo Net**
 * Un módulo verilog puede contener todas las asignaciones **assign** que se necesiten y **suelen ponerse al inicio, después de la declaración de los puertos**.
 * la declaración **assign** modela un **CIRCUITO COMBINACIONAL**

![**Lec06_07**](./01_imagenes/02_Verilog/lec06_07.png) 

### Tipos de datos.
Básicamente tenemos dos tipos de datos:  
* **Net** ;  donde normalmente es del tipo **wire** que equivale a un cable eléctrico, una pista... y se usa para realizar las conexiones en las asignaciones, instancias de módulos.
* **Registro** ; Estas retienen el valor último valor asignado a él, normalmente son elementos de almacenamiento pero a veces también se sintetizan como circuitos combinacionales.

### Tipo NET.

* Representa conexiones entre elementos hardware
* Transmiten las señales de forma continua.
* Por defecto son de ** 1-bit** salvo que se definan vectores como **wire a[3:0]; ** donde tendríamos 4 hilos definidos a[3]..a[0].
* Por defecto una **net** está en estado de alta impedancia **z** (o triestado)

 Verilog soporta en la síntesis los tipos:

 **wire, wor, wand, tri, supply0, supply1...**

 * **wor** y **wand** son un caso especial de conexión donde se inserta una puerta OR/AND en la conexión. 
 * **supply0** y **supply1** modela las conexiones de alimentación 
 * Lo más común es el uso de **wire**.

Podemos ver el uso de **supply0-1** para crear una constante lógica **0/1**

![*supply0_1**](./01_imagenes/02_Verilog/00_supply0_1.png)

Vamos a ver dos módulos, uno usando **wire** y otro **wand** para ver la diferencia:

~~~
module uso_wire(A,B,C,D,f);
 input A,B,C,D;
 output f;
 wire f;

 assign f=A & B;
 assign f=C | D;
endmodule
~~~ 
En este módulo se podría producir un corto en la salida **f** ya que puede concurrir un **1** con un **0** a la vez.

Desde el simulador de la página de **Digitaljs** al intentar sintetizarlo, nos provoca un error diciendo que hay **coincidencia de múltiples fuentes en la salida** f.

![*error*](./01_imagenes/02_Verilog/01_corto_en_Digitaljs.png)

Sin embargo si usamos dicho módulo en **IceStudio**  y **forzamos el corto** con unas entradas que nos produzcan un corto, nos sorprende que se sintetiza correctamente y la salida es un **1**, en este caso se ha producido la **ley del más fuerte** y el **1** ha predominado sobre el **0**, muy probablemente haya creado una conexión **wor** uniendo las dos salidas f en una or, evitando así el posible corto y predominando el **1** sobre el **0**.

![**Icestudio evita corto**](./01_imagenes/02_Verilog/01_corto_sin_wand.png)

Si creamos el mismo módulo pero ahora definimos la **salida** f del tipo **wand**:  

~~~
module uso_wire(A,B,C,D,f);
 input A,B,C,D;
 output f;
 wand f;             //salida f definida como wand

 assign f=A & B;
 assign f=C | D;
endmodule
~~~ 

Para el caso de **IceStudio** el resultado es el mismo que el anterior ejemplo con la salida f definida con wire, parece que es sintetizador **Yosys** resuelve estos casos como si **f** fueran una **wor** y predomina el **1** ante una coincidencia de **1** y **0** lógico en la misma salida.

![**wand**](./01_imagenes/02_Verilog/01_corto_con_wand.png)

La idea era añadir una **and** a las dos salidas coincidentes **f**:

![**Lec06_13**](./01_imagenes/02_Verilog/lec06_13.png)  

### Valores Lógicos

* Verilog soporta 4 valores lógicos --> **0**,**1**,**x (desconocido)** y **z (Alta impedancia)**
* Todos los **(net) cables no conectados** se configuran en **alta impedancia**
* Todas las variables del tipo **reg** se configuran como **x** por defecto, es interesante inicializar las variables a un valor conocido de inicio.

![**Lec06_15**](./01_imagenes/02_Verilog/lec06_15.png)  

### Fuerza de la señal

En los transistores MOS hay varios puntos en el circuito donde la fuerza de las señales son diferentes. Por lo que si conectamos 2 puntos juntos, los valores de sus señales son diferentes, las fuerzas son diferentes, entonces, la señal con más fuerza domina. Si dos señales de distintas fuerzas coinciden en un mismo punto, la señal más fuerte prevalece.

En la siguiente figura tenemos una tabla de fuerzas:

![**Lec06_16**](./01_imagenes/02_Verilog/lec06_16.png)  

## Lectura_7.

![**Lec07_01**](./01_imagenes/02_Verilog/lec07_01.png)  
![**Lec07_02**](./01_imagenes/02_Verilog/lec07_02.png)  
![**Lec07_03**](./01_imagenes/02_Verilog/lec07_03.png)  
![**Lec07_04**](./01_imagenes/02_Verilog/lec07_04.png)  
![**Lec07_05**](./01_imagenes/02_Verilog/lec07_05.png)  
![**Lec07_06**](./01_imagenes/02_Verilog/lec07_06.png)  
![**Lec07_07**](./01_imagenes/02_Verilog/lec07_07.png) 
![**Lec07_08**](./01_imagenes/02_Verilog/lec07_08.png)  
![**Lec07_09**](./01_imagenes/02_Verilog/lec07_09.png)  
![**Lec07_10**](./01_imagenes/02_Verilog/lec07_10.png)  
![**Lec07_11**](./01_imagenes/02_Verilog/lec07_11.png)  
![**Lec07_12**](./01_imagenes/02_Verilog/lec07_12.png)  
![**Lec07_13**](./01_imagenes/02_Verilog/lec07_13.png)  
![**Lec07_14**](./01_imagenes/02_Verilog/lec07_14.png) 
![**Lec07_15**](./01_imagenes/02_Verilog/lec07_15.png)  
![**Lec07_16**](./01_imagenes/02_Verilog/lec07_16.png)  
![**Lec07_14**](./01_imagenes/02_Verilog/lec07_17.png) 
![**Lec07_15**](./01_imagenes/02_Verilog/lec07_18.png)  
![**Lec07_16**](./01_imagenes/02_Verilog/lec07_19.png)  



