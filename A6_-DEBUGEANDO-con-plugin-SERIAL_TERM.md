## ¿Cómo DEBUGEAR por el puerto serie usando el plugin SERIAL_TERM?

* Nuestra Alhambra II tiene dos puertos serie predefinidos:

  * Un puerto serie a través del cual se instala el **bitStream** creado al sintetizar un proyecto. En **Administración de dispositivos** en **libusb USB Devices** aparece como **Alhambra II v1.0A-B07-417 (Interface0)** (**Interface0 --> cargar el bitStream**).
  * Un puerto serie que se crea por un puerto COM_X cuyas patillas de **Transmisión TX y Recepción RX** tienen su pin asociado en Icestudio y se puede usar para transmitir y recibir datos usando un módulo serie de IceStudio. **(Interface 1 --> puerto comunicaciones COM_X )**

