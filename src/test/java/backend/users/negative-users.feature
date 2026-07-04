@negativo
Feature: Validaciones negativas de usuarios

  Como administrador del sistema
  Quiero validar respuestas de error al gestionar usuarios
  Para asegurar que la API controle datos inválidos o duplicados

  Background:
    * url baseUrl
    * def schemas = call read('classpath:backend/users/schemas/user-schema.js')

  @emailDuplicado
  Scenario: No permitir registrar un usuario con correo duplicado
    * def duplicateEmail = 'duplicate.user.' + java.util.UUID.randomUUID() + '@test.com'

    * def usuarioDuplicado =
    """
    {
      "nome": "Usuario Duplicado QA",
      "email": "#(duplicateEmail)",
      "password": "test123",
      "administrador": "false"
    }
    """

    Given path 'usuarios'
    And request usuarioDuplicado
    When method POST
    Then status 201

    Given path 'usuarios'
    And request usuarioDuplicado
    When method POST
    Then status 400
    And match response == schemas.respuestaMensaje
    And match response.message == 'Este email já está sendo usado'

  @usuarioInexistente
  Scenario: Retornar error al buscar un usuario inexistente
    Given path 'usuarios', 'ZZZZZZZZZZZZZZZZ'
    When method GET
    Then status 400
    And match response == { message: 'Usuário não encontrado' }