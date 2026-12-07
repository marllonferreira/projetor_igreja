# Projetor Igreja

<div align="center">
  <img src="doc/icon.png" width="100" height="100" alt="Projetor Igreja">
  <br><br>
  <p>
    <img src="https://img.shields.io/badge/vers%C3%A3o-3.8.3-blue.svg" alt="Versão">
    <a href="https://chromewebstore.google.com/detail/projetor-igreja/enfkidalhbngabdajoohllaoghhpgfgg" target="_blank"><img src="https://img.shields.io/badge/Chrome%20Web%20Store-Instalar%20Extens%C3%A3o-4285F4?style=flat&logo=googlechrome&logoColor=white" alt="Chrome Web Store"></a>
    <img src="https://img.shields.io/badge/plataforma-Chrome%20Extension-4285F4.svg" alt="Plataforma">
    <img src="https://img.shields.io/badge/HTML5%20|%20CSS3%20|%20JS-Vanilla-F7DF1E.svg" alt="Tecnologias">
    <a href="LICENSE"><img src="https://img.shields.io/badge/licen%C3%A7a-MIT-green.svg" alt="Licença"></a>
  </p>
</div>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="doc/youtube.PNG" width="200" alt="Módulo YouTube"><br><b>YouTube</b></td>
      <td align="center"><img src="doc/media.PNG" width="200" alt="Módulo Mídia"><br><b>Mídia</b></td>
      <td align="center"><img src="doc/biblia.PNG" width="200" alt="Módulo Bíblia"><br><b>Bíblia</b></td>
      <td align="center"><img src="doc/time.PNG" width="200" alt="Módulo Time"><br><b>Time</b></td>
    </tr>
  </table>
</div>

Uma extensão para navegadores baseados em Chromium (Google Chrome, Edge, Brave) desenvolvida especificamente para facilitar e profissionalizar a projeção multimídia em igrejas, cultos e eventos. Com um **sistema modular**, ela permite gerenciar de um só lugar projeções de vídeos do YouTube, leitura de versículos bíblicos e exibição de imagens locais, tudo com um painel de controle remoto avançado e uma saída de vídeo extremamente limpa.

## 🧩 Módulos do Sistema

