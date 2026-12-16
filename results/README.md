cat > README.md <<'EOF'
# Testes automatizados - Swag Labs

26 casos de teste do [Swag Labs](https://www.saucedemo.com) com Robot Framework e SeleniumLibrary: login, ordenação, carrinho, menu lateral e checkout.

## Requisitos
- Python 3.10+
- Google Chrome

## Instalação
```bash
python3 -m venv venv
source venv/bin/activate
python -m pip install -r requirements.txt
```
No Windows, ative com `venv\Scripts\activate`.

## Como rodar
```bash
python -m robot --outputdir results tests
```

O resultado fica em `results/report.html`.

## Estrutura
- `tests/`: casos de teste
- `resources/`: keywords e page objects
- `variables/`: URL, usuário e navegador
EOF