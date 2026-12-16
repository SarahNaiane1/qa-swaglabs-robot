# Report de QA - Swag Labs (16/12/2026)

## 1. Resumo
26 casos automatizados em Robot Framework. **Nenhum foi executado contra o sistema.**
Ainda não é possível dar recomendação de apto ou não apto, nem confirmar bugs.

## 2. Escopo e ambiente
- Origem: documentação enviada em imagens (Alishba Mumtaz, casos de 02/11/2024).
- Validação feita: `robot --dryrun`, Robot Framework 7.5.1, SeleniumLibrary 6.9.0. O dry run confere sintaxe e keywords; não abre o navegador nem valida seletores ou asserções.
- Impedimentos: www.saucedemo.com está bloqueado pela rede deste ambiente; a tentativa de compilar o app localmente, a partir do código público, foi negada por uma verificação automática de segurança e não foi refeita.

## 3. Totais
| Passou | Falhou | Bloqueado | Não executado |
|---|---|---|---|
| 0 | 0 | 0 | 26 |

Os "Pass" da documentação original não foram contados: não são execução nossa.

## 4. Matriz de cobertura
| Requisito | Página | Casos | Prioridade |
|---|---|---|---|
| RF-01 Login | 2-3 | CT-001 a CT-005 | Alta |
| RF-02 Ordenação de produtos | 3-5 | CT-006 a CT-009 | Média |
| RF-03 Carrinho | 5-6 | CT-010 a CT-015 | Alta |
| RF-04 Menu lateral | 6-7 | CT-016 a CT-018 | Média |
| RF-05 Checkout | 7-9 | CT-019 a CT-024 | Alta |
| RF-06 Imagens e total | 9 | CT-025, CT-026 | Média / Alta |

As prioridades foram atribuídas por mim; o documento não as traz. A página 1 não foi enviada: requisitos que só constem nela estão sem cobertura.

## 5. Bugs
Nenhum registrado, pois não houve execução.

## 6. Correções nos testes
CT-002, CT-003 e CT-004 usavam uma keyword inexistente, detectada no dry run. Substituída por `Login Nao Realizado`.

## 7. Dúvidas e riscos
1. **CT-005**: o documento espera mensagem pedindo os dois campos. O teste exige que ela cite username e password. Se o app validar um campo por vez, o teste falha: decidir se é bug ou erro do documento.
2. **CT-002**: o documento espera erro indicando usuário incorreto. O teste espera a mensagem genérica "Username and password do not match". Confirmar a regra.
3. **CT-018**: o documento só exige o carrinho vazio, e é só isso que o teste verifica. Definir se os botões "Remove" também devem voltar a "Add to cart".
4. **CT-021**: o documento não traz o texto do erro; o teste assume "First Name is required".
5. **CT-026**: o documento fala em total no carrinho; o teste valida subtotal e total na revisão do pedido. Confirmar.
6. **CT-016** depende de um site externo e pode falhar por rede (tag `externo`).
7. Seletores e textos foram escritos com base no que conheço do Swag Labs e não foram conferidos contra a página; a primeira execução pode pedir ajustes.
8. Casos sem cobertura no documento (sugestões): usuário bloqueado, checkout sem sobrenome, checkout sem CEP, acesso direto a `/inventory.html` sem login.

## 8. Como rodar
Ver `README.md`.
