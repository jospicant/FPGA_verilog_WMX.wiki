Podemos realizar una simulación rápida de **módulos realizados en verilog** desde la página de **digitaljs.tilk.eu*

Podemos probar cargando un pequeño ejemplo de un **módulo AND**, se puede escribir el código o cargar el fichero *.v  
~~~
module myAND ( input x, input y, output z);
 assign z= x & y;
 endmodule
~~~

Podemos copiar este código e ir a **Digitaljs** crear un fichero *.v, adjuntar el código, sintetizar con Yosys y veremos que nos crea una puerta AND q podemos simular pinchando con el ratón sobre las entradas de la **AND** para poner un **0** o **1** lógico. Se puede cargar el fichero *.v directamente desde **cargar fichero**.

[**Ir a Digitaljs**](http://digitaljs.tilk.eu/)

*** 

 ## Página principal:  


![**Digitaljs Home**](./01_imagenes/A1_simulacion/01.png)  


## Ejemplo módulo AND cargado:  


![**Digitaljs Ejemplo**](./01_imagenes/A1_simulacion/02.png)  
