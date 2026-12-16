*** Settings ***
Resource         ../resources/keywords/common.resource
Test Teardown    Close All Browsers
Test Tags        RF-05    alta

*** Test Cases ***
CT-019 Botao Checkout abre o formulario
    [Tags]    CT-019    positivo
    [Setup]    Abrir Com Item No Carrinho
    Abrir Carrinho
    Iniciar Checkout

CT-020 Cancelar volta ao carrinho
    [Tags]    CT-020    positivo
    [Setup]    Abrir No Formulario De Checkout
    Click Button    id:cancel
    Wait Until Location Contains    /cart.html

CT-021 Continuar sem preencher campos obrigatorios
    [Tags]    CT-021    negativo
    [Setup]    Abrir No Formulario De Checkout
    Continuar Checkout
    Erro Deve Conter    First Name is required
    Location Should Contain    /checkout-step-one.html

CT-022 Dados validos levam a revisao do pedido
    [Tags]    CT-022    positivo
    [Setup]    Abrir No Formulario De Checkout
    Preencher Dados    Alishba    Mumtaz    12345
    Continuar Checkout
    Revisao Aberta

CT-023 Finish exibe a confirmacao
    [Tags]    CT-023    positivo
    [Setup]    Abrir Na Revisao Do Pedido
    Finalizar Pedido
    Element Should Contain    css:.complete-header    Thank you for your order

CT-024 Back Home volta aos produtos
    [Tags]    CT-024    positivo
    [Setup]    Abrir Na Revisao Do Pedido
    Finalizar Pedido
    Click Button    id:back-to-products
    Pagina De Produtos Aberta
