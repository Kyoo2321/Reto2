Feature: Eliminar usuario

  Background:
    * url baseUrl
    * callonce read('02_registrar_usuario.feature')
    * def userId = karate.get('globalUserId')

  Scenario: Eliminar usuario existente

    Given path 'usuarios', userId
    When method delete
    Then status 200
    And match response.message == 'Registro excluído com sucesso'

  Scenario: Verificar usuario eliminado

    Given path 'usuarios', userId
    When method get
    Then status 400
    And match response.message == 'Usuário não encontrado'