# ============================================================================
# ARQUIVO DE TESTES - CENÁRIOS DE LOGIN
# ============================================================================
# Este é o arquivo principal de testes - onde definimos os cenários!
#
# O que você vai aprender aqui:
# 1. Como estruturar um arquivo de teste Robot Framework
# 2. Como escrever casos de teste legíveis e organizados
# 3. Como usar tags para categorizar testes
# 4. Como usar Setup e Teardown para preparar/limpar o ambiente
#
# ESTRUTURA DE UM ARQUIVO .ROBOT:
# *** Settings *** - Configurações, imports, setup/teardown
# *** Variables *** - Variáveis locais (opcional)
# *** Test Cases *** - Os cenários de teste
# *** Keywords *** - Keywords auxiliares (opcional)
# ============================================================================

*** Settings ***
# ============================================================================
# SEÇÃO DE CONFIGURAÇÕES
# ============================================================================

# Documentation aparece nos relatórios - documente bem seus testes!
Documentation    Testes de Login - Site Sauce Demo
...              Este arquivo contém cenários positivos e negativos de login
...              Desenvolvido para ensinar Robot Framework para iniciantes QA

# Suite Setup - executado UMA VEZ antes de TODOS os testes
# Ideal para preparações que servem para todos os testes
Suite Setup      Log    Iniciando Suite de Testes de Login

# Suite Teardown - executado UMA VEZ depois de TODOS os testes
# Ideal para limpezas gerais
Suite Teardown    Log    Finalizando Suite de Testes de Login

# Test Setup - executado ANTES de CADA teste
# Aqui acessamos a página de login antes de cada cenário
Test Setup       Acessar Página De Login

# Test Teardown - executado DEPOIS de CADA teste
# IMPORTANTE: Fechar o navegador depois de cada teste!
Test Teardown    Fechar Navegador

# Importamos os recursos necessários
# Pense nisso como "import" em Python ou "require" em JavaScript
Resource         ../resources/keywords/login_keywords.robot
Resource         ../resources/variables/variables.robot

# Biblioteca para capturar screenshots automaticamente em caso de falha
Library          Screenshot

# ============================================================================
# CONFIGURAÇÃO DO ALLURE REPORT
# ============================================================================
# O Allure é uma ferramenta de relatórios visuais muito popular
# As metadadas abaixo serão exibidas no relatório Allure
Library          Collections

*** Test Cases ***
# ============================================================================
# SEÇÃO DE CASOS DE TESTE
# ============================================================================
# Cada "Test Case" é um cenário que será executado
# O nome do teste deve ser claro e descrever o que está sendo testado
# ============================================================================

# ============================================================================
# CENÁRIO POSITIVO: Login com credenciais válidas
# ============================================================================
# Este teste verifica se um usuário válido consegue fazer login
# É um "Happy Path" - o fluxo ideal do sistema
# ============================================================================
Cenário 01: Login com credenciais válidas deve ser bem-sucedido
    [Documentation]    Verifica se usuário válido consegue fazer login
    ...                Este é um cenário POSITIVO (Happy Path)
    ...                Pré-condição: Usuário válido cadastrado no sistema
    ...                Pós-condição: Usuário logado no sistema
    
    # Tags ajudam a filtrar e organizar os testes
    # smoke: testes críticos que validam funcionalidade básica
    # login: todos os testes relacionados a login
    # positivo: cenários que devem funcionar
    [Tags]    smoke    login    positivo    regressao
    
    # EXECUÇÃO: Realiza o login com credenciais válidas
    Fazer Login Válido
    
    # VERIFICAÇÃO: Confirma que o login foi bem-sucedido
    Verificar Login Com Sucesso
    
    # EVIDÊNCIA: Captura screenshot para documentação
    Capturar Screenshot    login_sucesso

