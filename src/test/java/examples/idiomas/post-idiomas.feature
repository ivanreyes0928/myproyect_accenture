Feature: Creación de idioma (POST /idiomas)
# Pruebas para el endpoint POST según openapi.yml

Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * header Content-Type = 'application/json'

Scenario: Validar status 201 y tipos de datos en la respuesta
    * def idiomaBody = { idioma: 'Alemán', descripcion: 'Idioma hablado principalmente en Alemania' }
    Given path '/idiomas'
    And request idiomaBody
    When method post
    Then status 201
    # Validar tipos de datos en la respuesta
    * match response == { id: '#number', idioma: '#string', descripcion: '#string' }

Scenario Outline: Validar status 201 y valores completos en la respuesta (solo id validar tipo de dato)
    * def idiomaBody = { idioma: '<idioma>', descripcion: '<descripcion>' }
    Given path '/idiomas'
    And request idiomaBody
    When method post
    Then status 201
    # Validar valores exactos y tipo de id
    * match response == { id: '#number', idioma: '<idioma>', descripcion: '<descripcion>' }

    Examples:
      | idioma     | descripcion                        |
      | Japonés    | Idioma hablado en Japón            |
      | Ruso       | Idioma hablado en Rusia            |

# Nota: Se recomienda limpiar los datos de prueba en un escenario de teardown si es necesario.
