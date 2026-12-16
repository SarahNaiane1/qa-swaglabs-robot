*** Settings ***
Resource         ../resources/keywords/common.resource
Test Setup       Abrir Logado
Test Teardown    Close All Browsers
Test Tags        RF-02    media    positivo

*** Test Cases ***
CT-006 Ordenar nomes de A a Z
    [Tags]    CT-006
    Ordenar Por    za
    Ordenar Por    az
    ${atual}=    Obter Nomes
    ${esperado}=    Evaluate    sorted($atual)
    Lists Should Be Equal    ${atual}    ${esperado}

CT-007 Ordenar nomes de Z a A
    [Tags]    CT-007
    Ordenar Por    za
    ${atual}=    Obter Nomes
    ${esperado}=    Evaluate    sorted($atual, reverse=True)
    Lists Should Be Equal    ${atual}    ${esperado}

CT-008 Ordenar precos do menor para o maior
    [Tags]    CT-008
    Ordenar Por    lohi
    ${atual}=    Obter Precos
    ${esperado}=    Evaluate    sorted($atual)
    Lists Should Be Equal    ${atual}    ${esperado}

CT-009 Ordenar precos do maior para o menor
    [Tags]    CT-009
    Ordenar Por    hilo
    ${atual}=    Obter Precos
    ${esperado}=    Evaluate    sorted($atual, reverse=True)
    Lists Should Be Equal    ${atual}    ${esperado}
