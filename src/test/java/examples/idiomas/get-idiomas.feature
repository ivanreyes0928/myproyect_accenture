Feature: Consulta de idioma (GET /idiomas/{id})
# Pruebas para el endpoint GET según openapi.yml

Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * header Content-Type = 'application/json'
    # Crear un idioma de prueba para consultar (setup)
    * def idiomaBody = { idioma: 'Portugués', descripcion: 'Idioma hablado en Brasil y Portugal' }
    Given path '/idiomas'
    And request idiomaBody
    When method post
    Then status 201
    * def idiomaId = response.id
    * match idiomaId == '#number'

Scenario: Validar status 200 y tipos de datos en la respuesta
    Given path '/idiomas', idiomaId
    When method get
    Then status 200
    # Validar tipos de datos en la respuesta
    * match response == { id: '#number', idioma: '#string', descripcion: '#string' }

Scenario: Validar status 200 y solo el valor del id en la respuesta
    Given path '/idiomas', idiomaId
    When method get
    Then status 200
    # Validar solo el id
    * match response.id == idiomaId