### 🔴 Módulo YouTube
- **Limpeza Visual Absoluta no Telão:** Oculta completamente barra de pesquisa, comentários, vídeos sugeridos, chat ao vivo, título do vídeo, sugestões de fim de vídeo (Endscreens) e cards interativos. A tela de projeção se mantém 100% limpa, exibindo apenas o conteúdo do vídeo e a tela preta no final.
- **🛡️ Bloqueio e Aceleração Silenciosa de Anúncios:** Sistema automático que intercepta propagandas na tela de projeção. O áudio do anúncio é silenciado preventivamente, a reprodução é acelerada para 16x ou avançada imediatamente para o final, e botões de pular ("Pular Anúncio") são clicados no mesmo instante em que surgem, evitando constrangimentos sonoros ou visuais durante o culto.
- **🎬 Modo Cortina / Dimming de Anúncios no Telão:** Quando ativado nas preferências, aplica escurecimento profundo (94%) e desfoque óptico (*blur*) no telão durante propagandas do YouTube, impedindo a exibição de logotipos e comerciais para a congregação. O painel do operador exibe um badge visual pulsante (`🟡 Anúncio no telão`), permitindo monitorar o processo em tempo real.
- **📊 Contador e Histórico de Anúncios Pulados:** Identifica com precisão cada anúncio individual interceptado na tela de projeção (mesmo em blocos de anúncios duplos do YouTube, como "1 de 2" e "2 de 2"). O sistema registra os eventos e permite acompanhar a contagem ao vivo na aba Sobre.
- **🔇 Mudo e Pausa Automáticos na Tela Principal:** Quando ativado nas preferências, silencia e pausa imediatamente qualquer vídeo reproduzido na aba do operador (tela principal) enquanto o telão estiver em uso. A interceptação é contínua e inteligente, barrando até reproduções automáticas acidentais geradas por ações nativas do YouTube (como redimensionar a tela).
- **🔊 Reset Inteligente de Volume:** O nível de volume do player na aba de projeção preserva a sua configuração durante o uso ativo, mas retorna automaticamente ao padrão de 100% caso o navegador seja completamente fechado e reaberto, garantindo previsibilidade no próximo culto.
- **Controle Remoto Sincronizado em Tempo Real:** Play/Pause, Stop (escurece a tela e reinicia o tempo), Tela Cheia e Controle de Volume (com botão Mute) atualizados em tempo real via sincronização reativa, sem necessidade de reabrir o popup.
- **Acompanhamento de Status:** Barra de progresso visível no popup mostrando o tempo decorrido e o título do vídeo atual.
- **Modo Blackout (Pós-Culto):** Quando o vídeo termina, a tela escurece e bloqueia o autoplay nativo do YouTube, evitando vídeos surpresas.
- **Bloqueio Automático de Legendas e Autoplay:** Desativação contínua e universal de legendas sobrepostas e do autoplay do YouTube na janela de projeção, compatível com Chrome e Microsoft Edge.
- **🔊 Transição Suave de Áudio (Fade In / Fade Out):** Ao pausar (Pause) ou parar (Stop) o vídeo, o volume diminui gradativamente em uma fração de segundo (~800ms) antes da interrupção, eliminando cortes secos. Ao retomar o Play (despausar), o áudio realiza uma entrada suave (Fade In) subindo gradualmente até o volume configurado, garantindo uma experiência sonora agradável e profissional no ambiente da igreja sem sustos ou picos acústicos.
- **🆕 Lista de Reprodução Inteligente:** Monte uma fila de vídeos do YouTube diretamente no popup. Ao terminar um vídeo, a extensão avança automaticamente para o próximo da lista — na ordem correta — mesmo com o popup fechado. A fila é preservada durante toda a sessão (mesmo se o telão for fechado acidentalmente) e pode ser reordenada ou limpa a qualquer momento.

### 🖼️ Módulo Mídia (Imagens)
- **Seleção Flexível:** Carregue arquivos de imagem individuais ou selecione uma pasta inteira de uma vez.
- **Galeria Interativa:** Visualize miniaturas das mídias carregadas com destaque na imagem que está sendo projetada.
- **Manipulação Ao Vivo:** Ajuste o zoom para adequar à tela e rotacione as imagens em 90 graus (ideal para fotos de celular).
- **Transição Suave:** Encerre a apresentação de mídia a qualquer momento com um clique, aplicando um "fade out" escuro na tela.

### 📖 Módulo Bíblia
- **Projeção de Versículos (13 Traduções em Português):** Escolha entre 13 versões completas em português (ARA, NAA, ARC, ACF, NVI, NVT, NTLH, A21, KJA, NBV, VFL, TB e OL), organizadas por relevância de uso nos cultos, além de Livro, Capítulo e versículos desejados.
- **🛡️ Multi-API com Contingência e Texto Limpo:** Arquitetura com fonte primária dedicada e contingência automática em segundo plano para máxima estabilidade durante o culto, com higienização automática que remove marcações residuais de notas de rodapé para exibir o texto limpo no telão.
- **👁️ Pré-Visualização / Preview de Texto:** Visor inteligente integrado no painel do operador que exibe o versículo selecionado antes do envio ao telão, permitindo conferir a redação e passagens agrupadas com total segurança.
- **Paginação:** Agrupe múltiplos versículos por tela (ex: 3 versículos por vez) e passe os "slides" facilmente pelos botões de Anterior/Próximo.
- **Ajustes Rápidos:** Possibilidade de ajustar o Zoom rapidamente de dentro do próprio painel para melhorar a legibilidade no telão.

