*** Keywords ***
Fazer Login
    [Arguments]    ${user}    ${password}
    Input Text    id:user-name    ${user}
    Input Password    id:password    ${password}
    Click Button    id:login-button

Erro Deve Conter
    [Arguments]    ${texto}
    Wait Until Element Contains    css:[data-test="error"]    ${texto}

Login Nao Realizado
    ${url}=    Get Location
    Should Not Contain    ${url}    inventory
    Element Should Be Visible    id:login-button
