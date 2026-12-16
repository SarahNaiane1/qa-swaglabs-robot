*** Keywords ***
Clicar No Menu
    [Arguments]    ${id}
    Click Button    id:react-burger-menu-btn
    Wait Until Element Is Visible    id:${id}
    Wait For Condition    const m = document.querySelector('.bm-menu-wrap'); return m !== null && Math.abs(m.getBoundingClientRect().left) < 1;
    Click Element    id:${id}