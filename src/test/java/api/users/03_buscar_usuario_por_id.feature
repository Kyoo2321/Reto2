Feature: Buscar usuario por ID

  Background:
    * url baseUrl
    * callonce read('02_registrar_usuario.feature')
    * def userId = karate.get('globalUserId')
    * def UserCreated = karate.get('UserCreated')
    * def UserCreatednome = UserCreated.nome
    * def UserCreatedemail = UserCreated.email
    * def UserCreatedpass = UserCreated.password
    * def UserCreatedadmin = UserCreated.administrador

  Scenario: Buscar usuario id existente
    Given path 'usuarios', userId
    When method get
    Then status 200
    * match response == { _id: '#(userId)', nome: '#(UserCreatednome)', email: '#(UserCreatedemail)', password: '#(UserCreatedpass)', administrador: '#(UserCreatedadmin)'}
    * match response contains { nome: '#string', email: '#string', _id: '#string', password: '#string', administrador: '#string'}


  Scenario: Buscar usuario id inexistente
    Given path 'usuarios', 'usuarioinexisten'
    When method get
    Then status 400
    * match response.message == 'Usuário não encontrado'