# 📁 Diretório de Recursos (Resources)

Este diretório contém os **recursos reutilizáveis** do projeto.

## 🎯 Por que usar Resources?

Resources permitem:
- ✅ Reutilizar código entre diferentes testes
- ✅ Manter o projeto organizado
- ✅ Facilitar manutenção
- ✅ Separar responsabilidades

## 📂 Estrutura

```
resources/
├── pages/           # Page Objects (locators + ações básicas)
├── keywords/        # Keywords de negócio (fluxos completos)
└── variables/       # Variáveis centralizadas
```

## 📖 Entendendo cada pasta

### 📄 `pages/` - Page Objects

O que vai aqui:
- **Locators** (identificadores dos elementos)
- **Keywords básicas** de interação com a página

```
pages/
└── login_page.robot
    ├── Locators: ${INPUT_USUARIO}, ${BOTAO_LOGIN}
    └── Keywords: Preencher Campo Usuário, Clicar Botão
```

### 📄 `keywords/` - Keywords de Negócio

O que vai aqui:
- **Fluxos completos** que combinam ações
- **Keywords de alto nível** que representam ações do usuário

```
keywords/
└── login_keywords.robot
    ├── Fazer Login Válido
    ├── Verificar Erro de Login
    └── Realizar Login Completo
```

### 📄 `variables/` - Variáveis

O que vai aqui:
- **URLs** e configurações
- **Dados de teste** (usuários, senhas)
- **Timeouts** e esperas
- **Mensagens** esperadas

```
variables/
└── variables.robot
    ├── ${URL} = https://www.saucedemo.com/
    ├── ${USUARIO_VALIDO} = standard_user
    └── ${TIMEOUT_PADRAO} = 10s
```

## 🔄 Fluxo de Uso

```
┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│   Teste     │ ──▶ │   Keywords   │ ──▶ │    Pages    │
│             │     │  de Negócio  │     │   Objects   │
└─────────────┘     └──────────────┘     └─────────────┘
       │                   │                    │
       │                   │                    │
       ▼                   ▼                    ▼
   "Fazer Login     "Realizar Login     "Preencher Campo"
    Válido"          Completo"          
```

## 💡 Como criar um novo recurso

### 1. Nova página? → Crie em `pages/`

```robotframework
*** Settings ***
Library    SeleniumLibrary
Resource   ../variables/variables.robot

*** Variables ***
${SEU_LOCATOR}    id:elemento

*** Keywords ***
Sua Ação
    Wait Until Element Is Visible    ${SEU_LOCATOR}
    Click Element    ${SEU_LOCATOR}
```

### 2. Novo fluxo? → Crie em `keywords/`

```robotframework
*** Settings ***
Resource    ../pages/sua_pagina.robot

*** Keywords ***
Seu Fluxo Completo
    [Arguments]    ${argumento}
    Passo 1
    Passo 2
    Passo 3
```

### 3. Novas variáveis? → Adicione em `variables/`

```robotframework
*** Variables ***
${NOVA_VARIAVEL}    valor
```

---

<p align="center">
  <b>🔧 Recursos bem organizados = Testes fáceis de manter!</b>
</p>
