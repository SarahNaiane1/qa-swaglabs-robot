*** Settings ***
Resource         ../resources/keywords/common.resource
Test Teardown    Close All Browsers
Test Tags        RF-04    media    positivo

*** Test Cases ***
CT-016 Botao About
    [Tags]    CT-016    externo
    [Setup]    Abrir Logado
    Clicar No Menu    about_sidebar_link
    Wait Until Location Contains    saucelabs.com    timeout=20s

CT-017 Logout
    [Tags]    CT-017
    [Setup]    Abrir Logado
    Clicar No Menu    logout_sidebar_link
    Wait Until Element Is Visible    id:login-button
    Location Should Be    ${BASE_URL}/

CT-018 Reset App State
    [Tags]    CT-018
    [Setup]    Abrir Com Item No Carrinho
    Contador Deve Ser    1
    Clicar No Menu    reset_sidebar_link
    Carrinho Deve Estar Sem Contador
