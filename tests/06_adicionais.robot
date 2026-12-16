*** Settings ***
Resource         ../resources/keywords/common.resource
Test Setup       Abrir Logado
Test Teardown    Close All Browsers
Test Tags        RF-06    positivo

*** Test Cases ***
CT-025 Imagens dos produtos carregam
    [Tags]    CT-025    media
    Wait Until Keyword Succeeds    10s    500ms    Todas As Imagens Carregadas
    ${srcs}=    Execute Javascript    return Array.from(document.querySelectorAll('.inventory_item_img img')).map(i => i.src)
    List Should Not Contain Duplicates    ${srcs}

CT-026 Total do pedido confere com os itens
    [Tags]    CT-026    alta
    Adicionar Produto    ${BACKPACK}
    Adicionar Produto    ${BIKE_LIGHT}
    Abrir Carrinho
    ${precos}=    Obter Precos
    Length Should Be    ${precos}    2
    Iniciar Checkout
    Preencher Dados    Alishba    Tester    12345
    Continuar Checkout
    Revisao Aberta
    ${subtotal}=    Valor Do Elemento    css:.summary_subtotal_label
    ${taxa}=    Valor Do Elemento    css:.summary_tax_label
    ${total}=    Valor Do Elemento    css:.summary_total_label
    ${soma}=    Evaluate    round(sum($precos), 2)
    Should Be Equal As Numbers    ${subtotal}    ${soma}    precision=2
    ${esperado}=    Evaluate    round($soma + $taxa, 2)
    Should Be Equal As Numbers    ${total}    ${esperado}    precision=2

*** Keywords ***
Todas As Imagens Carregadas
    ${ok}=    Execute Javascript    const i = Array.from(document.querySelectorAll('.inventory_item_img img')); return i.length > 0 && i.every(x => x.complete && x.naturalWidth > 0);
    Should Be True    ${ok}
