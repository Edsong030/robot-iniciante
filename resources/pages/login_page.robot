# ============================================================================
# PAGE OBJECT - PÁGINA DE LOGIN
# ============================================================================
# O que é Page Object?
# - É um padrão de projeto que representa uma página web como uma classe/arquivo
# - Cada página do sistema tem seu próprio arquivo com seus elementos e ações
# - Separa a lógica de "encontrar elementos" da lógica de "executar testes"
#
# VANTAGENS DO PAGE OBJECT:
# 1. Manutenção facilitada - se um elemento mudar, altere apenas aqui
# 2. Reutilização - os mesmos elementos podem ser usados em vários testes
# 3. Legibilidade - os testes ficam mais fáceis de ler
# 4. Organização - cada página tem sua responsabilidade clara
#
# Este arquivo contém APENAS:
# - Locators (identificadores dos elementos da página)
# - Keywords básicas de interação com a página
# ============================================================================

*** Settings ***
# ============================================================================
# IMPORTAÇÕES NECESSÁRIAS
# ============================================================================
# SeleniumLibrary - biblioteca que permite interagir com elementos web
Library    SeleniumLibrary

# Importamos as variáveis globais para usar URLs e timeouts
Resource    ../variables/variables.robot

*** Variables ***
# ============================================================================
# LOCATORS (IDENTIFICADORES DOS ELEMENTOS)
# ============================================================================
# Locators são os "endereços" dos elementos na página web
# Cada elemento tem um ou mais identificadores: ID, XPath, CSS, Name, etc.
#
# DICAS DE BOAS PRÁTICAS:
# 1. Prefira ID quando disponível (mais rápido e confiável)
# 2. Evite XPath absoluto (//*[@id="login"]/div[1]/div[1]/input)
# 3. Use XPath relativo e CSS Selector para maior estabilidade
# 4. Nomeie as variáveis de forma descritiva: ELEMENTO_PAGINA_TIPO
# ============================================================================

# Campo de entrada do nome de usuário
${INPUT_USUARIO}        id:user-name

# Campo de entrada da senha
${INPUT_SENHA}          id:password

# Botão para submeter o formulário de login
${BOTAO_LOGIN}          id:login-button

# Container da mensagem de erro (exibida quando login falha)
${CONTAINER_ERRO}       css:.error-message-container

# Texto da mensagem de erro - usando data-test para maior robustez
# O Sauce Demo usa o atributo data-test='error' para identificar a mensagem
${MENSAGEM_ERRO}        css:h3[data-test='error']

# Logo da página de login (para verificar se estamos na página correta)
${LOGO_LOGIN}           css:.login_logo

# ============================================================================
# PALAVRAS-CHAVE DA PÁGINA
# ============================================================================
# Keywords são "comandos" que representam ações na página
# Cada keyword deve fazer UMA coisa específica e bem definida
# ============================================================================

*** Keywords ***

# ============================================================================
# KEYWORD: Acessar Página de Login
# ============================================================================
# OBJETIVO: Navegar até a página inicial do sistema
# PARÂMETROS: Nenhum
# RETORNO: Nenhum
# ============================================================================
Acessar Página De Login
    [Documentation]    Abre o navegador e navega até a URL configurada
    ...                Esta keyword é o primeiro passo de todo teste de login
    
    # Abre o navegador na URL especificada
    # O navegador usado está definido na variável ${BROWSER}
    Open Browser    ${URL}    ${BROWSER}
    
    # Maximiza a janela do navegador para evitar problemas com elementos escondidos
    Maximize Browser Window
    
    # Espera até que o logo de login esteja visível
    # Isso garante que a página carregou completamente antes de continuar
    # Usar Wait Until... é MUITO melhor que usar Sleep!
    Wait Until Element Is Visible    ${LOGO_LOGIN}    timeout=${TIMEOUT_PADRAO}

# ============================================================================
# KEYWORD: Preencher Campo Usuário
# ============================================================================
# OBJETIVO: Digitar o nome de usuário no campo apropriado
# PARÂMETROS: ${usuario} - nome do usuário a ser digitado
# RETORNO: Nenhum
# ============================================================================
Preencher Campo Usuário
    [Documentation]    Digita o nome de usuário no campo de login
    ...                Argumento: ${usuario} - nome do usuário
    
    # Argumento que será passado quando a keyword for chamada
    [Arguments]    ${usuario}
    
    # Espera o campo estar visível antes de interagir
    # Isso evita erros de "element not found" ou "element not interactable"
    Wait Until Element Is Visible    ${INPUT_USUARIO}    timeout=${TIMEOUT_PADRAO}
    
    # Limpa o campo antes de digitar (boa prática para evitar concatenação indesejada)
    Clear Element Text    ${INPUT_USUARIO}
    
    # Digita o valor no campo
    Input Text    ${INPUT_USUARIO}    ${usuario}

