*** Settings ***
Resource         ../resources/keywords/common.resource
Test Setup       Abrir Aplicacao
Test Teardown    Close All Browsers
Test Tags        RF-01    alta

*** Test Cases ***
CT-001 Login com credenciais validas
    [Tags]    CT-001    positivo
    Should Not Be Empty    ${VALID_USER}    Defina SAUCE_USER
    Fazer Login    ${VALID_USER}    ${VALID_PASSWORD}
    Pagina De Produtos Aberta

CT-002 Login com usuario invalido e senha valida
    [Tags]    CT-002    negativo
    Should Not Be Empty    ${VALID_PASSWORD}    Defina SAUCE_PASSWORD
    Fazer Login    invalid_user    ${VALID_PASSWORD}
    Erro Deve Conter    Username and password do not match
    Login Nao Realizado

CT-003 Login com usuario valido e senha invalida
    [Tags]    CT-003    negativo
    Should Not Be Empty    ${VALID_USER}    Defina SAUCE_USER
    Fazer Login    ${VALID_USER}    invalid_password
    Erro Deve Conter    Username and password do not match
    Login Nao Realizado

CT-004 Login com usuario e senha invalidos
    [Tags]    CT-004    negativo
    Fazer Login    invalid_user    invalid_password
    Erro Deve Conter    Username and password do not match
    Login Nao Realizado

CT-005 Login sem credenciais
    [Tags]    CT-005    borda
    Click Button    id:login-button
    Erro Deve Conter    Epic sadface: Username is required
    Login Nao Realizado