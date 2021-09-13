{
  "version": "1.2",
  "package": {
    "name": "MisPuertas",
    "version": "1.0",
    "description": "Instancia de un módulo con puertas",
    "author": "José Picó",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
    "graph": {
      "blocks": [
        {
          "id": "cd409b27-dc94-4656-850b-68e018176488",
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
            "x": 296,
            "y": 144
          }
        },
        {
          "id": "17300a14-aa0f-439b-b272-3833a453a1e3",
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
            "x": 296,
            "y": 208
          }
        },
        {
          "id": "609cb63d-5293-4fe0-896e-c75f0468bab8",
          "type": "basic.output",
          "data": {
            "name": "d",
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
            "x": 1040,
            "y": 216
          }
        },
        {
          "id": "0b69e65c-e37c-4d08-a65c-c7ad70539519",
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
            "x": 296,
            "y": 272
          }
        },
        {
          "id": "780c05a3-0910-4a6b-a194-e500f317a9aa",
          "type": "basic.output",
          "data": {
            "name": "e",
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
            "x": 1040,
            "y": 280
          }
        },
        {
          "id": "a4cd3299-3bcc-46ed-8b16-8932a26ab575",
          "type": "basic.code",
          "data": {
            "code": "//@include puertas.v\n\npuertas MisPuertas(.A(a),.B(b),.C(c),.D(d),.E(e));\n",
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
                  "name": "d"
                },
                {
                  "name": "e"
                }
              ]
            }
          },
          "position": {
            "x": 488,
            "y": 224
          },
          "size": {
            "width": 488,
            "height": 96
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "cd409b27-dc94-4656-850b-68e018176488",
            "port": "out"
          },
          "target": {
            "block": "a4cd3299-3bcc-46ed-8b16-8932a26ab575",
            "port": "a"
          }
        },
        {
          "source": {
            "block": "17300a14-aa0f-439b-b272-3833a453a1e3",
            "port": "out"
          },
          "target": {
            "block": "a4cd3299-3bcc-46ed-8b16-8932a26ab575",
            "port": "b"
          },
          "vertices": [
            {
              "x": 424,
              "y": 248
            }
          ]
        },
        {
          "source": {
            "block": "0b69e65c-e37c-4d08-a65c-c7ad70539519",
            "port": "out"
          },
          "target": {
            "block": "a4cd3299-3bcc-46ed-8b16-8932a26ab575",
            "port": "c"
          }
        },
        {
          "source": {
            "block": "a4cd3299-3bcc-46ed-8b16-8932a26ab575",
            "port": "d"
          },
          "target": {
            "block": "609cb63d-5293-4fe0-896e-c75f0468bab8",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "a4cd3299-3bcc-46ed-8b16-8932a26ab575",
            "port": "e"
          },
          "target": {
            "block": "780c05a3-0910-4a6b-a194-e500f317a9aa",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {}
}