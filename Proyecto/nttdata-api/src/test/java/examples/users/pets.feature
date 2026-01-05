Feature: sample karate test script
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url 'https://petstore.swagger.io/v2'

  Scenario Outline: Añadir una mascota a la tienda
    * def pet =
      """
      {
        "id": <id>,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "<name>",
        "photoUrls": [
          "string"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "<status>"
      }
      """

    Given path 'pet'
    And header accept = 'application/json'
    And header Content-Type = 'application/json'
    And request pet
    When method post
    Then status <expectedStatus>
    And match response.name == '<expectedName>'
    And match response.status == '<expectedResponseStatus>'

    Examples:
    | read('pets.json') |

  Scenario Outline: Consultar la mascota ingresada previamente (Búsqueda por ID)
    Given path 'pet/<id>'
    And header accept = 'application/json'
    When method get
    Then status <expectedStatus>
    And match response.name == '<expectedName>'
    And match response.status == '<expectedResponseStatus>'

    Examples:
    | read('pets.json') |

  Scenario Outline: Actualizar el nombre de la mascota y el estatus de la mascota a "sold"
    * def updatedPet =
      """
      {
        "id": <id>,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "<name>Updated",
        "photoUrls": [
          "string"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "sold"
      }
      """

    Given path 'pet'
    And header accept = 'application/json'
    And header Content-Type = 'application/json'
    And request updatedPet
    When method put
    Then status <expectedStatus>
    And match response.name == '<name>Updated'
    And match response.status == 'sold'

    Examples:
    | read('pets.json') |

  Scenario: Consultar la mascota modificada por estatus (Búsqueda por estatus)
    Given path 'pet/findByStatus'
    And param status = 'sold'
    And header accept = 'application/json'
    When method get
    Then status 200
    And match response == '#[]'
    And match each response[*].status == 'sold'
