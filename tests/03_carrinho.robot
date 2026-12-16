*** Settings ***
Resource         ../resources/keywords/common.resource
Test Setup       Abrir Logado
Test Teardown    Close All Browsers
Test Tags        RF-03    alta

*** Test Cases ***
CT-010 Adicionar item ao carrinho
    [Tags]    CT-010    positivo
    Adicionar Produto    ${BACKPACK}
    Contador Deve Ser    1

CT-011 Nao permitir adicionar o mesmo item duas vezes
    [Tags]    CT-011    borda
    Adicionar Produto    ${BACKPACK}
    Page Should Not Contain Element    id:add-to-cart-${BACKPACK}
    Contador Deve Ser    1
    
CT-012 Ver descricao do item
    [Tags]    CT-012    positivo
    ${item}=    Set Variable    xpath://div[contains(@class,"inventory_item")][.//div[text()="Sauce Labs Backpack"]]
    ${desc}=    Get Text    ${item}//*[@data-test="inventory-item-desc"]
    Should Not Be Empty    ${desc}
    Click Element    xpath://div[contains(@class,"inventory_item_name") and text()="Sauce Labs Backpack"]
    Wait Until Location Contains    /inventory-item.html
    Element Text Should Be    css:.inventory_details_name    Sauce Labs Backpack
    Element Text Should Be    css:.inventory_details_desc    ${desc}

CT-013 Remover item do carrinho
    [Tags]    CT-013    positivo
    Adicionar Produto    ${BACKPACK}
    Abrir Carrinho
    Remover Produto    ${BACKPACK}
    Carrinho Deve Estar Sem Contador
    Page Should Not Contain Element    css:.cart_item

CT-014 Voltar aos produtos e adicionar mais itens
    [Tags]    CT-014    positivo
    Adicionar Produto    ${BACKPACK}
    Abrir Carrinho
    Click Button    id:continue-shopping
    Pagina De Produtos Aberta
    Adicionar Produto    ${BIKE_LIGHT}
    Contador Deve Ser    2

CT-015 Contador mostra a quantidade correta
    [Tags]    CT-015    positivo
    Adicionar Produto    ${BACKPACK}
    Adicionar Produto    ${BIKE_LIGHT}
    Contador Deve Ser    2
