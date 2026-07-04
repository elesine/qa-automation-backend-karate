@buscarUsuario @regression
Feature: Consultar usuario por identificador

  Como administrador del sistema
  Quiero buscar un usuario mediante su identificador
  Para verificar que la información registrada sea correcta

  Background:
    * url baseUrl
    * def schemas = call read('classpath:backend/users/schemas/user-schema.js')

  Scenario: Consultar un usuario existente por su ID
    * def randomEmail = 'search.user.' + java.util.UUID.randomUUID() + '@test.com'

    * def nuevoUsuario =
    """
    {
      "nome": "Usuario Consulta QA",
      "email": "#(randomEmail)",
      "password": "test123",
      "administrador": "false"
    }
    """

    Given path 'usuarios'
    And request nuevoUsuario
    When method POST
    Then status 201
    * def userId = response._id

    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response == schemas.usuario
    And match response._id == userId
    And match response.nome == 'Usuario Consulta QA'
    And match response.email == randomEmail
    And match response.administrador == 'false'