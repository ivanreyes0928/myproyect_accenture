Feature: Actualización de idioma (PUT /idiomas/{id})
# Pruebas para el endpoint PUT según openapi.yml

Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * header Content-Type = 'application/json'
    # Crear un idioma de prueba para actualizar (setup)
    * def idiomaBody = { idioma: 'Italiano', descripcion: 'Idioma hablado en Italia' }
    Given path '/idiomas'
    And request idiomaBody
    When method post
    Then status 201
    * def idiomaId = response.id
    * match idiomaId == '#number'

Scenario: Actualizar un campo y validar status 200 y tipos de datos en la respuesta
    # Actualizar solo la descripción
    * def updateBody = { idioma: 'Italiano', descripcion: 'Idioma actualizado' }
    Given path '/idiomas', idiomaId
    And request updateBody
    When method put
    Then status 200
    # Validar tipos de datos en la respuesta
    * match response == { id: '#number', idioma: '#string', descripcion: '#string' }

Scenario: Actualizar un campo y validar status 200 y valores completos en la respuesta
    # Actualizar solo el idioma
    * def updateBody = { idioma: 'Italiano Modificado', descripcion: 'Idioma actualizado' }
    Given path '/idiomas', idiomaId
    And request updateBody
    When method put
    Then status 200
    # Validar valores exactos en la respuesta
    * match response == { id: '#number', idioma: 'Italiano Modificado', descripcion: 'Idioma actualizado' }

# Nota: Se recomienda limpiar los datos de prueba en un escenario de teardown si es necesario.
