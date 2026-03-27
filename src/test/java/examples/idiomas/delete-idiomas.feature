Feature: Eliminación de idioma (DELETE /idiomas/{id})
# Pruebas para el endpoint DELETE según openapi.yml

Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * header Content-Type = 'application/json'
    # Crear un idioma de prueba para eliminar (setup)
    * def idiomaBody = { idioma: 'Sueco', descripcion: 'Idioma hablado en Suecia' }
    Given path '/idiomas'
    And request idiomaBody
    When method post
    Then status 201
    * def idiomaId = response.id
    * match idiomaId == '#number'

Scenario: Eliminar idioma y validar status 204 sin body (vacío pero no null)
    Given path '/idiomas', idiomaId
    When method delete
    Then status 204
    # Validar que el body está vacío pero no es null
    * match response == ''

# Nota: Se recomienda limpiar los datos de prueba en un escenario de teardown si es necesario.
