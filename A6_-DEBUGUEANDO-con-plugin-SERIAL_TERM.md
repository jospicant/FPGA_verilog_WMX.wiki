## ¿Cómo DEBUGEAR por el puerto serie usando el plugin SERIAL_TERM?

* Nuestra Alhambra II (otras FPGAS con chip FTDI también ) tiene dos puertos serie predefinidos:

  * Un puerto serie a través del cual se instala el **bitStream** creado al sintetizar un proyecto. En **Administración de dispositivos** en **libusb USB Devices** aparece como **Alhambra II v1.0A-B07-417 (Interface0)** (**Interface0 --> cargar el bitStream**).
  * Un puerto serie que se crea por un puerto COM_X cuyas patillas de **Transmisión TX y Recepción RX** tienen su pin asociado en Icestudio y se puede usar para transmitir y recibir datos usando un módulo serie de IceStudio. **(Interface 1 --> puerto comunicaciones COM_X )**

* Las versión 0.7.1 de Icestudio ofrece un **plugin** llamado **SERIAL TERM** ( Se puede desplegar pulsando en las rayitas que hay en la esquina inferior izquierda del aplicativo de IceStudio).

* Se puede configurar el puerto COM_X donde se haya detectado el COM_X de la FPGA y recibir-transmitir datos por dicho COM.

* **Nota:** La recepción por **SERIAL TERM* muestra los datos recibidos en ASCII por lo que si se envía por ejemplo 0000_0000 en binario no se mostrará nada en pantalla, por otra parte sólo interpreta 8 bits por lo que no valdría para debuguear envíos de palabras mayores de 8 bits para ello se puede usar un software como **ScriptCommunicator**.

* **Ejemplo:** Se puede usar para debuguear la salida de un contador que se incrementa cada X sg, enviando el valor del contador convertido de **binario a ASCII** por el puerto serie y siendo capturado este por el terminal serie.

* Podemos ver el ejemplo en la siguiente imagen:

![contador](./01_imagenes/A6_serial_term/01_contador.png)



