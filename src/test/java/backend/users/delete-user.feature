@eliminarUsuario @regression
Feature: Eliminar usuarios

  Como administrador del sistema
  Quiero eliminar un usuario existente
  Para mantener actualizada la base de datos de usuarios

  Background:
    * url baseUrl
    * def schemas = call read('classpath:backend/users/schemas/user-schema.js')

  Scenario: Eliminar correctamente un usuario existente
    * def randomEmail = 'delete.user.' + java.util.UUID.randomUUID() + '@test.com'

    * def nuevoUsuario =
    """
    {
      "nome": "Usuario Eliminar QA",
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
    When method DELETE
    Then status 200
    And match response == schemas.respuestaMensaje
    And match response.message == 'Registro excluído com sucesso'

    Given path 'usuarios', userId
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'