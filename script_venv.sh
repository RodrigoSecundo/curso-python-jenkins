import os
import subprocess
import sys


def criar_ambiente(diretorio_projeto):
    if not os.path.exists(diretorio_projeto):
        print("O diretório informado não existe")
        return False

    venv_path = os.path.join(diretorio_projeto, "venv")

    if os.path.exists(venv_path):
        print("O ambiente virtual já existe")
        return True

    try:
        subprocess.run(
            [sys.executable, "-m", "venv", venv_path],
            check=True
        )
        print("O ambiente virtual foi criado com êxito")
        return True

    except subprocess.CalledProcessError as e:
        print(f"Erro ao criar o ambiente virtual: {e}")
        return False


def instalar_dependencias(diretorio_projeto, requirements_file):
    if not os.path.exists(requirements_file):
        print("O arquivo requirements.txt não está presente nesse diretório")
        return False

    python_path = os.path.join(
        diretorio_projeto,
        "venv",
        "bin",
        "python"
    )

    try:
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

        print("Dependências instaladas com sucesso")
        return True

    except subprocess.CalledProcessError as e:
        print(f"Erro ao instalar dependências: {e}")
        return False


def main():
    if len(sys.argv) < 2:
        print("Uso: python script.py <diretorio_do_projeto>")
        sys.exit(1)

    diretorio_projeto = sys.argv[1]
    requirements_file = os.path.join(
        diretorio_projeto,
        "requirements.txt"
    )

    ambiente_ok = criar_ambiente(diretorio_projeto)

    if ambiente_ok:
        instalar_dependencias(
            diretorio_projeto,
            requirements_file
        )


if __name__ == "__main__":
    main()
