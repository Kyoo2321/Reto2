Feature: Registrar usuarios

  Background:
    * url baseUrl
    * def helper = call read('classpath:api/helpers/data_generator.js')
    * def nombre = helper.randomName()
    * def email = helper.randomEmail()
    * def password = helper.randomPassword()
    * def administrador = helper.randomAdministrador()

  Scenario: Registrar usuario válido

        Given path 'usuarios'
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
        * karate.set('UserCreated', body)
        When method post
        Then status 201
        * match response.message == "Cadastro realizado com sucesso"
        * match response._id != null
        * karate.set('globalUserId', response._id)

  Scenario: Registrar usuario invalido con email vacio

        Given path 'usuarios'
        * def body =
              """
              {
                "nome": "#(nombre)",
                "email": "",
                "password": "#(password)",
                "administrador": "#(administrador)"
              }
              """
        * request body
        When method post
        Then status 400
        * match response.email == "email não pode ficar em branco"

  Scenario: Registrar usuario invalido con nombre vacio

        Given path 'usuarios'
        * def body =
              """
              {
                "nome": "",
                "email": "#(email)",
                "password": "#(password)",
                "administrador": "#(administrador)"
              }
              """
        * request body
        When method post
        Then status 400
        * match response.nome == "nome não pode ficar em branco"

  Scenario: Registrar usuario con email no valido

        Given path 'usuarios'
        * def body =
              """
              {
                "nome": "#(nombre)",
                "email": "User2123.com",
                "password": "#(password)",
                "administrador": "#(administrador)"
              }
              """
        * request body
        When method post
        Then status 400
        * match response.email == "email deve ser um email válido"