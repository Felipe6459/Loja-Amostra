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
- **Cliente:** abre o link da loja, pode **criar conta** (nome, e-mail,
  senha, WhatsApp e endereço salvo), monta o carrinho, usa cupom e finaliza
  com entrega por bairro ou retirada. Pagando no **Pix**, a própria loja
  mostra o **QR code e o Pix copia-e-cola com o valor exato**, gerados a
  partir da chave Pix que o lojista cadastrou no Painel dele. O cliente toca
  em **"Já paguei"** e pode **enviar a foto do comprovante**; o lojista
  confere no banco dele e confirma em **"Conferi o Pix"** no Painel.
  O pedido cai no Painel daquele lojista com nome, telefone, endereço,
  itens, valores, cupom e status, com **alerta de pedido novo**. Logado, o
  cliente vê tudo em **"Minhas compras"**: itens, valor, endereço,
  andamento do pedido e situação do pagamento. Comprar como visitante
  continua permitido, mas não aparece no histórico. Cliente só lê os
  pedidos dele; ninguém lê pedido dos outros.

Os produtos, preços e bairros que vêm em cada loja nova são **de amostra**
elegante. O lojista troca tudo no Painel dele — por exemplo, categorias
de bijuteria: brincos, colares, pulseiras, anéis. Para o Pix funcionar, o
lojista precisa cadastrar a **chave Pix dele** em Painel → Minha loja →
Chave Pix. Sem chave cadastrada, a loja avisa no fechamento e não gera Pix
falso.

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

### Firebase já ligado

Projeto **Loja-Amostra** (`loja-amostra`), plano Spark grátis: Authentication e-mail/senha ativado, Firestore em produção (southamerica-east1) com `firestore.rules` publicado, app Web registrado e configuração pública já preenchida em `config.js`. Falta só o primeiro dono: criar o usuário do Felipe no Firebase Authentication, copiar o UID e criar `config/sistema` (`superadmins=[UID]`) e `usuarios/{UID}` (`email`, `papel=super`, `lojaSlug=""`). Depois ele entra no Painel e toca em **Criar loja de amostra**.

### Como o Firebase foi ligado (referência)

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

Sem o Firebase ligado, o site abre em **modo de teste neste aparelho**
(com aviso na tela): você cria seu login de dono do sistema, cria lojas e
lojistas, cria conta de cliente, compra, gera o Pix copia-e-cola, envia
comprovante e vê o pedido no Painel — tudo no seu celular. Os dados ficam
só nesse aparelho; para vender de verdade, com cadastro e pedidos valendo
de qualquer aparelho, ligue o Firebase pelos passos acima.

## Pagamento Pix: etapa atual e próxima

Nesta etapa o Pix é **copia-e-cola/QR gerado na loja** com a chave do
lojista e valor exato do pedido, e a confirmação é **conferida pelo
lojista** no Painel (o cliente avisa "Já paguei" e pode mandar o
comprovante).

No Painel → **Integrações → Integração Pix**, o lojista já escolhe como
quer receber: **chave Pix da loja** (funcionando agora), **Mercado Pago**
ou **Asaas** (confirmação automática). A confirmação automática, sem
comprovante, depende do **servidor de pagamentos do sistema**: é ele que
guarda a chave de API de cada lojista protegida, gera a cobrança no
Mercado Pago/Asaas e recebe o aviso de pagamento (webhook) para marcar o
pedido como pago sozinho. Por segurança, a chave de API **nunca** fica no
navegador do cliente nem em texto aberto no banco — a tela de integração
não salva chave nenhuma enquanto o servidor não existe.

## WhatsApp da loja e Instagram

Em Painel → **Minha loja**, o lojista cadastra o **WhatsApp** e o
**Instagram** (@usuário ou link) e escolhe mostrar ou ocultar cada botão.
Na vitrine aparecem botões flutuantes discretos de WhatsApp e Instagram
(sem preencher, o botão não aparece), além de "Siga no Instagram" no bloco
de atendimento.

Em Painel → **Integrações → WhatsApp da loja** fica preparada a conexão
para aviso automático de pedido novo/pagamento, igual ao bot do GestorPro.
Dois caminhos: **ler QR code** (exige servidor ligado mantendo a sessão de
cada lojista, como o bot no FadeHost; caminho não oficial, com risco de
bloqueio do número) ou **API oficial do WhatsApp** (conta WhatsApp
Business, número dedicado, modelos de mensagem aprovados e possível custo
por conversa). Enquanto o servidor do WhatsApp não estiver ligado, a tela
mostra "ainda não conectado" e nenhum aviso automático é fingido: o pedido
continua chegando no Painel com alerta.

## Publicar no GitHub Pages

Já publicado: branch **main**, pasta **/ (root)**, em
https://felipe6459.github.io/Loja-Amostra/

Depois, quando comprar o domínio, é só apontar o domínio para esse endereço
em **Settings → Pages → Custom domain**. Não precisa refazer nada: os links
das lojas continuam os mesmos, só muda o começo do endereço.
