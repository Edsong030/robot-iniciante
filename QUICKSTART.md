# 🚀 Guia Rápido de Início

## ⚡ Execute em 3 Passos

### 1️⃣ Instale as dependências

```bash
cd robot-framework-qa
pip install -r requirements.txt
```

> **Python 3.12 recomendado** para melhor compatibilidade.

### 2️⃣ Execute os testes

```bash
python run_tests.py --no-headless
```

> Use `--no-headless` para VER o navegador abrindo e os testes rodando!

### 3️⃣ Veja os relatórios

```bash
python run_tests.py --no-headless --open
```

> O relatório HTML abre automaticamente no navegador!

---

## 📁 Arquivos Principais

| Arquivo | O que faz |
|---------|-----------|
| `run_tests.py` | Executa os testes |
| `requirements.txt` | Dependências Python |
| `tests/login_test.robot` | Casos de teste |
| `resources/pages/login_page.robot` | Locators e ações |
| `resources/keywords/login_keywords.robot` | Fluxos de teste |
| `resources/variables/variables.robot` | Configurações |

---

## 🎯 Próximos Passos

1. ✅ Execute os testes para ver funcionando
2. 📖 Leia os comentários nos arquivos `.robot`
3. ✏️ Tente modificar um teste existente
4. 🆕 Crie seu próprio caso de teste
5. 🚀 Use como base para seus projetos!

---

## 💡 Comandos Úteis

```bash
# Ver ajuda completa
python run_tests.py --help

# Executar apenas testes positivos
python run_tests.py --tag positivo

# Executar apenas testes negativos
python run_tests.py --tag negativo

# Executar um teste específico
python run_tests.py --test "Cenário 01*"

# Modo invisível (mais rápido, para CI/CD)
python run_tests.py
```

---

<p align="center">
  <b>🎉 Bons estudos! Você está no caminho certo para se tornar um QA de sucesso!</b>
</p>
