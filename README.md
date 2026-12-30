# Loja Amostra

Loja virtual completa, com entrega em Palmeira dos Índios/AL e região.
Tudo é editável pelo dono no **Painel de ADM**, pelo celular, sem mexer em código:
nome da loja, logo, cor, banner de promoção, WhatsApp, horário, chave Pix,
formas de pagamento, pedido mínimo, retirada no local, categorias, produtos
(foto, preço, promoção, estoque), bairros de entrega com taxa, cupons de
desconto e pedidos com status.

Os produtos, preços e bairros que vêm na loja são **de amostra**. Troque tudo
no Painel.

## Dois links: um para os clientes, um só do dono

- **Loja para divulgar aos clientes:** https://felipe6459.github.io/Loja-Amostra/
  É a vitrine pública, sem botão de Painel.
- **Painel só do dono:** https://felipe6459.github.io/Loja-Amostra/painel.html
  Não divulgue este link. Ele pede o login/senha do dono.

## Como o dono entra no Painel

1. Abra o link do Painel: https://felipe6459.github.io/Loja-Amostra/painel.html
2. No primeiro acesso, crie a senha do dono e guarde bem.
3. Pronto: botão verde **+ Novo produto**, seção **Minha loja**, **Entrega**,
   **Cupons** e **Pedidos**.

## Ligar o banco de dados (para vender de verdade)

Sem o banco, a loja funciona neste aparelho (bom para testar). Para os pedidos
dos clientes chegarem e você editar de qualquer aparelho, ligue o Supabase
(grátis para começar):

1. Crie um projeto em https://supabase.com (plano Free).
2. No projeto, abra **SQL Editor**, cole o conteúdo de `supabase/setup.sql`
   e clique em **Run**.
3. Em **Authentication → Users**, crie o usuário do dono (seu e-mail e uma
   senha forte). É esse e-mail e senha que abrem o Painel depois.
4. Em **Project Settings → API**, copie a **URL do projeto** e a chave
   **anon / publishable** (a pública). Nunca use a chave `service_role` no site.
5. Cole os dois no arquivo `config.js` deste repositório — ou, mais fácil,
   abra o Painel → **Minha loja → Banco de dados** e cole lá.
6. Entre no Painel com o e-mail e a senha do dono. Na primeira entrada, os
   produtos de amostra são gravados no banco automaticamente.

## Publicar no GitHub Pages

1. No repositório, abra **Settings → Pages**.
2. Em **Build and deployment**, escolha **Deploy from a branch**,
   branch **main**, pasta **/ (root)** e salve.
3. Em alguns minutos a loja fica no ar em
   `https://felipe6459.github.io/Loja-Amostra/`.

Depois, quando comprar o domínio, é só apontar o domínio para esse endereço
em **Settings → Pages → Custom domain**. Não precisa refazer a loja.
