@actualizarUsuario @regression
Feature: Actualizar información de usuarios

  Como administrador del sistema
  Quiero actualizar la información de un usuario existente
  Para mantener sus datos actualizados

  Background:
    * url baseUrl
    * def schemas = call read('classpath:backend/users/schemas/user-schema.js')

  Scenario: Actualizar correctamente un usuario existente
    * def randomEmail = 'update.user.' + java.util.UUID.randomUUID() + '@test.com'
    * def updatedEmail = 'updated.user.' + java.util.UUID.randomUUID() + '@test.com'

    * def nuevoUsuario =
    """
    {
      "nome": "Usuario Original QA",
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

    * def usuarioActualizado =
    """
    {
      "nome": "Usuario Actualizado QA",
      "email": "#(updatedEmail)",
      "password": "updated123",
      "administrador": "false"
    }
    """

    Given path 'usuarios', userId
    And request usuarioActualizado
    When method PUT
    Then status 200
    And match response == schemas.respuestaMensaje
    And match response.message == 'Registro alterado com sucesso'

    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response == schemas.usuario
    And match response._id == userId
    And match response.nome == 'Usuario Actualizado QA'
    And match response.email == updatedEmail
    And match response.password == 'updated123'