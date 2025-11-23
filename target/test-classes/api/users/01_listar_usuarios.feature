Feature: Listar usuarios

  Background:
    * url baseUrl

  Scenario: Obtener lista de usuarios
    Given path 'usuarios'
    When method get
    Then status 200
    * match each response.usuarios contains { nome: '#string', email: '#string', _id: '#string', password: '#string', administrador: '#string'}

  Scenario: Obtener lista de usuarios con url incorrecta
    Given path 'usuarioss'
    When method get
    Then status 405
    * match response.message == 'Não é possível realizar GET em /usuarioss. Acesse https://serverest.dev para ver as rotas disponíveis e como utilizá-las.'
    