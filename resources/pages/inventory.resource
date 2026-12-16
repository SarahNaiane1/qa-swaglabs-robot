*** Keywords ***
Pagina De Produtos Aberta
    Wait Until Location Contains    /inventory.html
    Wait Until Element Is Visible    css:.inventory_list

Ordenar Por
    [Arguments]    ${valor}
    Select From List By Value    css:.product_sort_container    ${valor}

Obter Nomes
    ${els}=    Get WebElements    css:.inventory_item_name
    ${nomes}=    Evaluate    [e.text for e in $els]
    Should Not Be Empty    ${nomes}
    RETURN    ${nomes}

Obter Precos
    ${els}=    Get WebElements    css:.inventory_item_price
    ${precos}=    Evaluate    [float(e.text.replace('$', '')) for e in $els]
    Should Not Be Empty    ${precos}
    RETURN    ${precos}

Adicionar Produto
    [Arguments]    ${slug}
    Click Button    id:add-to-cart-${slug}
    Wait Until Element Is Visible    id:remove-${slug}

Contador Deve Ser
    [Arguments]    ${qtd}
    Wait Until Element Contains    css:.shopping_cart_badge    ${qtd}
    Element Text Should Be    css:.shopping_cart_badge    ${qtd}

Carrinho Deve Estar Sem Contador
    Wait Until Page Does Not Contain Element    css:.shopping_cart_badge
