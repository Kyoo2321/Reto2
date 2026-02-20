Feature: Buscar usuario por ID

  Background:
    * url baseUrl
    * callonce read('02_registrar_usuario.feature')
    * def userId = karate.get('globalUserId')
    * def UserCreated = karate.get('UserCreated')
    
  Scenario: Buscar usuario id existente
    Given path 'usuarios', userId
    When method get
    Then status 200
    * match response ==
      """
      {
        _id: '#string',
        nome: '#string',
        email: '#string',
        password: '#string',
        administrador: '#string'
      }
      """
    * match response ==
      """
      {
        _id: '#(userId)',
        nome: '#(UserCreated.nome)',
        email: '#(UserCreated.email)',
        password: '#(UserCreated.password)',
        administrador: '#(UserCreated.administrador)'
      }
      """    
      
  Scenario: Buscar usuario id inexistente
    Given path 'usuarios', 'usuarioinexisten'
    When method get
    Then status 400
    * match response.message == 'Usuário não encontrado'