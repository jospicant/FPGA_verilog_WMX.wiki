[**Notas Verilog**](https://github.com/jospicant/IceStudio/wiki/Notas-Verilog)  

* Aquí se puede descargar la colección creada para explicar los temas de la **Semana4** siguiendo por orden los ejemplos ( cargada y selecciona la colección en IceStudio).  

[**Colección Curso Semana4**](./A3_Colecciones/Semana4.zip) 

# Manejando variables/señales CON SIGNO.

* Vamos a mostrar algunos ejemplos de como trabajar con variables/señales para que tenga en cuenta el signo, cuando se trabaja con signo, el bit MSB indica el signo **( 1 -signo negativo ,  0 - positivo )** los números negativos trabajan en **complemento a 2**.  
* Si queremos que **verilog** entienda que las operaciones, las variables son con signo, se deben definir como variables con signo usando la palabra reservada **signed**, esto hará que se realicen extensiones de signo cuando se adaptan tamaños de distintas variables y las operaciones sean por lo tanto correctas (considerando el signo).

## Ejemplo1. Desplazamiento a la derecha con signo >>>

* En el siguiente ejemplo realizamos un desplazamiento a la derecha un tanto especial (**>>>**) ya que se le indica que el desplazamiento debe considerar el signo y debe introducir un 1 o un 0 por la izquierda en función de si el número original era positivo o negativo.

![01](./01_imagenes/Semana4/01.png)

* usamos **Scriptcomunicator** para capturar el dato enviado por el puerto serie, definimos la captura como **int8** para que trate la captura como un número con signo, o **uint8** si quisieramos tratarlo sin signo.  

 ![01](./02_videos/Semana4/01.gif)  

## Ejemplo2. Desplazamiento a la izquierda con signo <<<

* Desplazar a la izquierda es multiplicar por 2, 4, 8, 16 ....  
* El desplazamiento a la izquierda aritmético se realiza con **<<<**, dicho desplazamiento considera el signo.  

![02](./01_imagenes/Semana4/02.png)  

## Ejemplo3. Integers

* Los **números enteros** se tratan como números con **signo de 32 bits** (Se adaptan a números con menos bits )
* Las variables que no son definidas como **signed**, no se tratarán como tal ( no se harán extensiones de signo).

![03](./01_imagenes/Semana4/03.png)  

## Ejemplo4. Integers

* todas las variables que forman parte de las operaciones con signo deben estar definidas como variables con signo si no queremos arrastrar un error.

![04](./01_imagenes/Semana4/04.png)  

## Ejemplo5. reg signed.

* Podemos usar **integer** para definir una variable con signo o podemos usar **signed** para definir que es una variable con signo pero especificando el tamaño.  

![05](./01_imagenes/Semana4/05.png)  

## Ejemplo6. Suma operandos sin signo.

![06](./01_imagenes/Semana4/06.png)  

## Ejemplo7. Suma operandos definidos como signed.

![07](./01_imagenes/Semana4/07.png)  

## Ejemplo8. Módulo suma con operandos sin signo.

![08](./01_imagenes/Semana4/08.png)  
![08a](./01_imagenes/Semana4/08a.png)  

## Ejemplo9. Módulo suma signed.  

![09](./01_imagenes/Semana4/09.png)    
![09a](./01_imagenes/Semana4/09a.png)    

## Ejemplo10. Comparando números  

* A la hora de realizar comparaciones de números será muy importante tener en cuenta el signo.

![10](./01_imagenes/Semana4/10.png)  

# Multiplexor 

* En el siguiente ejemplo podemos ver un multiplexor de 8 a 1 ( de 8 bits )  mediante el uso de **case ... endcase**.

## Ejemplo11  

![11a](./01_imagenes/Semana4/11a.png)  

![11](./01_imagenes/Semana4/11.png)  





