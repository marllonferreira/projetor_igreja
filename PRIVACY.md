# Política de Privacidade — Projetor Igreja

**Última atualização:** 29 de novembro de 2026

A extensão **Projetor Igreja** foi desenvolvida com foco total na privacidade, simplicidade e segurança dos seus usuários (operadores de mídia, voluntários e equipes de transmissão em igrejas e eventos).

Esta Política de Privacidade descreve de forma clara e transparente como as informações são tratadas pela extensão.

---

## 1. Coleta e Uso de Dados Pessoais

* **Nenhum dado pessoal é coletado:** O Projetor Igreja **não** coleta, **não** armazena, **não** rastreia e **não** transmite qualquer informação de identificação pessoal (como nome, e-mail, telefone, localização ou endereço IP).
* **Sem servidores intermediários:** A extensão opera localmente no navegador do usuário e não possui servidores próprios para captura ou telemetria.
* **Sem rastreadores ou analytics:** Não utilizamos Google Analytics, cookies de terceiros, pixels ou qualquer ferramenta de rastreamento.

---

## 2. Armazenamento Local de Dados (Local Storage)

Todos os dados e preferências da extensão são armazenados **exclusivamente de forma local** no navegador do usuário (`chrome.storage.local` e `chrome.storage.session`):

* **Configurações visuais:** Cores de texto, tamanhos de fonte, alinhamentos e preferências de tema (claro/escuro).
* **Módulo Bíblia:** Última versão e livro/capítulo selecionados, histórico recente de passagens consultadas e versões bíblicas em formato JSON armazenadas localmente para leitura offline.
* **Módulo Mídia:** Nomes e referências das mídias locais (imagens e vídeos) carregadas durante a sessão de uso, preservadas apenas se o usuário optar por memorizar a galeria.
* **Módulo Cronômetro/Time:** Textos livres, tempos definidos para contagem regressiva e configurações de alerta.

Esses dados pertencem ao usuário e podem ser limpos a qualquer momento através das opções do navegador ou pelo botão "Limpar Dados" dentro da extensão.

---

## 3. Justificativa das Permissões Solicitadas

A extensão solicita apenas as permissões estritamente necessárias para suas funcionalidades essenciais na Chrome Web Store:

| Permissão | Finalidade / Justificativa |
| :--- | :--- |
| `storage` e `unlimitedStorage` | Salvar localmente as preferências de tema, configurações de projeção e textos da Bíblia para acesso offline. |
| `tabs` e `activeTab` | Identificar a aba onde o telão do projetor foi aberto para enviar comandos de controle (como avançar vídeos na playlist ou trocar slides). |
| `scripting` | Permitir a comunicação e a injeção do script de controle e limpeza de interface na aba do player do YouTube. |
| `system.display` | Identificar monitores físicos conectados (resolução e coordenadas) para posicionar a janela do projetor automaticamente na segunda tela ou projetor. |

---

## 4. Comunicação de Rede e Acessos Externos

A extensão realiza requisições de rede exclusivamente para as seguintes finalidades públicas solicitadas pelo usuário:

* **YouTube (`youtube.com` e `youtube-nocookie.com`):** Para reprodução de vídeos e hinos inseridos pelo operador na playlist.
* **Repositório de Versões Bíblicas (`raw.githubusercontent.com`):** Para permitir o download pontual de textos bíblicos em formato aberto (.json) quando o usuário solicita uma nova tradução.
* **APIs Públicas de Texto (`bolls.life` / `cdn.jsdelivr.net`):** Fontes públicas auxiliares para consulta e carregamento de textos e recursos estáticos abertos.

Nenhum dado do usuário ou do computador é transmitido nessas consultas.

---

## 5. Alterações nesta Política

Caso haja alterações em funcionalidades que afetem a privacidade ou permissões em futuras versões, esta política será prontamente atualizada neste repositório.

---

## 6. Contato e Código-Fonte

O Projetor Igreja é um projeto de código aberto e transparente.
* **Repositório oficial no GitHub:** [https://github.com/marllonferreira/projetor_igreja](https://github.com/marllonferreira/projetor_igreja)
* **Desenvolvedor:** Marllon Ferreira