### ⏰ Módulo Time
- **Contagem Regressiva e Progressiva:** Configure facilmente um timer (regressivo) ou cronômetro (progressivo) para auxiliar pregadores, palestrantes ou ministérios no palco.
- **🚦 Alerta Visual Dinâmico:** Mudança automática da cor dos dígitos no telão para amarelo no tempo de aviso configurável, vermelho aos 10 segundos restantes e vermelho pulsante ao esgotar o tempo.
- **Relógio de Palco Visível:** Mantenha um relógio digital em tempo real discreto ou em destaque na tela.
- **Mensagens Livres:** Adicione recados curtos ou avisos na tela de projeção em conjunto com os contadores.
- **Controle Preciso:** Envie a configuração para a tela e dispare a contagem no momento exato (com opções de Iniciar, Pausar e Zerar), acompanhando tudo por um display de feedback dentro da própria extensão.

## 🚀 Recursos Principais
- **🎨 Nova Identidade Visual:** O novo design apresenta um fundo roxo vibrante em gradiente com elementos em branco e detalhes tridimensionais, unindo um símbolo de play, a projeção de luz e a presença marcante da cruz no projetor. O contraste aprimorado melhora a visibilidade na barra do navegador tanto em temas claros quanto escuros, padronizando a identidade visual da aplicação.
- **🎨 Sistema Completo de Temas:** A interface suporta os modos Claro, Escuro e Automático (baseado no sistema operacional), oferecendo conforto visual perfeito seja em ambientes muito iluminados ou escuros.
- **Gerenciamento Inteligente de Telão:** Botão para abrir o telão em uma janela limpa, com detecção automática do monitor secundário e opção de iniciar já em Fullscreen. A extensão **impede a abertura de múltiplos telões** se o telão já estiver aberto, ela exibe um aviso e coloca a janela existente em foco.
- **🖼️ Tela de Espera / Logotipo da Congregação:** Permite definir uma imagem ou logotipo oficial da igreja local para ser exibido automaticamente no telão durante repouso, abertura da projeção, parada no YouTube (Stop) ou encerramento de módulos. Mantém fundo preto clássico se não houver imagem.
- **Layout Adaptativo:** A interface do popup se ajusta automaticamente com base nos recursos habilitados nas preferências. Quando muitos itens estão visíveis ao mesmo tempo, um modo compacto é ativado para evitar barras de rolagem desnecessárias.
- **Menu de Preferências Centralizado em 5 Abas:** Personalize a extensão profundamente através da tela de configurações com novo design simétrico em card e sistema interativo de ajuda (`[?]`):
  - **Telão:** Monitor alvo (automático ou manual), Tela Cheia ao abrir, Botão Fechar Telão, resolução padrão e configuração da Tela de Espera / Logotipo.
  - **YouTube:** Ative ou desative itens da interface (Botão Parar, Tela Cheia, Controles de Volume, Barra de Progresso, Lista de Reprodução), funções de proteção da aba principal (Mudo Automático e Pausar Automaticamente) e Escurecer Anúncios no Telão (Modo Cortina).
  - **Bíblia:** Defina a cor padrão do texto, o nível de zoom inicial e escolha quais traduções ficarão visíveis no seletor principal.
  - **Mídia:** Ative a memorização das imagens importadas para não perdê-las ao fechar o navegador.
  - **Time:** Configure a cor do texto, tamanho da fonte, alinhamento e Alerta Visual com tempo de aviso em minutos.
- **Armazenamento Seguro:** As imagens carregadas na mídia ficam salvas no armazenamento local, permitindo carregar várias imagens em alta resolução sem perda de dados entre sessões.
- **📊 Contador de Anúncios e Modal de Histórico:** Quer saber quantas propagandas foram evitadas durante o culto? Clique no ícone de informação (**ℹ️**) no topo da extensão (aba **Sobre**) para visualizar o item *"Anúncios no telão: X pulados"*, que rastreia individualmente cada anúncio pulado no telão (incluindo sequências de "1 de 2" e "2 de 2"). Clicando sobre o número, a extensão abre um modal dinâmico e elegante com a data, horário e histórico de cada interceptação, além de um botão prático para copiar o relatório para a área de transferência. O contador é limpo automaticamente ao fechar o telão.
- **🔄 Atualizações Automáticas via Chrome Web Store:** Com a instalação oficial pela loja do Chrome, a extensão recebe correções e melhorias automaticamente e de forma transparente pelo navegador.
- **Navegação e Notas na Aba Sobre:** Você pode consultar a qualquer momento as notas completas de todas as versões acessando o botão "📋 Notas de Lançamento (Releases)" ou ir diretamente ao repositório usando o botão "🔗 Repositório e Código-Fonte", ambos perfeitamente integrados ao painel Sobre a extensão.

