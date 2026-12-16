*** Keywords ***
Abrir Carrinho
    Click Element    css:.shopping_cart_link
    Wait Until Location Contains    /cart.html
    Wait Until Element Is Visible    id:checkout
    Wait Until Element Is Visible    id:continue-shopping

Remover Produto
    [Arguments]    ${slug}
    Click Button    id:remove-${slug}
    Wait Until Page Does Not Contain Element    id:remove-${slug}

Iniciar Checkout
    Click Button    id:checkout
    Wait Until Location Contains    /checkout-step-one.html
    Wait Until Element Is Visible    id:first-name