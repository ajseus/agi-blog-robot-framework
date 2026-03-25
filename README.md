# Teste Técnico QA - Blog do Agi

Projeto de automação web desenvolvido com Robot Framework + Python + Browser Library.

## Objetivo
Automatizar cenários relevantes da funcionalidade de busca de artigos do Blog do Agi.

## Cenários automatizados

### Cenário 1
Deve retornar resultados ao pesquisar por "emprestimo"

Valida:
- acesso à página de busca por termo
- carregamento dos resultados
- existência de artigos relacionados ao termo pesquisado

### Cenário 2
Deve abrir um artigo a partir dos resultados da busca

Valida:
- abertura de um artigo retornado pela busca
- carregamento da página do artigo
- validação de URL e título principal

## Tecnologias utilizadas
- Python
- Robot Framework
- Browser Library

## Instalação

```bash
pip install -r requirements.txt
rfbrowser init