# ============================================================================
# CENÁRIO NEGATIVO: Login com usuário bloqueado
# ============================================================================
# Este teste verifica se o sistema bloqueia corretamente usuários bloqueados
# É um cenário negativo - esperamos que o login FALHE
# ============================================================================
Cenário 02: Login com usuário bloqueado deve mostrar mensagem de erro
    [Documentation]    Verifica se usuário bloqueado recebe mensagem correta
    ...                Este é um cenário NEGATIVO
    ...                Pré-condição: Usuário bloqueado no sistema
    ...                Resultado esperado: Mensagem "user has been locked out"
    
    # Tags específicas para cenários negativos
    [Tags]    login    negativo    bloqueio
    
    # EXECUÇÃO: Tenta login com usuário bloqueado
    Fazer Login Com Usuário Bloqueado
    
    # VERIFICAÇÃO: Verifica se apareceu a mensagem de erro correta
    Verificar Erro De Login Bloqueado
    
    # EVIDÊNCIA: Screenshot da mensagem de erro
    Capturar Screenshot    login_usuario_bloqueado

# ============================================================================
# CENÁRIO NEGATIVO: Login com credenciais inválidas
# ============================================================================
# Este teste verifica se o sistema rejeita credenciais que não existem
# É outro cenário negativo - o sistema deve mostrar erro
# ============================================================================
Cenário 03: Login com credenciais inválidas deve mostrar mensagem de erro
    [Documentation]    Verifica se credenciais erradas mostram erro apropriado
    ...                Este é um cenário NEGATIVO
    ...                Pré-condição: Nenhuma (usuário não existe)
    ...                Resultado esperado: Mensagem "do not match any user"
    
    [Tags]    login    negativo    credenciais
    
    # EXECUÇÃO: Tenta login com dados inexistentes
    Fazer Login Com Credenciais Inválidas
    
    # VERIFICAÇÃO: Verifica a mensagem de erro para credenciais erradas
    Verificar Erro De Credenciais Inválidas
    
    # EVIDÊNCIA
    Capturar Screenshot    login_credenciais_invalidas

# ============================================================================
# CENÁRIO NEGATIVO: Login sem preencher campos
# ============================================================================
# Este teste verifica se o sistema valida campos obrigatórios
# Testando validação de formulário
# ============================================================================
Cenário 04: Login sem preencher campos deve mostrar erro
    [Documentation]    Verifica validação de campos obrigatórios
    ...                Testa se o sistema exige preenchimento dos campos
    
    [Tags]    login    negativo    validacao
    
    # EXECUÇÃO: Clica no botão sem preencher nada
    Clicar No Botão Login
    
    # VERIFICAÇÃO: Verifica se apareceu mensagem de erro
    # Nota: o sistema deve mostrar erro quando campos estão vazios
    Verificar Mensagem De Erro    ${MSG_ERRO_USUARIO_OBRIGATORIO}
    
    # EVIDÊNCIA
    Capturar Screenshot    login_campos_vazios

# ============================================================================
# CENÁRIO NEGATIVO: Login apenas com usuário
# ============================================================================
# Teste de validação parcial - só usuário, sem senha
# ============================================================================
Cenário 05: Login apenas com usuário deve mostrar erro de senha
    [Documentation]    Verifica se sistema exige a senha
    ...                Preenche apenas o usuário e tenta logar
    
    [Tags]    login    negativo    validacao
    
    # EXECUÇÃO: Preenche só o usuário
    Preencher Campo Usuário    ${USUARIO_VALIDO}
    Clicar No Botão Login
    
    # VERIFICAÇÃO: Deve pedir a senha
    Verificar Mensagem De Erro    ${MSG_ERRO_SENHA_OBRIGATORIA}
    
    # EVIDÊNCIA
    Capturar Screenshot    login_sem_senha

# ============================================================================
# CENÁRIO ADICIONAL: Performance Glitch User
# ============================================================================
# O site Sauce Demo tem usuários especiais para testar diferentes cenários
# Este usuário tem login mais lento - bom para testar waits
# ============================================================================
Cenário 06: Login com usuário de performance lenta
    [Documentation]    Testa login com usuário que tem lentidão
    ...                Bom para verificar se os waits estão funcionando
    
    [Tags]    login    positivo    performance
    
    # Este usuário existe no Sauce Demo para simular lentidão
    Realizar Login Completo    performance_glitch_user    ${SENHA_VALIDA}
    
    # VERIFICAÇÃO: Mesmo com lentidão, login deve funcionar
    Verificar Login Com Sucesso
    
    # EVIDÊNCIA
    Capturar Screenshot    login_performance_user
