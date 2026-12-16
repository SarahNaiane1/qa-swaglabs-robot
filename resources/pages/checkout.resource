*** Keywords ***
Preencher Dados
    [Arguments]    ${nome}    ${sobrenome}    ${cep}
    Input Text    id:first-name    ${nome}
    Input Text    id:last-name    ${sobrenome}
    Input Text    id:postal-code    ${cep}

Continuar Checkout
    Click Element    id:continue

Revisao Aberta
    Wait Until Location Contains    /checkout-step-two.html

Finalizar Pedido
    Click Button    id:finish
    Wait Until Location Contains    /checkout-complete.html

Valor Do Elemento
    [Arguments]    ${locator}
    ${texto}=    Get Text    ${locator}
    ${valor}=    Evaluate    float($texto.split('$')[-1])
    RETURN    ${valor}
