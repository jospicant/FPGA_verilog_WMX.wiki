{
  "version": "1.2",
  "package": {
    "name": "",
    "version": "",
    "description": "",
    "author": "",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
    "graph": {
      "blocks": [
        {
          "id": "4771ba72-14c3-4a91-bee8-928d4cec5534",
          "type": "basic.input",
          "data": {
            "name": "a",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false
          },
          "position": {
            "x": -640,
            "y": -1600
          }
        },
        {
          "id": "e18c9b82-86ef-4ef8-bed2-c0487f446ad8",
          "type": "basic.input",
          "data": {
            "name": "b",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false
          },
          "position": {
            "x": -640,
            "y": -1512
          }
        },
        {
          "id": "3cac4d4e-14da-4f39-b00c-1ad89f4b4c5a",
          "type": "basic.output",
          "data": {
            "name": "z",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": -40,
            "y": -1512
          }
        },
        {
          "id": "b995f73d-f45e-42ac-8cd6-1001525092bc",
          "type": "basic.input",
          "data": {
            "name": "c",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false
          },
          "position": {
            "x": -640,
            "y": -1424
          }
        },
        {
          "id": "0f2a6b09-ea1a-47f4-bd59-5c1ae3bde830",
          "type": "basic.info",
          "data": {
            "info": "\n![Modulo](https://github.com/jospicant/FPGA_verilog_WMX/wiki/Sevilla/Combinacional/03.png)\n\n\n",
            "readonly": true
          },
          "position": {
            "x": -1040,
            "y": -1560
          },
          "size": {
            "width": 752,
            "height": 112
          }
        },
        {
          "id": "cb9724a3-44b5-43ec-a398-8f0c68e516bc",
          "type": "basic.code",
          "data": {
            "code": "//module votador(\n// input a,b,c, \n//output reg z)\n \n always @(a,b,c)\n  if(a==1)\n     if(b==1 || c==1)\n       z=1;\n     else \n       z=0;\n  else \n     if(b==1 && c==1)\n       z=1;\n     else\n       z=0;\n//endmodule\n",
            "params": [],
            "ports": {
              "in": [
                {
                  "name": "a"
                },
                {
                  "name": "b"
                },
                {
                  "name": "c"
                }
              ],
              "out": [
                {
                  "name": "z"
                }
              ]
            }
          },
          "position": {
            "x": -488,
            "y": -1608
          },
          "size": {
            "width": 368,
            "height": 256
          }
        },
        {
          "id": "eb50c72a-0a33-495f-8038-5f06cd155c3c",
          "type": "basic.info",
          "data": {
            "info": "## DESCRIPCIÓN PROCEDIMENTAl. always @(lista de sensibilidad)\n",
            "readonly": true
          },
          "position": {
            "x": -704,
            "y": -1672
          },
          "size": {
            "width": 784,
            "height": 40
          }
        },
        {
          "id": "0782a857-2772-49c2-98de-9883997b73c4",
          "type": "basic.info",
          "data": {
            "info": "\n* Permite el uso de estructuras de control ( if ..else...otras)\n* Es una descripción algorítmica igual que el software\n* Facilita crear funciones complejas\n",
            "readonly": true
          },
          "position": {
            "x": -504,
            "y": -1328
          },
          "size": {
            "width": 544,
            "height": 88
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "4771ba72-14c3-4a91-bee8-928d4cec5534",
            "port": "out"
          },
          "target": {
            "block": "cb9724a3-44b5-43ec-a398-8f0c68e516bc",
            "port": "a"
          }
        },
        {
          "source": {
            "block": "e18c9b82-86ef-4ef8-bed2-c0487f446ad8",
            "port": "out"
          },
          "target": {
            "block": "cb9724a3-44b5-43ec-a398-8f0c68e516bc",
            "port": "b"
          }
        },
        {
          "source": {
            "block": "b995f73d-f45e-42ac-8cd6-1001525092bc",
            "port": "out"
          },
          "target": {
            "block": "cb9724a3-44b5-43ec-a398-8f0c68e516bc",
            "port": "c"
          }
        },
        {
          "source": {
            "block": "cb9724a3-44b5-43ec-a398-8f0c68e516bc",
            "port": "z"
          },
          "target": {
            "block": "3cac4d4e-14da-4f39-b00c-1ad89f4b4c5a",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {}
}