---

## 🎬 Vídeos

> Já conhece a extensão? Agora assista aos vídeos tutoriais antes de instalar — é rápido e vai te poupar tempo!

<div align="center">
  <table>
    <tr>
      <td align="center" width="33%">
        <a href="https://youtu.be/hCt7P8F9ORo" target="_blank">
          <img src="https://img.youtube.com/vi/hCt7P8F9ORo/mqdefault.jpg" width="260" alt="Apresentação do Projetor Igreja"><br>
          <b>📺 Apresentação</b>
        </a><br>
        <sub>Conheça o projeto e veja como ele funciona</sub>
      </td>
      <td align="center" width="33%">
        <a href="https://youtu.be/UQUzIZWk8N4" target="_blank">
          <img src="https://img.youtube.com/vi/UQUzIZWk8N4/mqdefault.jpg" width="260" alt="Como Instalar o Projetor Igreja"><br>
          <b>⚙️ Como Instalar</b>
        </a><br>
        <sub>Passo a passo completo de instalação</sub>
      </td>
      <td align="center" width="33%">
        <a href="https://youtu.be/VrGopnWD7Bc" target="_blank">
          <img src="https://img.youtube.com/vi/VrGopnWD7Bc/mqdefault.jpg" width="260" alt="Como Atualizar o Projetor Igreja"><br>
          <b>🔄 Como Atualizar</b>
        </a><br>
        <sub>Saiba como manter a extensão atualizada</sub>
      </td>
    </tr>
  </table>
  <br>
  <a href="https://www.youtube.com/playlist?list=PLQTYxYYTCs1E" target="_blank">
    <img src="https://img.shields.io/badge/▶%20Ver%20Playlist%20Completa-FF0000?style=for-the-badge&logo=youtube&logoColor=white" alt="Ver Playlist Completa no YouTube">
  </a>
</div>

---

## 📦 Como Instalar a Extensão

### ⭐ Método Oficial e Recomendado: Chrome Web Store (1 Clique)

A maneira mais rápida, segura e prática de instalar o **Projetor Igreja** é diretamente pela loja oficial de extensões do Google Chrome:

<div align="center">
  <br>
  <a href="https://chromewebstore.google.com/detail/projetor-igreja/enfkidalhbngabdajoohllaoghhpgfgg" target="_blank">
    <img src="https://img.shields.io/badge/Instalar%20no%20Google%20Chrome-Chrome%20Web%20Store-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Instalar na Chrome Web Store" height="46">
  </a>
  <br><br>
</div>

