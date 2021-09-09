# Herramientas usadas para el proyecto de FPGAs libres

* Podemos ver el siguiente flujo para llegar desde un fichero en verilog *.v a la grabación en la FPGA:

1. Partimos del fichero ***.v ( verilog)** y mediante un **script de Síntesis** con **Yosys**  **(yosys -p "synth_ice40 _blif rot.blif" rot.v )** se genera un fichero ***.BLIF** 
2. Usando el fichero ***.pcf  Physical constrains** y **Script de Place and Route**  mediante **Aranche-pnr** **(aranche-pnr -d 1k rot.pcf rot.blif -o rpt-asc) se genera un fichero de texto  ***.asc de IceStorm**.
3. Mediante **Icepack** **(icepack rot.asc rot.bin  e iceprog rot.bin ) ** se genera el **FPGA Bit-Stream *.bin**  para la grabación de la FPGA

* **BLIF = Berkeley Logic Interchange Format** 

 `(Sintetizador Yosys + *.v) --> *.blif --> arachne-pnr (*.blif + *.pcf ) -->*.asc --> Icepack (*.bin)`

  Yosys            -->  Sintetizador  
  Icarus Verilog   -->  Simulador de Verilog  
  Gtkwave          -->  Visualizador de señales  
  Arachne-pnr      -->  Place and route

  ## Herramientas IceStorm
  Icepack, icebox, iceprog, icetime, chip databases

  ### Icepack / IceUnpack  
 `Icepack   *.asc --> *.bin    
   IceUnpack *.bin --> *.asc`  
 
 ### IceTime 
 Herramienta para el análisis temporal.  
 *.asc ---> netlist temporal ---> usado con analizadores temporales externos ---> se crean reportes temporales.

 ### IceBox
 Librería pyhthon  +  ciertas herramientas trabajando con  *.asc  y acceso a BD de dispositivos

 ### Iceprog
 Driver para FTDI

 ### IceMulti
 Herramienta para empaquetar múltiples bitStream ---> en una imagen ice40 multiboot

 ### IcePLL
 Herramienta para calcular los parámetros de configuración del PLL del Ice40

 ### IceBRAM
 Programa para intercambiar el contenido de las BRAM en un fichero IceStorm *.asc

 **BRAM ---> *.asc**
 
 Por ejemplo para cambiar el firmware en un SoC sin ejecutar la síntesis y el Place & route de nuevo.

 ### ChipDB
 IceStorm construye e instala 2 ficheros.  
 **chipdb-1k.txt**  
 **chipdb-8k.txt**  
 estos contienen información para **arachne-pnr** para poder diseñar y crear un fichero  ***.asc** sobre el cual generar el ***.bin** 

 


 