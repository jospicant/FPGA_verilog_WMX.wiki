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
            "x": -1056,
            "y": -968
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
            "x": -1056,
            "y": -896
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
            "x": -200,
            "y": -896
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
            "x": -1056,
            "y": -832
          }
        },
        {
          "id": "0f2a6b09-ea1a-47f4-bd59-5c1ae3bde830",
          "type": "basic.info",
          "data": {
            "info": "\n![Modulo](https://github.com/jospicant/FPGA_verilog_WMX/wiki/Sevilla/Combinacional/02.png)\n\n\n",
            "readonly": true
          },
          "position": {
            "x": -960,
            "y": -1400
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
            "code": "// module votador ( a,b,c,z);\n// input a,b,c;\n// output z;\n\nassign z = (a&b) | (a&c) | (b&c);\n\n//endmodule\n\n",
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
            "x": -832,
            "y": -968
          },
          "size": {
            "width": 560,
            "height": 200
          }
        },
        {
          "id": "803f3618-ad54-43e8-b974-6a216b16d324",
          "type": "basic.info",
          "data": {
            "info": "**assign variable = expresión  **   Se crean circuitos **COMBINACIONALES**    \n* Todas las sentencias **assign** se ejecutan de forma concurrente\n* Suelen ponerse al inicio del módulo después de la asignación de las variables\n* Las asignaciones son de forma continua (como un combinacional), un cambio en la entrada produce un cambio en la salida\n* \n\n\n",
            "readonly": false
          },
          "position": {
            "x": -864,
            "y": -752
          },
          "size": {
            "width": 1024,
            "height": 104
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