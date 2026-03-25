*** Settings ***
Library     Browser
Variables   locators.py

*** Keywords ***
Abrir navegador
    New Browser    chromium    headless=False
    New Context    ignoreHTTPSErrors=True    viewport={'width': 1600, 'height': 900}

Fechar navegador
    Close Browser

Acessar pagina de busca por emprestimo
    New Page    ${BUSCA_EMPRESTIMO_URL}
    Wait For Load State    domcontentloaded
    Wait For Elements State    ${AREA_RESULTADOS}    visible    20s

Validar que existem resultados da busca
    ${qtd}=    Get Element Count    ${LINKS_RESULTADOS}
    Log To Console    Quantidade de resultados encontrados: ${qtd}
    Should Be True    ${qtd} > 0

Abrir primeiro resultado da busca
    ${primeiro_resultado}=    Set Variable    xpath=(//main//a[@rel='bookmark' and contains(@href,'emprestimo')])[1]
    Wait For Elements State    ${primeiro_resultado}    visible    20s
    Click    ${primeiro_resultado}
    Wait For Load State    domcontentloaded
    Wait For Elements State    ${TITULO_ARTIGO}    visible    20s

Validar artigo aberto
    ${url}=    Get Url
    Should Contain    ${url}    emprestimo

    ${titulo}=    Get Text    ${TITULO_ARTIGO}
    Should Not Be Empty    ${titulo}