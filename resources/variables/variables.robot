# ============================================================================
# ARQUIVO DE VARIÁVEIS - CONFIGURAÇÕES GLOBAIS DO PROJETO
# ============================================================================
# Este arquivo centraliza todas as variáveis do projeto.
# Manter variáveis em um lugar único facilita a manutenção e evita duplicação.
#
# VANTAGENS DE USAR VARIÁVEIS:
# 1. Fácil manutenção - altere em um único lugar
# 2. Reutilização - use a mesma variável em vários testes
# 3. Legibilidade - nomes descritivos tornam o código mais claro
# ============================================================================

*** Variables ***

# ============================================================================
# CONFIGURAÇÕES DO NAVEGADOR
# ============================================================================
# URL do site de prática para testes - Site "Sauce Demo" é excelente para aprendizado
# Este site foi criado especificamente para praticar automação de testes
${URL}                      https://www.saucedemo.com/

# Navegador que será utilizado nos testes
${BROWSER}                  Chrome

# Modo Headless (True = navegador invisível, False = navegador visível)
# Por padrão usamos False para ver os testes rodando durante o aprendizado
# Em CI/CD, mude para True para execução sem interface gráfica
${HEADLESS}                 False

# ============================================================================
# ARGUMENTOS DO CHROME
# ============================================================================
# Argumentos passados para o Chrome para melhorar a execução
# Esses argumentos são úteis especialmente em ambientes CI/CD
@{CHROME_ARGUMENTS}         --disable-notifications
...                         --disable-popup-blocking
...                         --disable-extensions

# ============================================================================
# DADOS DE LOGIN VÁLIDOS (Usuários do site Sauce Demo)
# ============================================================================
# O site Sauce Demo possui vários usuários de teste pré-configurados
# standard_user - Usuário padrão que funciona corretamente
${USUARIO_VALIDO}           standard_user
${SENHA_VALIDA}             secret_sauce

# ============================================================================
# DADOS DE LOGIN INVÁLIDOS (Para testes negativos)
# ============================================================================
# Usuário bloqueado - existe no sistema mas não pode fazer login
${USUARIO_BLOQUEADO}        locked_out_user

# Dados completamente inválidos para testar mensagem de erro
${USUARIO_INVALIDO}         usuario_inexistente
${SENHA_INVALIDA}           senha_errada

# ============================================================================
# TIMEOUTS E ESPERAS
# ============================================================================
# Tempos de espera em segundos - IMPORTANTES para testes estáveis
# Nunca use sleep fixo! Sempre prefira esperar por condições

${TIMEOUT_PADRAO}           10s    # Tempo máximo de espera padrão
${TIMEOUT_CURTO}            5s     # Tempo para operações rápidas

# ============================================================================
# CAMINHOS DOS DIRETÓRIOS
# ============================================================================
# Diretórios para organizar evidências e relatórios

${DIRETORIO_SCREENSHOTS}    screenshots/
${DIRETORIO_REPORTS}        reports/

# ============================================================================
# MENSAGENS ESPERADAS
# ============================================================================
# Mensagens que o sistema exibe - usadas para validação nos testes
# Manter aqui facilita quando o sistema muda as mensagens

${MSG_ERRO_USUARIO_BLOQUEADO}    Epic sadface: Sorry, this user has been locked out.
${MSG_ERRO_CREDENCIAIS}          Epic sadface: Username and password do not match any user in this service
${MSG_ERRO_USUARIO_OBRIGATORIO}  Epic sadface: Username is required
${MSG_ERRO_SENHA_OBRIGATORIA}    Epic sadface: Password is required
