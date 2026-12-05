# language: pt
Funcionalidade: Carrinho de compras
  Como cliente da loja
  Quero adicionar produtos ao carrinho
  Para comprá-los posteriormente

  Cenário: Adicionar produto com estoque
    Dado que estou na página de um produto com estoque
    Quando clico em "Adicionar ao carrinho"
    Então o produto deve aparecer no carrinho

  Cenário: Limite de 10 unidades por produto
    Dado que tenho um produto no carrinho
    Quando altero a quantidade para 11
    Então devo ver a mensagem "Limite máximo de 10 unidades"

  Cenário: Atualizar valor total
    Dado que tenho 1 unidade de um produto de R$ 50,00 no carrinho
    Quando altero a quantidade para 3
    Então o total deve ser R$ 150,00

  Cenário: Remover produto
    Dado que tenho um produto no carrinho
    Quando clico em "Remover"
    Então o carrinho deve ficar vazio

  Cenário: Produto sem estoque
    Dado que estou na página de um produto sem estoque
    Então o botão "Adicionar ao carrinho" deve estar desabilitado

Funcionalidade: Checkout
  Como cliente logado
  Quero finalizar minha compra
  Para receber os produtos em casa

  Contexto:
    Dado que estou logado
    E tenho um produto no carrinho
    E estou na página de checkout

  Cenário: Campos obrigatórios em branco
    Quando clico em "Finalizar compra" sem preencher os dados
    Então devo ver mensagens de campo obrigatório

  Cenário: CEP inválido
    Quando informo o CEP "00000-000"
    Então devo ver a mensagem "CEP inválido"

  Cenário: Compra concluída com sucesso
    Quando preencho todos os dados válidos
    E clico em "Finalizar compra"
    Então devo ver o número do pedido
    E devo receber um e-mail de confirmação
