# El ScriptCommunicator, más flexible.

[Script Communicator descarga para Windows](https://scriptcommunicator.software.informer.com/download/)

Habíamos visto la posibilidad de **debuguear** enviando palabras de **8 bits** por un puerto Serie y con el propio plugin **SERIAL TERM** de IceStudio ver en ASCII lo que se enviaba por dicho puerto Serie.  

Vamos ahora a mostrar la capacidad de **ScriptCommunicator** cuyo software es bastante flexible permitiendo recibir palabras de 8, 16, 32 bits ... mostrarlas en ASCII, binario, hexadecimal, decimal... permitiéndonos esto tener un **debugueador** con más posibilidades que el plugin **SERIAL TERM** de IceStudio.

* **Ejemplo1** enviamos el valor de un **contador de 8 bits** por el puerto serie   


![01](./01_imagenes/A7_scriptcom/01.png)  


* Configuramos el puerto correcto del puerto Serie (**COM_X asignado a la interface1 de la Alhambra II**).   


![02](./01_imagenes/A7_scriptcom/02.png)  


* Como enviamos 8 bits sin signo, configuramos la recepción del dato como **uint8**  


![03](./01_imagenes/A7_scriptcom/03.png)  


* Conectamos y vemos como recibimos los datos de la cuenta del contador por el puerto serie  


![04](./01_imagenes/A7_scriptcom/04.png)  


* Hacemos lo mismo para un **contador ahora de 16 bits**   


![05](./01_imagenes/A7_scriptcom/05.png)  


* Ahora configuramos la recepción del dato del tipo **uint16** 16 bits sin signo y la recepción como **big-endian** esto en función si el primer byte que se recibe es el más significativo o el menos.  


![06](./01_imagenes/A7_scriptcom/06.png)  


* Podemos ver el resultado de la cuenta:  


![07](./01_imagenes/A7_scriptcom/07.png)  


* Ahora incrementamos a un contador de 32 bits:  


![08](./01_imagenes/A7_scriptcom/08.png)  

   
* Definimos el dato recibido como **uint32** 32 bits sin signo:  


![09](./01_imagenes/A7_scriptcom/09.png)  


* Observamos la cuenta que para 32 bits podría llegar a 2^32 -1:  


![10](./01_imagenes/A7_scriptcom/10.png)  

* Podemos ver un ejemplo donde se **convierte un número de 8bits en su complemento a 2** ( su número negativo) y usaremos ScriptCommunicator para **recibir datos con signo** ( en complemento a 2) 

![11](./01_imagenes/A7_scriptcom/11.png)  

* Configuramos ahora la recepción como un **número entero de 8 bits ( este se trata con signo)**.

![12](./01_imagenes/A7_scriptcom/12.png) 

* Podemos ver que el **Complemento a 2 del número 3** se corresponde con el **número negativo -3** 
![13](./01_imagenes/A7_scriptcom/13.png)  

* Hemos visto la versatibilidad de **ScriptCommunicator** para procesar los datos recibidos por un puerto serie y poder así aprovechar dicho programa para debuguear los datos que corren por nuestra FPGA de una forma sencilla.

* Los ejemplos aquí mostrados los podemos descargar de la colección siguiente:

[**Colección Curso Semana3**](./A3_Colecciones/Semana3.zip)  


