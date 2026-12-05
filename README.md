# O Dia a Dia de um QA: A Prática de Testes Manuais Funcionais

Desafio de projeto do bootcamp **PcD Tech Bradesco - Java & QA Developer** da [DIO](https://www.dio.me).

Documentação de testes manuais funcionais para um **e-commerce fictício (Loja Virtual)**, seguindo o fluxo de trabalho ágil: histórias de usuário → planning → mapa mental → cenários (BDD/Gherkin) → casos de teste.

## 📌 Fluxo de trabalho (Jira)

`Backlog → To Do → In Progress → Code Review → Testing → Done`

Bugs encontrados na coluna **Testing** voltam para **In Progress** com evidências (prints, passos para reproduzir, resultado esperado x obtido).

## 📖 Histórias de Usuário

### US01 - Login
**Como** cliente cadastrado
**Quero** acessar minha conta com e-mail e senha
**Para** acompanhar meus pedidos e finalizar compras

**Critérios de aceite:**
- Login com e-mail e senha válidos redireciona para "Minha Conta"
- E-mail ou senha inválidos exibem a mensagem "Usuário ou senha inválidos"
- Campos obrigatórios vazios exibem mensagem de campo obrigatório
- Após 3 tentativas inválidas a conta é bloqueada por 15 minutos

### US02 - Carrinho de compras
**Como** cliente da loja
**Quero** adicionar produtos ao carrinho
**Para** comprá-los posteriormente

**Critérios de aceite:**
- É possível adicionar no máximo 10 unidades do mesmo produto
- O valor total é atualizado ao alterar a quantidade
- É possível remover itens do carrinho
- Produtos sem estoque não podem ser adicionados

### US03 - Checkout
**Como** cliente logado
**Quero** finalizar minha compra
**Para** receber os produtos em casa

**Critérios de aceite:**
- Nome, endereço, CEP, telefone e e-mail são obrigatórios
- CEP inválido exibe mensagem de erro
- Pedido finalizado exibe número do pedido e envia e-mail de confirmação

## 🧠 Mapa Mental

```mermaid
mindmap
  root((Loja Virtual))
    Login
      Credenciais válidas
      Senha inválida
      E-mail inválido
      Campos vazios
      Bloqueio após 3 tentativas
    Carrinho
      Adicionar produto
      Limite de 10 unidades
      Atualizar quantidade
      Remover produto
      Produto sem estoque
    Checkout
      Campos obrigatórios
      CEP inválido
      Pedido concluído
      E-mail de confirmação
```

## 🥒 Cenários de Teste (BDD / Gherkin)

Os cenários completos estão na pasta [`features`](features).

```gherkin
Funcionalidade: Login
  Como cliente cadastrado
  Quero acessar minha conta
  Para acompanhar meus pedidos

  Contexto:
    Dado que estou na página de login

  Cenário: Login com credenciais válidas
    Quando informo e-mail "cliente@teste.com" e senha "Senha@123"
    E clico em "Entrar"
    Então devo ser redirecionado para "Minha Conta"

  Esquema do Cenário: Login com credenciais inválidas
    Quando informo e-mail "<email>" e senha "<senha>"
    E clico em "Entrar"
    Então devo ver a mensagem "<mensagem>"

    Exemplos:
      | email             | senha     | mensagem                    |
      | cliente@teste.com | errada    | Usuário ou senha inválidos  |
      | invalido@teste    | Senha@123 | Usuário ou senha inválidos  |
      |                   | Senha@123 | Campo e-mail é obrigatório  |
      | cliente@teste.com |           | Campo senha é obrigatório   |
```

## ✅ Casos de Teste

| ID | História | Título | Pré-condição | Passos | Resultado esperado | Prioridade |
|----|----------|--------|--------------|--------|--------------------|-----------|
| CT01 | US01 | Login válido | Usuário cadastrado | 1. Acessar login 2. Informar e-mail e senha válidos 3. Clicar em Entrar | Redireciona para "Minha Conta" | Alta |
| CT02 | US01 | Senha inválida | Usuário cadastrado | 1. Acessar login 2. Informar senha errada 3. Clicar em Entrar | Mensagem "Usuário ou senha inválidos" | Alta |
| CT03 | US01 | Campos vazios | - | 1. Acessar login 2. Clicar em Entrar sem preencher | Mensagens de campo obrigatório | Média |
| CT04 | US01 | Bloqueio de conta | Usuário cadastrado | 1. Errar a senha 3 vezes | Conta bloqueada por 15 minutos | Alta |
| CT05 | US02 | Adicionar produto | Produto com estoque | 1. Abrir produto 2. Clicar em "Adicionar ao carrinho" | Produto aparece no carrinho | Alta |
| CT06 | US02 | Limite de unidades | Produto no carrinho | 1. Alterar quantidade para 11 | Sistema impede e informa limite de 10 | Média |
| CT07 | US02 | Atualizar total | Produto no carrinho | 1. Alterar quantidade de 1 para 3 | Total = preço x 3 | Alta |
| CT08 | US02 | Remover produto | Produto no carrinho | 1. Clicar em "Remover" | Carrinho vazio | Média |
| CT09 | US02 | Produto sem estoque | Produto sem estoque | 1. Abrir produto | Botão "Adicionar" desabilitado | Média |
| CT10 | US03 | Campos obrigatórios | Logado, carrinho com item | 1. Ir ao checkout 2. Finalizar sem preencher | Mensagens de campo obrigatório | Alta |
| CT11 | US03 | CEP inválido | Logado, carrinho com item | 1. Informar CEP "00000-000" | Mensagem "CEP inválido" | Média |
| CT12 | US03 | Compra concluída | Logado, carrinho com item | 1. Preencher dados válidos 2. Finalizar | Exibe nº do pedido e envia e-mail | Alta |

## 🐞 Modelo de Report de Bug

- **Título:** [Carrinho] Total não atualiza ao alterar quantidade
- **Ambiente:** Chrome 131 / Windows 11 / Homologação
- **Passos:** 1. Adicionar produto 2. Alterar quantidade para 3
- **Resultado esperado:** Total = preço x 3
- **Resultado obtido:** Total permanece com o valor de 1 unidade
- **Severidade:** Alta
- **Evidência:** print/vídeo anexado

## 🛠️ Ferramentas

Jira · Confluence · Gherkin · Mermaid

## 👩‍💻 Autora

Nayara Vieira — [LinkedIn](https://www.linkedin.com/in/nayaravieira-pcd/) · [GitHub](https://github.com/DevNayaraVieiraa)
