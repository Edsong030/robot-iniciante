# 📁 Diretório de Testes

Este diretório contém os **casos de teste** do projeto.

## 📝 Arquivos

| Arquivo | Descrição |
|---------|-----------|
| `login_test.robot` | Testes de login (positivos e negativos) |
| `__init__.robot` | Configurações globais da suíte |

## 🎯 Como Criar Novos Testes

### 1. Crie um novo arquivo .robot

```robotframework
*** Settings ***
Documentation    Descrição dos seus testes
Resource         ../resources/keywords/login_keywords.robot

*** Test Cases ***
Meu Primeiro Teste
    [Documentation]    O que este teste faz
    [Tags]    smoke
    
    # Seus passos aqui
```

### 2. Estrutura de um Caso de Teste

```robotframework
Nome do Teste
    [Documentation]    Explica o que o teste faz
    [Tags]             tag1    tag2
    [Setup]            Keyword de preparação (opcional)
    
    # Passos do teste
    Passo 1
    Passo 2
    Passo 3
    
    [Teardown]         Keyword de limpeza (opcional)
```

### 3. Tags Úteis

| Tag | Quando usar |
|-----|-------------|
| `smoke` | Testes críticos |
| `login` | Funcionalidade de login |
| `positivo` | Happy path |
| `negativo` | Cenários de erro |
| `regressao` | Testes de regressão |
| `lento` | Testes demorados |

## 💡 Dicas

1. **Nomes descritivos**: Use nomes que expliquem o que está sendo testado
2. **Documente sempre**: Use [Documentation] em todos os testes
3. **Use tags**: Facilita filtrar e executar grupos específicos
4. **Um teste = uma validação**: Não teste muitas coisas no mesmo caso
5. **Setup e Teardown**: Use para preparar e limpar o ambiente

## 🔗 Recursos Disponíveis

Você pode usar todas as keywords de:

- `../resources/keywords/login_keywords.robot` - Keywords de negócio
- `../resources/pages/login_page.robot` - Keywords da página
- `../resources/variables/variables.robot` - Variáveis globais

---

<p align="center">
  <b>📖 Leia os comentários nos arquivos .robot para aprender mais!</b>
</p>
