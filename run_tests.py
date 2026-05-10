#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
================================================================================
ROBOT FRAMEWORK QA - EXECUTOR DE TESTES
================================================================================

Este script facilita a execução dos testes Robot Framework.
Desenvolvido para ser didático e fácil de usar por iniciantes.

AUTOR: Projeto de Ensino QA
VERSÃO: 1.0.0

COMO USAR:
----------
1. Executar todos os testes:
   python run_tests.py

2. Executar com navegador visível (não headless):
   python run_tests.py --no-headless

3. Executar teste específico por tag:
   python run_tests.py --tag positivo

4. Executar teste específico por nome:
   python run_tests.py --test "Cenário 01*"

5. Ver ajuda completa:
   python run_tests.py --help

REQUISITOS:
-----------
- Python 3.7+
- Robot Framework instalado (pip install -r requirements.txt)
- ChromeDriver compatível com sua versão do Chrome

================================================================================
"""

import os
import sys
import argparse
import subprocess
from datetime import datetime
from pathlib import Path


# ================================================================================
# CONFIGURAÇÕES DO PROJETO
# ================================================================================

# Diretório base do projeto (onde está este script)
PROJECT_DIR = Path(__file__).parent.resolve()

# Diretórios do projeto
TESTS_DIR = PROJECT_DIR / "tests"
REPORTS_DIR = PROJECT_DIR / "reports"
SCREENSHOTS_DIR = PROJECT_DIR / "screenshots"

# Arquivos de saída do Robot Framework
OUTPUT_XML = REPORTS_DIR / "output.xml"
LOG_HTML = REPORTS_DIR / "log.html"
REPORT_HTML = REPORTS_DIR / "report.html"


# ================================================================================
# FUNÇÕES AUXILIARES
# ================================================================================

def criar_diretorios():
    """
    Cria os diretórios necessários para o projeto.
    
    Por que isso é importante?
    - Evita erros de "diretório não encontrado"
    - Organiza automaticamente os artefatos gerados
    """
    print("📁 Verificando diretórios do projeto...")
    
    # Cria diretório de reports se não existir
    REPORTS_DIR.mkdir(exist_ok=True)
    print(f"   ✓ Diretório de relatórios: {REPORTS_DIR}")
    
    # Cria diretório de screenshots se não existir
    SCREENSHOTS_DIR.mkdir(exist_ok=True)
    print(f"   ✓ Diretório de screenshots: {SCREENSHOTS_DIR}")


def limpar_reports_antigos():
    """
    Remove relatórios antigos para evitar confusão.
    
    Por que limpar?
    - Evita misturar resultados de execuções diferentes
    - Mantém o projeto organizado
    - Facilita a análise dos resultados mais recentes
    """
    print("\n🧹 Limpando relatórios antigos...")
    
    arquivos_para_limpar = [
        OUTPUT_XML,
        LOG_HTML,
        REPORT_HTML,
        REPORTS_DIR / "allure-results"
    ]
    
    for arquivo in arquivos_para_limpar:
        if arquivo.exists():
            if arquivo.is_dir():
                # Remove diretório recursivamente
                import shutil
                shutil.rmtree(arquivo)
            else:
                # Remove arquivo
                arquivo.unlink()
            print(f"   ✓ Removido: {arquivo.name}")


def montar_comando_robot(args):
    """
    Monta o comando robot com todas as opções configuradas.
    
    Argumentos:
        args: Argumentos passados via linha de comando
    
    Retorna:
        Lista com o comando completo para execução
    """
    # Comando base do Robot Framework
    comando = ["robot"]
    
    # ----------------------------------------------------------------
    # OPÇÕES DE EXECUÇÃO
    # ----------------------------------------------------------------
    
    # Define onde salvar os arquivos de saída
    comando.extend(["--outputdir", str(REPORTS_DIR)])
    
    # Nome dos arquivos de saída (padrão, mas explícito para clareza)
    comando.extend(["--output", "output.xml"])
    comando.extend(["--log", "log.html"])
    comando.extend(["--report", "report.html"])
    
    # Nível de log (INFO é bom para debug sem ser muito verboso)
    comando.extend(["--loglevel", "INFO"])
    
    # ----------------------------------------------------------------
    # CONFIGURAÇÃO HEADLESS (navegador invisível)
    # ----------------------------------------------------------------
    
    # Por padrão, executamos em modo headless (mais rápido)
    # Mas o usuário pode desativar com --no-headless
    if not args.no_headless:
        # Headless Chrome - executa sem abrir janela do navegador
        # VANTAGENS: Mais rápido, não interfere no trabalho, roda em CI/CD
        comando.extend(["--variable", "HEADLESS:True"])
        print("\n🖥️  Modo: HEADLESS (navegador invisível)")
    else:
        print("\n🖥️  Modo: NAVEGADOR VISÍVEL")
    
    # ----------------------------------------------------------------
    # FILTROS DE TESTE (opcional)
    # ----------------------------------------------------------------
    
    # Filtrar por tag específica
    if args.tag:
        comando.extend(["--include", args.tag])
        print(f"🏷️  Filtrando por tag: {args.tag}")
    
    # Filtrar por nome do teste
    if args.test:
        comando.extend(["--test", args.test])
        print(f"📝 Filtrando por teste: {args.test}")
    
    # Excluir testes por tag
    if args.exclude:
        comando.extend(["--exclude", args.exclude])
        print(f"🚫 Excluindo tag: {args.exclude}")
    
    # ----------------------------------------------------------------
    # CONFIGURAÇÕES PARA ALLURE REPORT (opcional)
    # ----------------------------------------------------------------
    
    if args.allure:
        # Diretório para resultados do Allure
        allure_results = REPORTS_DIR / "allure-results"
        allure_results.mkdir(exist_ok=True)
        
        # Adiciona listener do Allure
        comando.extend(["--listener", "allure_robotframework"])
        comando.extend(["--variable", f"ALLURE_RESULTS_DIR:{allure_results}"])
        print("📊 Relatório Allure será gerado")
    
    # ----------------------------------------------------------------
    # ARQUIVO DE TESTES
    # ----------------------------------------------------------------
    
    # Adiciona o diretório/arquivo de testes
    if args.suite:
        # Executa uma suíte específica
        comando.append(str(TESTS_DIR / args.suite))
        print(f"📄 Suite: {args.suite}")
    else:
        # Executa todos os testes do diretório tests/
        comando.append(str(TESTS_DIR))
        print("📄 Executando TODOS os testes")
    
    return comando


def executar_testes(comando):
    """
    Executa o comando do Robot Framework.
    
    Argumentos:
        comando: Lista com o comando completo
    
    Retorna:
        Código de retorno (0 = sucesso, >0 = falha)
    """
    print("\n" + "=" * 60)
    print("🚀 INICIANDO EXECUÇÃO DOS TESTES")
    print("=" * 60 + "\n")
    
    # Registra hora de início
    inicio = datetime.now()
    print(f"⏰ Início: {inicio.strftime('%d/%m/%Y %H:%M:%S')}\n")
    
    # Executa o comando
    # subprocess.run executa o comando e aguarda finalização
    resultado = subprocess.run(comando, cwd=PROJECT_DIR)
    
    # Calcula duração
    fim = datetime.now()
    duracao = fim - inicio
    
    print("\n" + "=" * 60)
    print("📊 RESUMO DA EXECUÇÃO")
    print("=" * 60)
    print(f"⏰ Fim: {fim.strftime('%d/%m/%Y %H:%M:%S')}")
    print(f"⏱️  Duração: {duracao}")
    print(f"📁 Relatórios: {REPORTS_DIR}")
    
    return resultado.returncode


def abrir_relatorios():
    """
    Abre os relatórios HTML no navegador padrão.
    
    Por que abrir automaticamente?
    - Facilita a visualização dos resultados
    - Melhora a experiência do usuário
    """
    import webbrowser
    
    print("\n🌐 Abrindo relatórios...")
    
    # Abre o log.html (mais detalhado)
    if LOG_HTML.exists():
        webbrowser.open(f"file://{LOG_HTML}")
        print(f"   ✓ Log aberto: {LOG_HTML}")
    
    # Abre o report.html (resumo executivo)
    if REPORT_HTML.exists():
        webbrowser.open(f"file://{REPORT_HTML}")
        print(f"   ✓ Report aberto: {REPORT_HTML}")


# ================================================================================
# FUNÇÃO PRINCIPAL
# ================================================================================

def main():
    """
    Função principal que coordena a execução dos testes.
    
    FLUXO DE EXECUÇÃO:
    1. Processa argumentos da linha de comando
    2. Prepara o ambiente (diretórios)
    3. Limpa relatórios antigos
    4. Monta e executa o comando Robot
    5. Abre relatórios (se solicitado)
    """
    
    # ----------------------------------------------------------------
    # CONFIGURAÇÃO DO PARSER DE ARGUMENTOS
    # ----------------------------------------------------------------
    # O argparse permite que o usuário passe opções via linha de comando
    
    parser = argparse.ArgumentParser(
        description="🤖 Executor de Testes Robot Framework - Projeto QA Didático",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
EXEMPLOS DE USO:
----------------
  python run_tests.py                     # Executa todos os testes (headless)
  python run_tests.py --no-headless       # Executa com navegador visível
  python run_tests.py --tag positivo      # Executa apenas testes com tag 'positivo'
  python run_tests.py --test "Cenário 01" # Executa teste específico
  python run_tests.py --allure            # Gera relatório Allure
  python run_tests.py --open              # Abre relatórios após execução

DICAS:
------
  --no-headless: Útil para VER o que está acontecendo durante os testes
  --tag smoke: Executa apenas testes críticos (smoke tests)
  --tag negativo: Executa apenas cenários negativos
        """
    )
    
    # Argumentos opcionais
    parser.add_argument(
        "--no-headless",
        action="store_true",
        help="Executa com navegador visível (não headless). Útil para debug."
    )
    
    parser.add_argument(
        "--tag",
        type=str,
        help="Executa apenas testes com a tag especificada. Ex: --tag positivo"
    )
    
    parser.add_argument(
        "--test",
        type=str,
        help="Executa teste específico por nome (aceita wildcards). Ex: --test 'Cenário 01*'"
    )
    
    parser.add_argument(
        "--exclude",
        type=str,
        help="Exclui testes com a tag especificada. Ex: --exclude lento"
    )
    
    parser.add_argument(
        "--suite",
        type=str,
        help="Executa uma suíte específica. Ex: --suite login_test.robot"
    )
    
    parser.add_argument(
        "--allure",
        action="store_true",
        help="Gera relatório Allure adicional ao relatório padrão"
    )
    
    parser.add_argument(
        "--open",
        action="store_true",
        help="Abre os relatórios HTML automaticamente após a execução"
    )
    
    parser.add_argument(
        "--no-clean",
        action="store_true",
        help="Não limpa relatórios antigos antes da execução"
    )
    
    # Processa os argumentos
    args = parser.parse_args()
    
    # ----------------------------------------------------------------
    # EXECUÇÃO
    # ----------------------------------------------------------------
    
    # Banner de início
    print("\n" + "=" * 60)
    print("🤖 ROBOT FRAMEWORK QA - EXECUTOR DE TESTES")
    print("=" * 60)
    
    # Prepara o ambiente
    criar_diretorios()
    
    # Limpa relatórios antigos (a menos que --no-clean)
    if not args.no_clean:
        limpar_reports_antigos()
    
    # Monta o comando
    comando = montar_comando_robot(args)
    
    # Executa os testes
    codigo_retorno = executar_testes(comando)
    
    # Abre relatórios se solicitado
    if args.open:
        abrir_relatorios()
    
    # Mensagem final
    print("\n" + "=" * 60)
    if codigo_retorno == 0:
        print("✅ EXECUÇÃO CONCLUÍDA COM SUCESSO!")
    else:
        print(f"⚠️  EXECUÇÃO FINALIZADA COM {codigo_retorno} FALHA(S)")
    print("=" * 60 + "\n")
    
    # Retorna código de saída apropriado
    sys.exit(codigo_retorno)


# ================================================================================
# PONTO DE ENTRADA
# ================================================================================
# Este bloco é executado quando o script é chamado diretamente
# python run_tests.py

if __name__ == "__main__":
    main()
