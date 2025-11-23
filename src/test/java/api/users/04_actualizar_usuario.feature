Feature: Actualizar usuario

  Background:
    * url baseUrl
    * callonce read('02_registrar_usuario.feature')
    * def userId = karate.get('globalUserId')
    * def helper = call read('classpath:api/helpers/data_generator.js')
    * def nombre = helper.randomName()
    * def email = helper.randomEmail()
    * def password = helper.randomPassword()
    * def administrador = helper.randomAdministrador()

  Scenario: Actualizar usuario existente

    Given path 'usuarios', userId
    * def body =
      """
      {
        "nome": "#(nombre)",
        "email": "#(email)",
        "password": "#(password)",
        "administrador": "#(administrador)"
      }
      """
    * request body
    When method put
    Then status 200
    * match response.message == 'Registro alterado com sucesso'