# Iniciamos poco a poco el estudio de los circuitos secuenciales

* Aquí se puede descargar la colección creada para explicar los temas de la **Semana5** siguiendo por orden los ejemplos ( cargada y selecciona la colección en IceStudio). 

[**Colección Curso Semana5**](./A3_Colecciones/Semana5.zip) 

## Ejemplo1. Parameter como constantes.

* El uso de **parameter** para definir constantes.
* Usamos las constantes creadas para realizar el multiplexor mediante la estructura **case...endcase**  

![a](./01_imagenes/Semana5/a.png)

## Ejemplo2. always@( posedge x ) 
  
* Añadimos un bloque **always** donde la lista de sensibilidad responde a un flanco positivo **posedge**, esto hará uso de **biestables**, en este caso se instanciará un **biestable D** que captura la salida del multiplexor.  
  
![b](./01_imagenes/Semana5/b.png)  
  
## Ejemplo3. Concatenación y replicado de señales/variables.  

* Vemos en el ejemplo como podemos replicar y agrupar variables usando la concatenación **{..., ...,...}**  

![c](./01_imagenes/Semana5/c.png)  
    
## Ejemplo4. Asiganciones bloqueantes x = y.  

* Las asignaciones que se realizan dentro de un bloque **always secuencial** ( la lista de sensibilidad estará formada por alguna respuesta a flanco positivo **posedge** o negativo **negedge**) pueden ser de dos tipos **bloqueante x = y** y **no bloqueante x <=y**, la asignación **boqueante** se puede comparar a un lenguaje de  programación donde las órdenes van una detrás de otra, por lo que el orden de las isntrucciones importarán.

![d](./01_imagenes/Semana5/d.png)  
  
## Ejemplo5. Asignaciones no bloqueantes x <= y.  
   
* En una asignación no bloqueante, una asignación no bloquea a la otra, el orden no importa.
* Se procesarán todas las acciones que hayan a la derecha (RHS) de la asignación  <= y luego se asignarán todas a la vez a la izquierda (LHS).  
* Si tenemos una asignación como **y <= (a+b)** y **x <= (c+a)** primeramente se realizarán las operaciones de suma que hay a la derecha de la asignación **<=** y todas a la vez se asignarían a  ** y, x **.  

![e](./01_imagenes/Semana5/e.png)  
  
## Ejemplo6. Intercambio de variables por método bloqueante.  
  
* Si quisiéramos intercambiar dos señales en un bloque **always secuencial** usando asignaciones bloqueantes, tendremos que usan **variables temporales**.
  
![f](./01_imagenes/Semana5/f.png)  
  
## Ejemplo7. Señales con respuesta SÍNCRONA.  
  
* dentro de un procedimiento **always secuencial** podemos incluir respuestas ante señales que actúan de forma **síncrona**, para que estas acciones síncronas respondan a tiempo y no sean ignoradas, las señales deben estar **sincronizadas** con el reloj del sistema. 
* Veremos como realizar la **sincronización de señales** que en principio son asíncronas con respecto al reloj del sistema, pero básicamente la sincronización se realiza **añadiendo dos biestables D en serie** de forma q la respuesta asíncrona se sincroniza con el reloj.
  
![g](./01_imagenes/Semana5/g.png)  
  
## Ejemplo8. Bloqueante-Asíncrono.  
  
* Para introducir una respuesta **asíncrona** que reaccione de inmediato, la señal **asíncrona** se deben introducir en la lista de sensibilidad que reaccione ante un flanco positivo/negativo **(posedge/negedge)**.  

![h](./01_imagenes/Semana5/h.png)  
  
## Ejemplo9. No bloqueante-Síncrono.  
  
![i](./01_imagenes/Semana5/i.png)  
  
## Ejemplo10. No bloqueante-Asíncrono. 
  
![j](./01_imagenes/Semana5/j.png)  
  
## Ejemplo12. Posedge-negedge.  
  
* Cuando en la **lista de sensibilidad** se incluyen **respuestas a flanco positivo/negativo a la vez**, el sistema verifica correctamente pero **puede que no se pueda sintetizar** al no poder encontrar un **elemento a instanciar ( biestable )** que cumpla con ambas características, es más aconsejable que respondan al mismo tipo de flanco.
 
![l](./01_imagenes/Semana5/l.png)  
  
## Ejemplo13. negedge-posedge.

* Todas las combinaciones no son sintetizables, no tienen un biestable D adecuado que pueda instanciarse.  
* Se ha conseguido sintetizar las combinaciones:    
  *  **always @(posedge clk, posedge reset)**  
  *  **always @(negedge clk, posedge reset)**  
* Las siguientes combinaciones no se construyen:  
  * **always @(posedge clk, negedge reset)**  
  * **always @(negedge clk, negedge reset)**   

* En el siguiente documento de lattice podemos ver las distintas instancias que existen:
 
* [Instancias_bloques_lattice](https://github.com/jospicant/FPGA_verilog_WMX/blob/main/00_Documentos/manuales/SBTICETechnologyLibrary201602_INSTANCIAR.pdf)  
  
![m](./01_imagenes/Semana5/m.png)

## Ejemplo14. posedge - negedge en distintos always.  
  
* Podremos usar distintos procedimientos **always secuenciales** sin problemas ( con ciertas consideraciones que veremos).
  
![n](./01_imagenes/Semana5/n.png)  
  
## Ejemplo15. posedge - negedge en distintos always.   

* Ejemplo con dos contadores donde uno reacciona por flanco positivo y otro por flanco negativo.  
  
![o](./01_imagenes/Semana5/o.png)  
    
## Ejemplo16.  Distintos always modificando las mismas variables.   
  
* Podemos crear distintos procedimientos always con respuestas a flancos distintos pero lo que no podremos ( si se podrá pero no funcionará como deseamos ) intentar modificar una misma variable desde distintos always. Si hacemos esto, parece que solo funcionará el primer bloque always que modifica las variables compartidas por otros always. 
  
![p](./01_imagenes/Semana5/p.png)  
  
## Ejemplo17. Múltiples always con variables distintas. 
  
![r](./01_imagenes/Semana5/r.png)  
  
## Ejemplo18. Todas las variables modificables en un mismo always.
  
* Para no crear conflictos, cuando tengo una misma variable que se intenta modificar desde distintos always, se deben agrupar los always para que la variable solo se modifique desde el mismo procedimiento always.  
  
![s](./01_imagenes/Semana5/s.png)  
    
![t](./01_imagenes/Semana5/t.png)
 
