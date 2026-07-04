@crearUsuario @smoke
Feature: Registrar usuarios

  Como administrador del sistema
  Quiero registrar un nuevo usuario con datos válidos
  Para que pueda utilizar la plataforma

  Background:
    * url baseUrl
    * def schemas = call read('classpath:backend/users/schemas/user-schema.js')

  Scenario: Registrar un usuario con datos válidos
    * def randomEmail = 'gretel.qa.' + java.util.UUID.randomUUID() + '@test.com'

    * def nuevoUsuario =
    """
    {
      "nome": "Gretel QA Test",
      "email": "#(randomEmail)",
      "password": "test123",
      "administrador": "true"
    }
    """

    Given path 'usuarios'
    And request nuevoUsuario
    When method POST
    Then status 201
    And match response == schemas.respuestaCreacion
    And match response.message == 'Cadastro realizado com sucesso'