1. Acesse a página do [**Projetor Igreja na Chrome Web Store**](https://chromewebstore.google.com/detail/projetor-igreja/enfkidalhbngabdajoohllaoghhpgfgg).
2. Clique no botão **"Usar no Chrome"** (ou "Adicionar ao Chrome").
3. Confirme clicando em **"Adicionar extensão"**.
4. **Fixe o ícone:** Clique no ícone de "quebra-cabeça" 🧩 na barra superior do navegador e clique no botão de fixar (pin) ao lado do Projetor Igreja.

> 💡 **Vantagem:** Instalando pela loja, você recebe todas as atualizações futuras de forma 100% automática pelo navegador, sem precisar reinstalar arquivos!

---

### 🛠️ Método Alternativo: Instalação Manual (Modo Desenvolvedor)

Ideal para testes locais, congregações sem acesso frequente à internet ou desenvolvedores que desejam executar o código-fonte avulso:

> 🎥 Prefere assistir? Veja o [**vídeo de instalação manual completo**](https://youtu.be/UQUzIZWk8N4) no YouTube.

1. **Baixe o pacote:** Na lateral direita da página, procure pela seção **Releases**. Clique na versão mais recente e faça o download do arquivo `projetor_igreja_v3.8.3.zip`. Após baixar, extraia os arquivos em uma pasta permanente no seu computador.
2. **Acesse as Extensões:** Abra o seu navegador (Chrome/Edge/Brave), digite na barra de endereços `chrome://extensions/` e pressione **Enter**.
3. **Modo do Desenvolvedor:** No canto superior direito, ative a chave **"Modo do desenvolvedor"** (Developer mode).
4. **Carregar a Extensão:** Clique no botão **"Carregar sem compactação"** (Load unpacked) no canto superior esquerdo.
5. **Selecione a Pasta:** Navegue até a pasta onde você extraiu a extensão (a pasta que contém o arquivo `manifest.json`) e selecione-a.
6. **Fixe o ícone!** A extensão aparecerá na lista. Clique no ícone de "quebra-cabeça" 🧩 na barra do navegador e **fixe (pin)** o Projetor Igreja.

### 🔄 Como Atualizar a Extensão

- **Instalação via Chrome Web Store:** As atualizações são 100% automáticas gerenciadas pelo próprio Google Chrome. Nenhuma ação manual é necessária.
- **Instalação Manual (Modo Desenvolvedor):**
  1. Baixe o novo arquivo compactado (`projetor_igreja_vX.X.X.zip`) na seção de Releases no GitHub.
  2. Extraia o conteúdo substituindo os arquivos na mesma pasta usada na instalação anterior.
  3. Vá em `chrome://extensions/` e clique no botão de **Recarregar (seta circular)** no card do Projetor Igreja.

## 💻 Como Usar

1. Clique no ícone da extensão na barra superior para abrir o popup.
2. Clique no botão **"Abrir Telão"**. Uma tela escura se abrirá no seu segundo monitor (projetor).
3. **Para YouTube:** No seu navegador, abra um vídeo no YouTube, selecione a aba 🔴 YouTube no popup e clique em **"Projetar Atual"**.
   - Para montar uma fila, após projetar o primeiro vídeo, clique em **"Adicionar à Lista"** para cada vídeo que quiser enfileirar. A extensão avançará automaticamente na ordem.
4. **Para Mídia:** Selecione a aba 🖼️ Mídia, carregue as imagens que vai usar no culto e clique na imagem desejada para enviá-la ao telão instantaneamente.
5. **Para Bíblia:** Selecione a aba 📖 Bíblia, escolha o texto, os ajustes de formatação e clique em "Projetar". Navegue pelos versículos com os botões de Avançar/Voltar.
6. **Para Time:** Selecione a aba ⏰ Time, defina o tempo e as opções desejadas e clique em "Projetar" (o tempo ficará pausado na tela). Em seguida, clique em "Iniciar" para dar o play na contagem acompanhando pelo painel.
7. **(Dica - Contador de Anúncios)** Clique no ícone de informação **ℹ️** (aba **Sobre**) no topo do popup para conferir quantos anúncios foram pulados durante a sessão. Se quiser guardar o histórico, basta clicar no número para baixar um arquivo `.txt` detalhado!
8. **(Dica - Configurações)** Clique no ícone de "Engrenagem" ⚙️ para abrir as Preferências e deixar a extensão do seu jeito!

## 🤝 Apoie o Projeto

Se o **Projetor Igreja** tem ajudado no ministério de multimídia da sua igreja e facilitado a transmissão/projeção dos cultos, considere fazer uma doação para apoiar o desenvolvimento contínuo e a manutenção do projeto!

<div align="center">
  <h3>💚 Faça uma Doação via Pix</h3>
  <table>
    <tr>
      <td align="center">
        <img src="doc/pix_qrcode.png" width="220" alt="QR Code Pix Doação"><br><br>
        <b>Chave Pix (Aleatória):</b><br><br>
        <code>e48668fe-55d7-4a33-96a3-d7c283f82565</code>
      </td>
    </tr>
  </table>
</div>

---

## 📄 Licença

Este projeto é de código aberto e está sob a licença [MIT](LICENSE). Sinta-se à vontade para usar, modificar e distribuir o código conforme necessário em sua congregação.
