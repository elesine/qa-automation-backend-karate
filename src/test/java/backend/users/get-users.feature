@listarUsuarios @smoke
Feature: Consultar usuarios registrados

  Como administrador del sistema
  Quiero consultar la lista de usuarios registrados
  Para conocer los usuarios disponibles en la plataforma

  Background:
    * url baseUrl
    * def schemas = call read('classpath:backend/users/schemas/user-schema.js')

  Scenario: Listar todos los usuarios correctamente
    Given path 'usuarios'
    When method GET
    Then status 200
    And match response == schemas.listaUsuarios
    And match each response.usuarios == schemas.usuario