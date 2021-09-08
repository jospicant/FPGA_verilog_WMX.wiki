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
 Icepack   ***.asc --> *.bin**  
 IceUnpack ***.bin --> *.asc**  


 