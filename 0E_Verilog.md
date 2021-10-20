Vamos a explicar conceptos vistos en la siguiente colección:

[**Colección Curso Semana6**](./A3_Colecciones/Semana6.zip)     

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

* En la lista de **sensibilidad de un procedimiento @always** no podemos tener una misma señal que reaccione a un flanco de subida y a la vez a un flanco de bajada **( always @(posedge clk or negedge clk)  )** ya que cuando se sintetiza un biestable, este solo puede reaccionar a un flanco de subida o de bajada.  
* Una forma de crear un biestable que reaccione tanto a un flanco de subida como de bajada podría ser crear un biestable D de doble ratio DDR tomando dos bloques @always distintos como vemos en la siguiente figura.  
 
![03](./01_imagenes/Semana6/03.png)  
![03a](./01_imagenes/Semana6/03a.png)  

* Cuando se intenta sintetizar una descripción realizada en verilog, se busca una correlación con las librerías de los componentes que se soportan y si no se encuentra un componente con el cual relacionar nuestra descripción verilog, la síntesis no será correcta y no se podrá realizar o el comportamiento será incorrecto.  
* Cuando en un procedimiento **@always** estamos introduciendo una **señal asíncrona** en la lista de sensibilidad, esta tiene que **ser congruente con la acción a tomar** cuando ocurra dicha señal asíncrona o no se sintetizará, por ejemplo si la **señal asíncrona** se produce cuando aparece un **flanco de bajada** de la señal **rst_n**, la condición buscada dentro if() **no puede ser  if(rst)** ya que si lo que la disparó fue el flanco de bajada, se supone que la señal asíncrona ahora debe estar a 0 no a 1 (sería incongruente) por lo que si la acción a realizar fuera if(rst_n) haz X,  esta al ser incongruente no se sintetizaría, daría un error ya que no se podría encontrar un bloque a sintetizar que hiciese esta incongruencia. 
* Podemos ver distintos módulos que se pueden instanciar en lattice en el siguiente enlace:
 [SB lattice](https://github.com/jospicant/FPGA_verilog_WMX/blob/main/00_Documentos/manuales/SBTICETechnologyLibrary201602_INSTANCIAR.pdf)  

![04](./01_imagenes/Semana6/04.png)  

## Flanco de subida  
* Aprovechando la virtud del biestable D para recordar el dato que tenía anteriormente y poder compararlo con el que tiene actualmente, osea, comparando lo que tiene a la salida y a la entrada del biestable D, podemos saber si se ha producido un flanco de subida, ya que sí antes ( un ciclo de reloj antes) había un 0 y ahora en el momento actual hay un 1, es pq se ha producido un flanco de subida.
* Podemos crear un tic de duración el periodo del reloj cuando se de la condición indicada mediante la asignación **assign** y el circuito combinacional adecuado, en este caso si se cumple  in=1 y salida=0  => que equivale a una AND de in y Q negada.  

![07](./01_imagenes/Semana6/07.png)  

* Podemos verlo gráficamente como:  

![07a](./01_imagenes/Semana6/07a.png)  

## Flanco de bajada.  
* Podemos de igual forma crear un tic de duración el ancho del periodo del reloj cuando se produzca un flanco de bajada.
* Cuando a la salida del biestable tengamos un 1 y  a la entrada un 0 será porque ha habido un flanco de bajada.  

![06](./01_imagenes/Semana6/06.png)

## Detección por cambio (flanco de subida o de bajada )

* De igual forma usando una or exclusiva podemos detectar cambio por flanco de subida o bajada sin especificar cual, solo que ha habido cambio.  
* podemos verlo más gráficamente en la siguiente figura 

![07b](./01_imagenes/Semana6/07b.png)    

* O usando la descripción en verilog.  

![08](./01_imagenes/Semana6/08.png)  

* Podríamos crear un módulo que incluyese todas las detecciones por flanco/cambio posibles.  

![09](./01_imagenes/Semana6/09.png)  

# Entrada de PULL-UP  

* Podemos configurar las entradas con resistencias de PULL-UP creando así un módulo que contenga dicha resistencia de PULL-UP, quedando un módulo de entrada como el de la figura siguiente:

![10](./01_imagenes/Semana6/10.png)  

* Para crear dicho módulo, se debe usar las instancias propias de lattice que hacen referencia al bloque SB_IO, en el ejemplo siguiente vemos como instanciar el módulo SB_IO con los parámetros correctos y configuraciones necesarias para crear una resistencia PULL-UP **en un pin físico de entrada concreto**.  

![11](./01_imagenes/Semana6/11.png)  

* Deberíamos ir al datasheet de la FPGA usada para ver como se debe instanciar/configurar el módulo SB_IO. en las dos figuras siguientes tenemos parte de la información necesaria para ello:  

 
![12](./01_imagenes/Semana6/12.png)  
![12_SB_IO](./01_imagenes/Semana6/12_SB_IO.png)  

## Duplicando hardware con el uso de "generate... endgenerate"

* Una vez conseguido crear un módulo con un pin con resistencia de PULL-UP, podemos crear por ejemplo un módulo para 8  pines con resistencia de PULL-UP, esto se puede crear de una forma fácil usando **genetare ... endgenerate** en verilog para lo cual tendremos que definir una **variable del tipo  genvar ( ejemplo: genvar i )** que será usada en un for para hacer la duplicación de X i veces de un módulo donde solo se cambia el valor de i, podemos ver el ejemplo en las 2 imágenes siguientes:  

![13](./01_imagenes/Semana6/13.png)  
![13a](./01_imagenes/Semana6/13a.png)

* Otra forma, fácil de hacer si el número de módulos a repetir es bajo, es duplicar y enlazar gráficamente los módulos, haciendo por ejemplo un módulo de 4 entradas uniendo 4 de 1 pin y luego crear el de 8 uniendo 2 de 4, lo podemos ver en las 2 figuras siguientes:  

![13b](./01_imagenes/Semana6/13b.png)  
![13c](./01_imagenes/Semana6/13c.png)  

* Podemos ver una buena documentación complementaria del uso de **Entradas y Pulsadores** del Github de nuestro gran **Obijuan** expuestos a continuación, con enlace al vídeo explicativo sobre la sincronización de señales asíncronas que deben sincronizarse con el reloj del sistema. 

[Entradas y Pulsadores Obijuan](https://github.com/Obijuan/Cuadernos-tecnicos-FPGAs-libres/wiki/CT.10:-Entradas-y-pulsadores#ejemplo-3-error-no-wire-found-for-port-package_pin)    
[Video Sincronización](https://www.youtube.com/watch?v=lTEmB7vP8WI&list=PLmnz0JqIMEzVo7w2pv6Q04QgRaBTkqR30&index=48)  

* Podemos ver la colección **IceInputs** con interesantes módulos  
![14a](./01_imagenes/Semana6/14a.png)  
* Dentro de la colección podemos ver un **módulo sincronizador**, encargado de recoger una señal que entra de forma asíncrona y se sincroniza ( se engancha al ritmo del reloj del sistema ) con el reloj del sistema. 
* Esta sincronización no es más que el uso de **dos biestables en serie**, esto lo podemos realizar mediante código de verilog  o uniendo 2 biestables D de las librerías creadas en FPGAwars o propias.  
 
![15](./01_imagenes/Semana6/15.png)  
![15a](./01_imagenes/Semana6/15a.png)  
![15b](./01_imagenes/Semana6/15b.png)  

* Otro módulo imprescindible en la entrada de datos desde el mundo exterior, será el módulo **antirebotes**, módulo necesario si se emplean entradas de las señales de **tipo mecánico**, las cuales producirán **microimpulsos** que deben ser filtrados y corregidos por antirebote.  
* Podemos ver el módulo de una de las librerias de  FPGAWars y el esquema de su funcionamiento  en las siguientes figuras
![16](./01_imagenes/Semana6/16.png)   
![16a](./01_imagenes/Semana6/16a.png)  

* Un sistema **antirebotes** puede ser realizado como en la figura siguiente donde se emplea un **bloque detector de flancos**, donde si se detectan flancos bien de subida o bajada significa que la señal no está estable, mientras se detecten flancos de subida/bajada se resetará un contador en este caso calculado para que a una frecuencia de reloj de 12 Mhz se produzca overflow a los 5.5ms, por lo que, si pasan 5.5ms sin resetearse el contador, consideraremos que la entrada es estable y capturaremos la señal de entrada como válida usando un biestable D.
* En función del pulsador/interruptor mecánico usado la duración del antirebote puede ser necesaria que sea mayor y se podría cambiar el contador por un contador mayor que nos garantice más tiempo para asegurarnos de la señal estable.

![17](./01_imagenes/Semana6/17.png)

* Si **no usásemos un circuito sincronizador + antirebote** como en el esquema que vemos a continuación, si intentásemos contar los pulsos producidos por un pulsador, veríamos que el contador realizaría cuentas incorrectas **(detectaría ráfagas de pulsos)**.

![18](./01_imagenes/Semana6/18.png) 

* Sin embargo si añadimos un módulo que **contiene la sincronización y antirebote** la cuenta se realiza de forma correcta. 

![19](./01_imagenes/Semana6/19.png)

* El código verilog del **sincronizador y circuito antirebote** lo podemos ver en la siguiente figura. 

![20](./01_imagenes/Semana6/20.png)





