# QA Swag Labs - Robot Framework

Automação dos 26 casos (TC01-TC26 da documentação = CT-001 a CT-026).

## Requisitos
Python 3.10+ e Google Chrome (o Selenium Manager baixa o chromedriver).

## Instalar
    python -m venv .venv
    # Windows PowerShell: .venv\Scripts\Activate.ps1
    # Linux/macOS:        source .venv/bin/activate
    pip install -r requirements.txt

## Configurar as credenciais
Use o usuário e a senha de teste da documentação (página 2).

Windows PowerShell:

    $env:SAUCE_USER="<usuario>"
    $env:SAUCE_PASSWORD="<senha>"
    $env:BROWSER="chrome"        # opcional: sem isso roda headless

Linux/macOS:

    export SAUCE_USER="<usuario>"
    export SAUCE_PASSWORD="<senha>"

`SAUCE_URL` é opcional (padrão: https://www.saucedemo.com).

## Executar
    robot --outputdir results tests/                  # tudo
    robot --outputdir results --include alta tests/   # prioridade alta
    robot --outputdir results --include CT-018 tests/ # um caso
    robot --outputdir results --exclude externo tests/ # sem o About (site externo)

Resultado em `results/report.html` e `results/log.html`.
