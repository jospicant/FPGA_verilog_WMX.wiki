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
          "id": "808d0bf2-b345-4a4a-bfe9-6a33271239e7",
          "type": "basic.output",
          "data": {
            "name": "d",
            "pins": [
              {
                "index": "0",
                "name": "LED0",
                "value": "45"
              }
            ],
            "virtual": false
          },
          "position": {
            "x": 600,
            "y": 48
          }
        },
        {
          "id": "926ef641-784e-4c97-85b5-c4645f3f0ac2",
          "type": "basic.input",
          "data": {
            "name": "sw1",
            "pins": [
              {
                "index": "0",
                "name": "SW1",
                "value": "34"
              }
            ],
            "virtual": false,
            "clock": false
          },
          "position": {
            "x": 144,
            "y": 64
          }
        },
        {
          "id": "1e8b44af-326e-4aa7-ad6f-5678bf7a9fa9",
          "type": "basic.output",
          "data": {
            "name": "e",
            "pins": [
              {
                "index": "0",
                "name": "LED1",
                "value": "44"
              }
            ],
            "virtual": false
          },
          "position": {
            "x": 592,
            "y": 160
          }
        },
        {
          "id": "e7d8ec9f-f1de-42e4-ab53-9ea603a8ab56",
          "type": "basic.input",
          "data": {
            "name": "sw2",
            "pins": [
              {
                "index": "0",
                "name": "SW2",
                "value": "33"
              }
            ],
            "virtual": false,
            "clock": false
          },
          "position": {
            "x": 144,
            "y": 208
          }
        },
        {
          "id": "0f44dda8-5aa7-472f-962c-7ff2733fb2ee",
          "type": "4bb43606d465b24ea663c7ee21a49b96e2ea4c26",
          "position": {
            "x": 392,
            "y": 120
          },
          "size": {
            "width": 96,
            "height": 96
          }
        },
        {
          "id": "216bc7d6-b922-41aa-ab8f-a9a5fce5ab7f",
          "type": "725b7e2cb9666b5ed3183537d9c898f096dab82a",
          "position": {
            "x": 144,
            "y": 136
          },
          "size": {
            "width": 96,
            "height": 64
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "926ef641-784e-4c97-85b5-c4645f3f0ac2",
            "port": "out"
          },
          "target": {
            "block": "0f44dda8-5aa7-472f-962c-7ff2733fb2ee",
            "port": "cd409b27-dc94-4656-850b-68e018176488"
          },
          "vertices": [
            {
              "x": 312,
              "y": 120
            }
          ]
        },
        {
          "source": {
            "block": "216bc7d6-b922-41aa-ab8f-a9a5fce5ab7f",
            "port": "3d584b0a-29eb-47af-8c43-c0822282ef05"
          },
          "target": {
            "block": "0f44dda8-5aa7-472f-962c-7ff2733fb2ee",
            "port": "17300a14-aa0f-439b-b272-3833a453a1e3"
          }
        },
        {
          "source": {
            "block": "e7d8ec9f-f1de-42e4-ab53-9ea603a8ab56",
            "port": "out"
          },
          "target": {
            "block": "0f44dda8-5aa7-472f-962c-7ff2733fb2ee",
            "port": "0b69e65c-e37c-4d08-a65c-c7ad70539519"
          }
        },
        {
          "source": {
            "block": "0f44dda8-5aa7-472f-962c-7ff2733fb2ee",
            "port": "609cb63d-5293-4fe0-896e-c75f0468bab8"
          },
          "target": {
            "block": "808d0bf2-b345-4a4a-bfe9-6a33271239e7",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "0f44dda8-5aa7-472f-962c-7ff2733fb2ee",
            "port": "780c05a3-0910-4a6b-a194-e500f317a9aa"
          },
          "target": {
            "block": "1e8b44af-326e-4aa7-ad6f-5678bf7a9fa9",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {
    "4bb43606d465b24ea663c7ee21a49b96e2ea4c26": {
      "package": {
        "name": "MisPuertas",
        "version": "1.0",
        "description": "Instancia de un módulo con puertas",
        "author": "José Picó",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "cd409b27-dc94-4656-850b-68e018176488",
              "type": "basic.input",
              "data": {
                "name": "a",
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
                "name": "d"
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
                "name": "e"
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
      }
    },
    "725b7e2cb9666b5ed3183537d9c898f096dab82a": {
      "package": {
        "name": "1",
        "version": "0.1",
        "description": "Un bit constante a 1",
        "author": "Jesus Arroyo",
        "image": "%3Csvg%20xmlns=%22http://www.w3.org/2000/svg%22%20width=%2233.632%22%20height=%2269.34%22%20viewBox=%220%200%2031.530464%2065.006656%22%3E%3Cpath%20d=%22M3.517%2012.015L19%200l12.53%202.863-10.012%2043.262-9.746-2.227%207.7-34.532L8.03%2016.38z%22%20fill=%22green%22%20fill-rule=%22evenodd%22/%3E%3Cpath%20d=%22M17.593%2043.464l7.822%2010.472-6.56%207.919%202.27%202.043m-5.14-20.179l-4.542%2010.473-10.345%202.043.757%203.32%22%20fill=%22none%22%20stroke=%22green%22%20stroke-width=%222.196%22%20stroke-linecap=%22round%22%20stroke-linejoin=%22round%22/%3E%3C/svg%3E"
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "3d584b0a-29eb-47af-8c43-c0822282ef05",
              "type": "basic.output",
              "data": {
                "name": ""
              },
              "position": {
                "x": 512,
                "y": 160
              }
            },
            {
              "id": "61331ec5-2c56-4cdd-b607-e63b1502fa65",
              "type": "basic.code",
              "data": {
                "code": "//-- Bit constante a 1\nassign q = 1'b1;\n\n",
                "params": [],
                "ports": {
                  "in": [],
                  "out": [
                    {
                      "name": "q"
                    }
                  ]
                }
              },
              "position": {
                "x": 168,
                "y": 112
              },
              "size": {
                "width": 256,
                "height": 160
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "61331ec5-2c56-4cdd-b607-e63b1502fa65",
                "port": "q"
              },
              "target": {
                "block": "3d584b0a-29eb-47af-8c43-c0822282ef05",
                "port": "in"
              }
            }
          ]
        }
      }
    }
  }
}