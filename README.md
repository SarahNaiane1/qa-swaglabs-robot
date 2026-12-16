
# Testes automatizados - Swag Labs

26 casos de teste do [Swag Labs](https://www.saucedemo.com) com Robot Framework e SeleniumLibrary: login, ordenação, carrinho, menu lateral e checkout.

## Pré-requisitos
- Python 3.10 ou superior
- Google Chrome
- Git

## 1. Baixar o projeto
```bash
git clone https://github.com/SarahNaiane1/qa-swaglabs-robot.git
cd qa-swaglabs-robot
```

## 2. Instalar

### Ubuntu / Debian
```bash
sudo apt update
sudo apt install python3 python3-venv python3-pip
python3 -m venv venv
source venv/bin/activate
python -m pip install -r requirements.txt
```

### macOS
```bash
python3 -m venv venv
source venv/bin/activate
python -m pip install -r requirements.txt
```

### Windows (Prompt de Comando)
```bat
py -m venv venv
venv\Scripts\activate.bat
python -m pip install -r requirements.txt
```

### Windows (PowerShell)
```powershell
py -m venv venv
venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

## 3. Rodar os testes
Com o venv ativado, o comando é o mesmo em todos os sistemas:

```bash
python -m robot --outputdir results tests
```

Para rodar um teste específico:

```bash
python -m robot --outputdir results --include CT-001 tests
```

## 4. Ver o resultado
Abra `results/report.html` no navegador. Os detalhes de cada passo ficam em `results/log.html`.

## Configuração
Usuário, senha, URL e navegador ficam em `variables/env.py` e podem ser trocados pelas variáveis de ambiente `SAUCE_USER`, `SAUCE_PASSWORD`, `SAUCE_URL` e `BROWSER`.

## Estrutura
```
├── tests/              # casos de teste
├── resources/
│   ├── keywords/       # keywords comuns
│   └── pages/          # page objects
├── variables/          # configurações
└── requirements.txt    # dependências
```
