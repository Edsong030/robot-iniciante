# ============================================================================
# RECURSOS DO PROJETO - PONTO DE ENTRADA
# ============================================================================
# Este arquivo serve como ponto central de importação de recursos.
# 
# COMO USAR:
# Em vez de importar cada arquivo individualmente, você pode importar apenas este:
# Resource    resources/resources.robot
# ============================================================================

*** Settings ***
# Importa todos os recursos do projeto
Resource    variables/variables.robot
Resource    pages/login_page.robot
Resource    keywords/login_keywords.robot
