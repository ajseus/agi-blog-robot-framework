*** Settings ***
Resource    ../resources/keywords.robot
Suite Setup       Abrir navegador
Suite Teardown    Fechar navegador

*** Test Cases ***
Cenario 1 - Deve retornar resultados ao pesquisar por emprestimo
    [Documentation]    Valida que a busca por "emprestimo" retorna resultados no blog.
    Acessar pagina de busca por emprestimo
    Validar que existem resultados da busca

Cenario 2 - Deve abrir um artigo a partir dos resultados da busca
    [Documentation]    Valida a abertura de um artigo retornado pela busca.
    Acessar pagina de busca por emprestimo
    Validar que existem resultados da busca
    Abrir primeiro resultado da busca
    Validar artigo aberto