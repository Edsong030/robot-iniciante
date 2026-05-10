# ============================================================================
# KEYWORDS DE NEGÓCIO - CENÁRIOS DE LOGIN
# ============================================================================
# O que são Keywords de Negócio?
# - São keywords de "alto nível" que representam ações completas do usuário
# - Combinam keywords básicas (do Page Object) em sequências lógicas
# - Focam no "o quê" o usuário faz, não no "como" tecnicamente
#
# DIFERENÇA ENTRE PAGE OBJECT E KEYWORDS DE NEGÓCIO:
# 
# Page Object (login_page.robot):
# - Keywords de BAIXO NÍVEL
# - Focam em elementos específicos (clicar botão, preencher campo)
# - "Como" interagir com a página
#
# Keywords de Negócio (este arquivo):
# - Keywords de ALTO NÍVEL  
# - Focam em ações completas do usuário (fazer login, verificar erro)
# - "O quê" o usuário está fazendo
#
# VANTAGENS:
# 1. Testes ficam muito mais legíveis
# 2. Facilita reutilização de fluxos completos
# 3. Separação clara entre técnica e negócio
# ============================================================================

*** Settings ***
# ============================================================================
# IMPORTAÇÕES
# ============================================================================
# Importamos o Page Object para usar suas keywords básicas
Resource    ../pages/login_page.robot

# Importamos as variáveis globais
Resource    ../variables/variables.robot

*** Keywords ***

# ============================================================================
# KEYWORD DE NEGÓCIO: Realizar Login Completo
# ============================================================================
# OBJETIVO: Executar todo o fluxo de login com credenciais fornecidas
# PARÂMETROS: ${usuario} e ${senha} - credenciais para login
# RETORNO: Nenhum
# 
# Esta keyword é REUTILIZÁVEL - pode ser usada em vários testes
# ============================================================================
Realizar Login Completo
    [Documentation]    Executa o fluxo completo de login
    ...                Argumentos:
    ...                - ${usuario}: nome de usuário
    ...                - ${senha}: senha do usuário
    ...
    ...                Esta keyword combina várias ações em uma só:
    ...                1. Preenche usuário
    ...                2. Preenche senha
    ...                3. Clica no botão de login
    
    [Arguments]    ${usuario}    ${senha}
    
    # Cada passo abaixo é uma keyword do Page Object
    # Note como o teste fica legível - parece uma história!
    
    Preencher Campo Usuário    ${usuario}
    Preencher Campo Senha      ${senha}
    Clicar No Botão Login

# ============================================================================
# KEYWORD DE NEGÓCIO: Fazer Login Válido
# ============================================================================
# OBJETIVO: Realizar login com credenciais válidas pré-configuradas
# PARÂMETROS: Nenhum (usa variáveis globais)
# RETORNO: Nenhum
#
# USE ESTA KEYWORD quando precisar de login rápido com usuário válido
# ============================================================================
Fazer Login Válido
    [Documentation]    Realiza login com usuário válido pré-configurado
    ...                Usa as credenciais definidas nas variáveis globais
    ...                Útil quando você só precisa fazer login sem customizar
    
    # Chama a keyword genérica com os dados válidos
    Realizar Login Completo    ${USUARIO_VALIDO}    ${SENHA_VALIDA}

# ============================================================================
# KEYWORD DE NEGÓCIO: Fazer Login com Usuário Bloqueado
# ============================================================================
# OBJETIVO: Tentar login com usuário bloqueado (cenário negativo)
# PARÂMETROS: Nenhum (usa variáveis globais)
# RETORNO: Nenhum
# ============================================================================
Fazer Login Com Usuário Bloqueado
    [Documentation]    Tenta login com usuário que está bloqueado
    ...                Este é um cenário NEGATIVO - deve falhar
    
    # Usuário bloqueado existe no sistema, mas não pode fazer login
    Realizar Login Completo    ${USUARIO_BLOQUEADO}    ${SENHA_VALIDA}

# ============================================================================
# KEYWORD DE NEGÓCIO: Fazer Login com Credenciais Inválidas
# ============================================================================
# OBJETIVO: Tentar login com credenciais que não existem
# PARÂMETROS: Nenhum (usa variáveis globais)
# RETORNO: Nenhum
# ============================================================================
Fazer Login Com Credenciais Inválidas
    [Documentation]    Tenta login com usuário e senha inexistentes
    ...                Este é um cenário NEGATIVO - deve falhar
    
    # Credenciais completamente erradas para testar mensagem de erro
    Realizar Login Completo    ${USUARIO_INVALIDO}    ${SENHA_INVALIDA}

# ============================================================================
# KEYWORD DE NEGÓCIO: Verificar Erro de Login Bloqueado
# ============================================================================
# OBJETIVO: Verificar se apareceu a mensagem correta para usuário bloqueado
# PARÂMETROS: Nenhum (usa variável global da mensagem)
# RETORNO: Nenhum
# ============================================================================
Verificar Erro De Login Bloqueado
    [Documentation]    Verifica se a mensagem de erro para usuário bloqueado apareceu
    
    # Usa a keyword do Page Object passando a mensagem esperada
    Verificar Mensagem De Erro    ${MSG_ERRO_USUARIO_BLOQUEADO}

# ============================================================================
# KEYWORD DE NEGÓCIO: Verificar Erro de Credenciais Inválidas
# ============================================================================
# OBJETIVO: Verificar se apareceu a mensagem correta para credenciais erradas
# PARÂMETROS: Nenhum (usa variável global da mensagem)
# RETORNO: Nenhum
# ============================================================================
Verificar Erro De Credenciais Inválidas
    [Documentation]    Verifica se a mensagem de erro para credenciais erradas apareceu
    
    # Verifica a mensagem específica para credenciais inválidas
    Verificar Mensagem De Erro    ${MSG_ERRO_CREDENCIAIS}
