// Atualizar SOMENTE imagens da Felipe Importados.
// Rodar no console do Painel logado como dono do sistema:
// https://felipe6459.github.io/Loja-Amostra/painel.html?v=20261231.2#lojas
// Não altera preço, estoque, WhatsApp, Pix nem pedidos.
(async()=>{
  if(!usuario || usuario.papel!=="super"){console.error("Entre como dono do sistema primeiro.");return;}
  const raiz="https://felipe6459.github.io/Loja-Amostra/importados-assets/";
  const regras=[
    [/kit carregador tipo-c/,"kit-carregador-tipo-c"],[/kit carregador lightning/,"kit-carregador-lightning"],
    [/kit carregador v8/,"kit-carregador-v8"],[/cabo tipo-c/,"cabo-tipo-c"],
    [/cabo lightning/,"cabo-lightning"],[/cabo v8/,"cabo-v8"],
    [/capa antishock/,"capa-antishock"],[/pelicula/,"pelicula-vidro"],
    [/controle.*tv box/,"controle-tv-box"],[/^tv box/,"tv-box"],
    [/fone.*bluetooth/,"fone-bluetooth"],[/power bank/,"power-bank"],
    [/caixa de som/,"caixa-som-bluetooth"],[/smartwatch/,"smartwatch"],
    [/suporte veicular/,"suporte-veicular"],[/carregador veicular/,"carregador-veicular"],
    [/adaptador tipo-c.*p2/,"adaptador-tipo-c-p2"],[/cabo hdmi/,"cabo-hdmi"],
    [/fonte 12v/,"fonte-12v-tv-box"],[/mouse/,"mouse-sem-fio"],
    [/teclado/,"teclado-sem-fio"],[/pen drive/,"pen-drive-32gb"],
    [/cartao de memoria/,"cartao-memoria-64gb"],[/ring light/,"ring-light"],
    [/tripe/,"tripe-celular"],[/carregador por inducao/,"carregador-inducao"]];
  const ref=refLoja("importados");
  const loja=await ref.get();
  if(!loja.exists){console.error("Loja importados não encontrada.");return;}
  const settings={...(loja.data().settings||{}),
    bannerFoto:raiz+"banner-felipe-importados.svg",
    bannerTitulo:"Felipe Importados",
    bannerTexto:"Acessórios e importados com entrega em Palmeira dos Índios e região. Pague no Pix ou na entrega."};
  await ref.update({settings});
  const snap=await ref.collection("products").get();
  let atualizados=0; const semImagem=[];
  for(const doc of snap.docs){
    const nome=String(doc.data().nome||"").normalize("NFD").replace(/[\u0300-\u036f]/g,"").toLowerCase();
    const achou=regras.find(([re])=>re.test(nome));
    if(!achou){semImagem.push(doc.data().nome);continue;}
    await doc.ref.update({foto:raiz+achou[1]+".svg"});
    atualizados++;
  }
  console.log("Imagens atualizadas:",atualizados,"de",snap.size,"produtos. Sem imagem:",semImagem);
  await listarLojas(); renderAdm();
})();
