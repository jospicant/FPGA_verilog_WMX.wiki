# Biestable D  

* El biestable D es un elemento de memoria, que es capaz de almacenar un dato y si lo vemos temporalmente podemos ver que en la entrada del biestable tenemos el dato en el **momento actual** y en la salida tenemos el dato **en el momento pasado** un ciclo de reloj antes.  

![01](./01_imagenes/Semana6/01.png)  

* El Biestable D digamos que retrasa el dato una unidad de tiempo ( un ciclo de reloj ), esto matemáticamente representaría la función z^-1 usada mucho en filtros digitales, procesamiento de señales, control digital, etc.  

![02](./01_imagenes/Semana6/02.png)  

* En el siguiente ejemplo podemos ver la estructura de lo que  podría ser un filtro digital de paso bajo ( FPB ), donde los datos que se reciben de la señal de entrada se retrasan un ciclo de reloj y son sumados con los datos actuales.
* No vamos a entrar en la teoría de filtros digitales ni nada por el estilo, la intención aquí es solo mostrar la funcionalidad de un biestable más allá de poder almacenar un dato.  

![02a](./01_imagenes/Semana6/02a.png)

* El conjunto anterior formaría un bloque de un filtro de paso bajo.  

![02b](./01_imagenes/Semana6/02b.png)  

# Biestable de doble ratio DDR 

* En la lista de **sensibilidad de un procedimiento @always** no podemos tener una misma señal que reaccione a un flanco de subida y a la vez a un flanco de bajada ya que cuando se sintetiza un biestable, este solo puede reaccionar a un flanco de subida o de bajada.  
* Una forma de crear un biestable que reaccione tanto a un flanco de subida como de bajada podría ser crear un biestable D de doble ratio DDR tomando dos bloques @always distintos como vemos en la siguiente figura.  
 
![03](./01_imagenes/Semana6/03.png)  


![03a](./01_imagenes/Semana6/03a.png)
![04](./01_imagenes/Semana6/04.png)
![06](./01_imagenes/Semana6/06.png)
![07](./01_imagenes/Semana6/07.png)
![07a](./01_imagenes/Semana6/07a.png)
![07b](./01_imagenes/Semana6/07b.png)
![08](./01_imagenes/Semana6/08.png)
![09](./01_imagenes/Semana6/09.png)
![10](./01_imagenes/Semana6/10.png)
![11](./01_imagenes/Semana6/11.png)
![12](./01_imagenes/Semana6/12.png)
![12_SB_IO](./01_imagenes/Semana6/12_SB_IO.png)
![13](./01_imagenes/Semana6/13.png)
![13a](./01_imagenes/Semana6/13a.png)
![13b](./01_imagenes/Semana6/13b.png)
![13c](./01_imagenes/Semana6/13c.png)
![14](./01_imagenes/Semana6/14.png)
![14a](./01_imagenes/Semana6/14a.png)
![15](./01_imagenes/Semana6/15.png)
![15a](./01_imagenes/Semana6/15a.png)
![15b](./01_imagenes/Semana6/15b.png)
![16](./01_imagenes/Semana6/16.png)
![16a](./01_imagenes/Semana6/16a.png)
![17](./01_imagenes/Semana6/17.png)
![18](./01_imagenes/Semana6/18.png)
![19](./01_imagenes/Semana6/19.png)
![20](./01_imagenes/Semana6/20.png)





