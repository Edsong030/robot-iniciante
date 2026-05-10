# ============================================================================
# ARQUIVO DE INICIALIZAÇÃO DA SUÍTE DE TESTES
# ============================================================================
# Este arquivo __init__.robot é executado ANTES de todos os testes do diretório.
#
# PARA QUE SERVE?
# - Definir configurações globais para todos os testes do diretório
# - Configurar Suite Setup e Suite Teardown compartilhados
# - Importar recursos que todos os testes vão usar
#
# É como o "conftest.py" do pytest ou "@BeforeAll" do JUnit
# ============================================================================

*** Settings ***
# Documentação geral da suíte de testes
Documentation    Suíte de testes do projeto Robot Framework QA
...              Contém testes de login positivos e negativos
...              Desenvolvido para ensino de automação de testes

# Importa as variáveis globais para todos os testes
Resource         ../resources/variables/variables.robot

# Importa as keywords de negócio para todos os testes
Resource         ../resources/keywords/login_keywords.robot
