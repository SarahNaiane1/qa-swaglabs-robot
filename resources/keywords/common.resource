*** Settings ***
Library      SeleniumLibrary    timeout=10s    run_on_failure=Capture Page Screenshot
Library      Collections
Variables    ../../variables/env.py
Resource     ../pages/login.resource
Resource     ../pages/inventory.resource
Resource     ../pages/cart.resource
Resource     ../pages/checkout.resource
Resource     ../pages/menu.resource

*** Variables ***
${BACKPACK}      sauce-labs-backpack
${BIKE_LIGHT}    sauce-labs-bike-light

*** Keywords ***
Abrir Aplicacao
    IF    'chrome' in $BROWSER.lower()
        ${opcoes}=    Opcoes Do Chrome
        Open Browser    ${BASE_URL}    ${BROWSER}    options=${opcoes}
    ELSE
        Open Browser    ${BASE_URL}    ${BROWSER}
    END
    Set Window Size    1366    900
    Wait Until Element Is Visible    id:login-button

Opcoes Do Chrome
    [Documentation]    Desliga o gerenciador de senhas e o aviso de senha vazada, que cobrem a pagina.
    ${opcoes}=    Evaluate    selenium.webdriver.ChromeOptions()    modules=selenium.webdriver
    ${prefs}=    Evaluate    {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False}
    Call Method    ${opcoes}    add_experimental_option    prefs    ${prefs}
    RETURN    ${opcoes}

Abrir Logado
    Should Not Be Empty    ${VALID_USER}    Defina a variavel de ambiente SAUCE_USER
    Should Not Be Empty    ${VALID_PASSWORD}    Defina a variavel de ambiente SAUCE_PASSWORD
    Abrir Aplicacao
    Fazer Login    ${VALID_USER}    ${VALID_PASSWORD}
    Pagina De Produtos Aberta

Abrir Com Item No Carrinho
    Abrir Logado
    Adicionar Produto    ${BACKPACK}

Abrir No Formulario De Checkout
    Abrir Com Item No Carrinho
    Abrir Carrinho
    Iniciar Checkout

Abrir Na Revisao Do Pedido
    Abrir No Formulario De Checkout
    Preencher Dados    Alishba    Mumtaz    12345
    Continuar Checkout
    Revisao Aberta