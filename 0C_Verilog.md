[**Notas Verilog**](https://github.com/jospicant/IceStudio/wiki/Notas-Verilog)  

* Aquí se puede descargar la colección creada para explicar los temas de la **Semana4** siguiendo por orden los ejemplos ( cargada y selecciona la colección en Icestudio).  

[**Colección Curso Semana4**](./A3_Colecciones/Semana4.zip) 

# Manejando variables/señales CON SIGNO.

* Vamos a mostrar algunos ejemplos de como trabajar con variables/señales para que tenga en cuenta el signo, cuando se trabaja con signo, el bit MSB indica el signo **( 1 -signo negativo ,  0 - positivo )** los números negativos trabajan en **complemento a 2**.  
* Si queremos que **verilog** entienda que las operaciones, las variables son con signo, se deben definir como variables con signo usando la palabra reservada **signed**, esto hará que se realicen extensiones de signo cuando se adaptan tamaños de distintas variables y las operaciones sean por lo tanto correctas (considerando el signo).

## Ejemplo1 

* En el siguiente ejemplo realizamos un desplazamiento a la derecha un tanto especial (**>>>**) ya que se le indica que el desplazamiento debe considerar el signo y debe introducir un 1 o un 0 por la izquierda en función de si el número original era positivo o negativo.

![01](./01_imagenes/Semana4/01.png)

* usamos **Scriptcomunicator** para capturar el dato enviado por el puerto serie, definimos la captura como **int8** para que trate la captura como un número con signo, o **uint8** si quisieramos tratarlo sin signo.  

 ![01](./02_videos/Semana4/01.gif)  