# ============================================================================
# KEYWORD: Preencher Campo Senha
# ============================================================================
# OBJETIVO: Digitar a senha no campo apropriado
# PARÂMETROS: ${senha} - senha a ser digitada
# RETORNO: Nenhum
# ============================================================================
Preencher Campo Senha
    [Documentation]    Digita a senha no campo de login
    ...                Argumento: ${senha} - senha do usuário
    
    [Arguments]    ${senha}
    
    # Espera, limpa e digita - mesmo padrão do campo usuário
    Wait Until Element Is Visible    ${INPUT_SENHA}    timeout=${TIMEOUT_PADRAO}
    Clear Element Text    ${INPUT_SENHA}
    Input Text    ${INPUT_SENHA}    ${senha}

# ============================================================================
# KEYWORD: Clicar no Botão Login
# ============================================================================
# OBJETIVO: Clicar no botão de submissão do formulário
# PARÂMETROS: Nenhum
# RETORNO: Nenhum
# ============================================================================
Clicar No Botão Login
    [Documentation]    Clica no botão de login para submeter o formulário
    
    # Espera o botão estar clicável antes de clicar
    Wait Until Element Is Visible    ${BOTAO_LOGIN}    timeout=${TIMEOUT_PADRAO}
    
    # Clica no botão
    Click Button    ${BOTAO_LOGIN}

# ============================================================================
# KEYWORD: Verificar Mensagem de Erro
# ============================================================================
# OBJETIVO: Verificar se uma mensagem de erro específica foi exibida
# PARÂMETROS: ${mensagem_esperada} - mensagem que deve aparecer na tela
# RETORNO: Nenhum
# ============================================================================
Verificar Mensagem De Erro
    [Documentation]    Verifica se a mensagem de erro esperada está visível
    ...                Argumento: ${mensagem_esperada} - texto que deve aparecer
    
    [Arguments]    ${mensagem_esperada}
    
    # Espera a mensagem de erro ficar visível antes de validar
    # Importante: sempre usar Wait antes de interagir com elementos dinâmicos
    Wait Until Element Is Visible    ${MENSAGEM_ERRO}    timeout=${TIMEOUT_PADRAO}
    
    # Verifica se a mensagem está correta
    # O atributo "text" pega o texto do elemento
    Element Should Contain    ${MENSAGEM_ERRO}    ${mensagem_esperada}

# ============================================================================
# KEYWORD: Verificar Login com Sucesso
# ============================================================================
# OBJETIVO: Confirmar que o login foi bem-sucedido
# PARÂMETROS: Nenhum
# RETORNO: Nenhum
# ============================================================================
Verificar Login Com Sucesso
    [Documentation]    Verifica se o login foi realizado com sucesso
    ...                Verifica se não há mensagem de erro na tela
    
    # Quando o login é bem-sucedido, o logo de login desaparece
    # Verificamos isso esperando o elemento não estar mais visível
    Wait Until Element Is Not Visible    ${LOGO_LOGIN}    timeout=${TIMEOUT_PADRAO}
    
    # Verificamos se o container de erro não está visível
    # Run Keyword And Return Status retorna TRUE se o elemento NÃO existe
    ${erro_visivel}=    Run Keyword And Return Status    Element Should Be Visible    ${CONTAINER_ERRO}
    
    # Se erro_visivel for True, o teste falha
    Should Be Equal As Strings    ${erro_visivel}    False    msg=Login falhou - mensagem de erro apareceu

# ============================================================================
# KEYWORD: Capturar Screenshot
# ============================================================================
# OBJETIVO: Tirar um print da tela para evidência
# PARÂMETROS: ${nome_arquivo} - nome do arquivo de screenshot
# RETORNO: Nenhum
# ============================================================================
Capturar Screenshot
    [Documentation]    Captura uma screenshot da tela atual
    ...                Argumento: ${nome_arquivo} - nome para salvar a imagem
    
    [Arguments]    ${nome_arquivo}
    
    # Captura a screenshot e salva no diretório configurado
    # O nome do arquivo incluirá timestamp para evitar sobrescrever
    Capture Page Screenshot    ${DIRETORIO_SCREENSHOTS}${nome_arquivo}.png

# ============================================================================
# KEYWORD: Fechar Navegador
# ============================================================================
# OBJETIVO: Fechar o navegador ao final do teste
# PARÂMETROS: Nenhum
# RETORNO: Nenhum
# ============================================================================
Fechar Navegador
    [Documentation]    Fecha o navegador e encerra a sessão
    ...                Importante sempre fechar o navegador para liberar recursos
    
    # Fecha TODAS as janelas do navegador
    Close Browser
