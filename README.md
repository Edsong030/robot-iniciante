# 🤖 Robot Framework QA - Projeto Didático

[![Robot Framework](https://img.shields.io/badge/Robot%20Framework-6.1+-orange.svg)](https://robotframework.org/)
[![Python](https://img.shields.io/badge/Python-3.7+-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **Projeto de automação de testes desenvolvido para ENSINAR iniciantes QA de forma prática e profissional.**

---

## 📋 Sobre o Projeto

Este projeto foi criado com o objetivo de ensinar automação de testes web usando **Robot Framework** para pessoas que estão começando na área de QA (Quality Assurance).

### 🎯 Por que este projeto é diferente?

- ✅ **Código comentado**: Cada arquivo tem comentários explicando o que faz e por que
- ✅ **Estrutura simples**: Arquitetura didática, não enterprise
- ✅ **Boas práticas**: Page Object, waits explícitos, variáveis centralizadas
- ✅ **Projeto real**: Pode ser usado como base para seus próprios projetos
- ✅ **Pronto para GitHub**: Aparência profissional para seu portfólio

---

## 🗂️ Estrutura do Projeto

```
robot-framework-qa/
│
├── tests/                          # 📝 Casos de teste
│   └── login_test.robot           # Testes de login (positivos e negativos)
│
├── resources/                      # 📦 Recursos reutilizáveis
│   ├── pages/                      # Page Objects
│   │   └── login_page.robot       # Elementos e ações da página de login
│   │
│   ├── keywords/                   # Keywords de negócio
│   │   └── login_keywords.robot   # Fluxos completos de login
│   │
│   └── variables/                  # Variáveis centralizadas
│       └── variables.robot        # URLs, credenciais, configurações
│
├── screenshots/                    # 📸 Evidências dos testes
│
├── reports/                        # 📊 Relatórios gerados
│
├── requirements.txt               # Dependências Python
├── run_tests.py                   # Executor de testes
└── README.md                      # Este arquivo
```

### 📁 Entendendo cada diretório

| Diretório | O que é | O que vai encontrar |
|-----------|---------|---------------------|
| `tests/` | Onde ficam os testes | Cenários de teste em linguagem natural |
| `resources/pages/` | Page Objects | Locators e interações com elementos |
| `resources/keywords/` | Keywords de negócio | Fluxos completos combinando ações |
| `resources/variables/` | Variáveis | URLs, dados de teste, configurações |
| `screenshots/` | Evidências | Prints automáticos em falhas |
| `reports/` | Relatórios | HTML, XML e Allure |

---

## 🚀 Instalação

### Pré-requisitos

Antes de começar, você precisa ter instalado:

- **Python 3.12** (recomendado) - [Como instalar](https://www.python.org/downloads/)
- **Google Chrome** - Navegador para execução dos testes
- **ChromeDriver** - Gerenciado automaticamente pelo webdriver-manager

### Passo a Passo

#### 1️⃣ Clone o repositório

```bash
git clone https://github.com/seu-usuario/robot-framework-qa.git
cd robot-framework-qa
```

#### 2️⃣ Crie um ambiente virtual (recomendado)

```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Linux/Mac
python3 -m venv venv
source venv/bin/activate
```

#### 3️⃣ Instale as dependências

```bash
pip install -r requirements.txt
```

#### 4️⃣ Instale o ChromeDriver

**Não precisa instalar manualmente!**

O projeto usa **webdriver-manager** que baixa e configura o ChromeDriver automaticamente na primeira execução. Você só precisa ter o Google Chrome instalado no seu computador.

---

## ▶️ Como Executar os Testes

### Execução Básica

```bash
# Executa todos os testes (modo headless - navegador invisível)
python run_tests.py

# Executa com navegador visível (útil para ver o que está acontecendo)
python run_tests.py --no-headless
```

### Execução Avançada

```bash
# Executa apenas testes com tag específica
python run_tests.py --tag positivo        # Apenas cenários positivos
python run_tests.py --tag negativo        # Apenas cenários negativos
python run_tests.py --tag smoke           # Apenas testes críticos

# Executa teste específico por nome
python run_tests.py --test "Cenário 01*"

# Gera relatório Allure adicional
python run_tests.py --allure

# Abre relatórios automaticamente após execução
python run_tests.py --open

# Combina opções
python run_tests.py --no-headless --tag smoke --open
```

### Ver todos os comandos disponíveis

```bash
python run_tests.py --help
```

---

## 📊 Relatórios

Após a execução, os relatórios são gerados em `reports/`:

| Arquivo | Descrição |
|---------|-----------|
| `report.html` | Resumo executivo dos testes |
| `log.html` | Detalhes de cada passo executado |
| `output.xml` | Dados em XML (para integrações) |

### Relatório Allure

Se você executar com `--allure`, pode gerar o relatório visual:

```bash
# Instale o Allure CLI (requer Java)
# npm: npm install -g allure-commandline
# ou baixe de: https://github.com/allure-framework/allure2/releases

# Gere o relatório
allure serve reports/allure-results
```

---

## 🏗️ Arquitetura do Projeto

### Padrão Page Object

O projeto utiliza o padrão **Page Object Model (POM)**, que é uma das melhores práticas em automação de testes.

```
┌─────────────────────────────────────────────────────────────────┐
│                        CAMADAS DO PROJETO                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   TESTES (login_test.robot)                                     │
│   ├── Define os CENÁRIOS de teste                               │
│   └── Usa keywords de negócio                                   │
│          │                                                       │
│          ▼                                                       │
│   KEYWORDS DE NEGÓCIO (login_keywords.robot)                    │
│   ├── Define FLUXOS COMPLETOS (ex: Fazer Login Válido)         │
│   └── Combina keywords da página                                │
│          │                                                       │
│          ▼                                                       │
│   PAGE OBJECT (login_page.robot)                                │
│   ├── Define LOCATORS (ex: ${INPUT_USUARIO})                    │
│   └── Define AÇÕES BÁSICAS (ex: Preencher Campo Usuário)        │
│          │                                                       │
│          ▼                                                       │
│   VARIÁVEIS (variables.robot)                                   │
│   └── Centraliza dados (URLs, credenciais, timeouts)            │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### Por que essa separação?

| Problema | Sem Page Object | Com Page Object |
|----------|----------------|-----------------|
| Elemento muda de ID | Altera em vários testes | Altera em um único lugar |
| Ler os testes | Código técnico | Linguagem natural |
| Reutilizar código | Copy/paste | Importar keyword |
| Manter o projeto | Difícil e confuso | Organizado e simples |

---

## 📚 Conceitos Importantes

### 1. Locators (Identificadores)

Locators são os "endereços" dos elementos na página web.

```robotframework
# Por ID (mais estável)
${INPUT_USUARIO}    id:user-name

# Por CSS Selector
${LOGO_LOGIN}       css:.login_logo

# Por XPath
${MENSAGEM_ERRO}    xpath://div[@class='error-message-container']//h3
```

**Dica**: Prefira sempre ID ou CSS Selector. Use XPath apenas quando necessário.

### 2. Waits Explícitos

**NUNCA** use `Sleep` fixo! Use waits que esperam por condições:

```robotframework
# ❌ ERRADO - Espera fixa de 5 segundos
Sleep    5s

# ✅ CORRETO - Espera até o elemento aparecer (máximo 10s)
Wait Until Element Is Visible    ${BOTAO_LOGIN}    timeout=10s
```

### 3. Variáveis Centralizadas

Todas as variáveis ficam em `variables.robot`:

```robotframework
*** Variables ***
${URL}              https://www.saucedemo.com/
${BROWSER}          Chrome
${USUARIO_VALIDO}   standard_user
${SENHA_VALIDA}     secret_sauce
```

### 4. Tags para Organização

Tags ajudam a categorizar e filtrar testes:

```robotframework
[Tags]    smoke    login    positivo
```

| Tag | Significado |
|-----|-------------|
| `smoke` | Testes críticos que validam funcionalidade básica |
| `login` | Testes relacionados a funcionalidade de login |
| `positivo` | Cenários que devem funcionar (Happy Path) |
| `negativo` | Cenários que devem falhar (validações) |

---

## 🧪 Cenários de Teste

O projeto inclui cenários positivos e negativos:

| Cenário | Tipo | Descrição |
|---------|------|-----------|
| Login válido | Positivo | Usuário válido deve conseguir logar |
| Usuário bloqueado | Negativo | Sistema deve mostrar mensagem de bloqueio |
| Credenciais inválidas | Negativo | Sistema deve rejeitar credenciais erradas |
| Campos vazios | Negativo | Sistema deve exigir preenchimento |
| Apenas usuário | Negativo | Sistema deve exigir senha |
| Performance lenta | Positivo | Testa waits com usuário lento |

---

## 📸 Screenshots

Screenshots são capturadas automaticamente em:

- ✅ Final de testes bem-sucedidos (para documentação)
- ❌ Quando ocorre falha (para debug)

As imagens ficam em: `screenshots/`

---

## 💡 Boas Práticas Utilizadas

### ✅ Fazemos

- [x] Page Object Model para separar responsabilidades
- [x] Variáveis centralizadas em arquivo dedicado
- [x] Waits explícitos (nunca Sleep fixo)
- [x] Tags para organizar os testes
- [x] Comentários explicativos no código
- [x] Nomes descritivos para testes e keywords
- [x] Screenshots automáticos
- [x] Documentação (este README!)
- [x] Testes positivos E negativos

### ❌ Não Fazemos

- [ ] Sleep fixo (Thread.sleep)
- [ ] Locators absolutos frágeis
- [ ] Código duplicado
- [ ] Hardcoded values (valores fixos no meio do código)
- [ ] Testes sem documentação

---

## 🔧 Troubleshooting

### Erro: "chromedriver not found"

**Solução**: O webdriver-manager baixa automaticamente. Verifique sua conexão com a internet.

Se persistir, force a reinstalação:

```bash
pip install --upgrade webdriver-manager
```

### Erro: "Element not interactable"

**Solução**: O elemento existe mas não está pronto. Use `Wait Until Element Is Visible`.

### Erro: "Session not created: This version of ChromeDriver only supports Chrome version XX"

**Solução**: Atualize o ChromeDriver para a versão do seu Chrome.

### Testes falhando aleatoriamente

**Possíveis causas**:
1. Timeout muito curto → Aumente o `${TIMEOUT_PADRAO}`
2. Elemento dinâmico → Melhore o locator
3. Animação na página → Adicione wait apropriado

---

## 📖 Recursos para Aprender Mais

### Documentação Oficial

- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/SeleniumLibrary.html)
- [Robot Framework Quick Start Guide](https://github.com/robotframework/QuickStartGuide/blob/master/QuickStart.rst)

### Tutoriais Recomendados

- [Robot Framework Tutorial (YouTube)](https://www.youtube.com/results?search_query=robot+framework+tutorial)
- [Sauce Demo Practice Site](https://www.saucedemo.com/) - Site usado neste projeto

---

## 🤝 Contribuindo

Contribuições são bem-vindas! Este é um projeto de ensino, então:

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/nova-funcionalidade`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/nova-funcionalidade`)
5. Abra um Pull Request

---

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

## 👨‍🏫 Sobre

Projeto desenvolvido para ensinar automação de testes com Robot Framework de forma didática e profissional.

**Objetivo**: Capacitar iniciantes QA com conhecimento prático e aplicável no mercado de trabalho.

---

## ⭐ Gostou do projeto?

Deixe uma estrela ⭐ no repositório! Isso ajuda o projeto a crescer e mais pessoas a encontrarem este material.

---

<p align="center">
  <b>Feito com ❤️ para a comunidade QA</b>
</p>
