# Sistema de lojas — venda para vários lojistas no mesmo projeto

Loja virtual completa de produtos físicos, com entrega em Palmeira dos
Índios/AL e região, feita para o dono do sistema **vender para vários
lojistas** usando o mesmo site:

- **Dono do sistema (você):** entra no Painel, cria a loja e o login de cada
  lojista que comprar, vê todas as lojas e pausa/reativa a loja de quem não
  pagar.
- **Cada lojista:** tem login próprio e Painel próprio. Edita só a loja dele
  (nome, logo, cor, banner, WhatsApp, horário, chave Pix, formas de
  pagamento, pedido mínimo, retirada, categorias, produtos com foto, preço,
  promoção, estoque, bairros de entrega com taxa e cupons) e vê só os
  pedidos dele. Um lojista não acessa a loja do outro, nem mudando o link:
  o isolamento é garantido pelas regras do banco (`firestore.rules`).
- **Cada loja tem o link dela**, no mesmo site:
  `https://felipe6459.github.io/Loja-Amostra/?loja=<final-do-link>`
  Exemplo: `?loja=bijuterias-da-maria`. A loja de amostra continua em
  `?loja=amostra` (e também no link sem nada) para testar e mostrar.
- **Painel (um link só, para você e para todos os lojistas):**
  https://felipe6459.github.io/Loja-Amostra/painel.html
  A vitrine pública não tem botão de Painel.
- **Cliente:** abre o link da loja, monta o carrinho, usa cupom, finaliza com
  entrega por bairro ou retirada, Pix ou pagar na entrega — e o pedido cai
  no Painel daquele lojista. Cliente não lê pedido de ninguém.

Os produtos, preços e bairros que vêm em cada loja nova são **de amostra**
(mercadinho). O lojista troca tudo no Painel dele — por exemplo, categorias
de bijuteria: brincos, colares, pulseiras, anéis.

## Banco de dados: Firebase grátis, separado do GestorPro

O sistema usa **Firebase (plano Spark, grátis e sem cartão)**: login por
e-mail/senha (Authentication) + banco (Firestore). É separado do Supabase do
GestorPro e não mistura nada.

Fotos de produto e logo são **comprimidas no navegador** e guardadas dentro
do próprio banco. Isso é de propósito: o armazenamento de arquivos do
Firebase (Cloud Storage) hoje exige o plano pago Blaze, então a loja não
depende dele e continua 100% no plano grátis.

Limites do plano grátis que importam: 1 GiB de banco, 50 mil leituras e
20 mil gravações por dia. Para começar e vender as primeiras lojas, sobra.
Se um dia apertar, aí se avalia o plano pago com o dinheiro das mensalidades.

### Ligar o Firebase (uma vez só)

1. Crie um projeto grátis em https://console.firebase.google.com
   (plano Spark; não precisa cadastrar cartão).
2. No projeto, abra **Authentication → Sign-in method** e ative
   **E-mail/senha**.
3. Abra **Firestore Database → Criar banco de dados** (modo de produção).
4. Na aba **Regras** do Firestore, apague o conteúdo e cole o arquivo
   `firestore.rules` deste repositório. Clique em **Publicar**.
5. Em **Authentication → Users**, crie o **seu** usuário (seu e-mail e uma
   senha forte). Copie o **UID** que aparece na lista.
6. No Firestore, crie a coleção `config` com o documento `sistema` e o campo
   `superadmins` do tipo **array**, contendo o seu UID. É isso que te marca
   como dono do sistema.
7. Ainda no Firestore, crie a coleção `usuarios` com um documento cujo ID é
   o seu UID, com os campos: `email` (seu e-mail), `papel` = `super` e
   `lojaSlug` = `` (vazio).
8. Em **Configurações do projeto → Seus aplicativos**, registre um aplicativo
   **Web** e copie a configuração pública (`apiKey`, `authDomain`,
   `projectId`, `appId`) para o arquivo `config.js` deste repositório.
   Essa configuração pode ficar no site; quem protege os dados são as
   regras do passo 4. Nunca coloque senha nem chave secreta no código.
9. Abra o Painel, entre com o seu e-mail e senha e toque em
   **Criar loja de amostra** para testar. Depois, em **Lojas do sistema**,
   use **+ Nova loja de lojista** para cada cliente que comprar: nome da
   loja, final do link, e-mail e senha temporária do lojista. Entregue a ele
   o link da loja, o link do Painel e o login.

Sem o Firebase ligado, o Painel abre em **modo de teste neste aparelho**:
você cria seu login de dono do sistema, cria lojas e lojistas e testa tudo
no seu celular. Os dados ficam só nesse aparelho; para vender de verdade,
ligue o Firebase.

## Publicar no GitHub Pages

Já publicado: branch **main**, pasta **/ (root)**, em
https://felipe6459.github.io/Loja-Amostra/

Depois, quando comprar o domínio, é só apontar o domínio para esse endereço
em **Settings → Pages → Custom domain**. Não precisa refazer nada: os links
das lojas continuam os mesmos, só muda o começo do endereço.
