# Automação de Ambiente Python

## 📌 Sobre o projeto
Este repositório contém scripts desenvolvidos durante o curso **Scripting: automação de tarefas com Python e criação de Pipelines no Jenkins**, com foco em automação de setup de ambiente para projetos Python.

O objetivo é automatizar etapas comuns do desenvolvimento, reduzindo configuração manual e aplicando boas práticas de scripting.

---

## 🚀 Funcionalidades implementadas

### 1) Verificação de diretório do projeto
Implementação de validação para garantir que o diretório informado exista antes de iniciar qualquer operação.

Exemplo:

```python
if not os.path.exists(diretorio_projeto):
    print("O diretório informado não existe")
    return
```

---

### 2) Criação automática de ambiente virtual
Automação responsável por:

- verificar se o ambiente virtual já existe;
- criar um novo ambiente virtual quando necessário;
- utilizar o módulo nativo `venv`;
- garantir compatibilidade usando `sys.executable`.

Exemplo:

```python
subprocess.run(
    [sys.executable, "-m", "venv", venv_path],
    check=True
)
```

---

### 3) Instalação automática de dependências
Automação para:

- localizar arquivo `requirements.txt`;
- validar existência do arquivo;
- instalar dependências automaticamente;
- utilizar o Python interno do ambiente virtual;
- manter isolamento correto entre projetos.

Exemplo:

```python
subprocess.run(
    [
        python_path,
        "-m",
        "pip",
        "install",
        "-r",
        requirements_file
    ],
    check=True
)
```

---

## 🧠 Conceitos praticados

### Python para automação
Uso de:

- `os.path.exists()`
- `os.path.join()`
- `sys.argv`
- `sys.executable`
- funções
- organização de scripts

---

### Processos do sistema
Uso do módulo:

```python
subprocess
```

Aplicando:

- execução segura de comandos;
- passagem de argumentos em lista;
- `check=True`;
- captura de exceções com `CalledProcessError`.

---

### Ambientes virtuais
Aprendizado sobre:

- criação de `venv`;
- isolamento de dependências;
- uso correto do `pip`;
- diferença prática entre `virtualenv` e `venv`.

---

## 🛠 Tecnologias utilizadas

- Python 3
- pip
- venv
- subprocess
- Linux
- VS Code

---

## 📈 Aprendizados obtidos

✅ automação de setup de ambiente  
✅ criação programática de virtual environments  
✅ instalação automatizada de dependências  
✅ tratamento de exceções  
✅ execução de comandos via Python  
✅ maior familiaridade com terminal Linux  
✅ entendimento mais sólido sobre ambientes virtuais

---

## 👨‍💻 Autor
Rodrigo Secundo