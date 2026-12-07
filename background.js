// ============================================================
// Projetor Igreja - Background Service Worker
// ============================================================

let projetorTabId = null;

// Permite que content scripts acessem chrome.storage.session
if (chrome.storage && chrome.storage.session && chrome.storage.session.setAccessLevel) {
    chrome.storage.session.setAccessLevel({ accessLevel: 'TRUSTED_AND_UNTRUSTED_CONTEXTS' });
}

// Recupera o ID salvo ao iniciar (se existir)
chrome.storage.local.get(["projetorTabId"], (result) => {
    if (result.projetorTabId) {
        projetorTabId = result.projetorTabId;
        console.log("Background: ID do projetor recuperado:", projetorTabId);
    }
});

// ── Ouve mensagens de outros scripts ──────────────────────────────────────────
chrome.runtime.onMessage.addListener((request, sender, sendResponse) => {
    if (request.action === "setProjectorTabId") {
        projetorTabId = request.tabId;
        chrome.storage.local.set({ "projetorTabId": projetorTabId });
        console.log("Background: Novo ID do projetor definido:", projetorTabId);
        sendResponse({ status: "success" });
    }

    if (request.action === "isProjector") {
        chrome.storage.local.get(['projetorSettings', 'projetorTabId'], (result) => {
            const currentTabId = result.projetorTabId || null;
            if (currentTabId) projetorTabId = currentTabId; // atualiza a RAM
            
            const isProjector = (sender.tab && sender.tab.id === currentTabId);
            const settings = result.projetorSettings || {};
            
            const resposta = { 
                isProjector: isProjector,
                projectorIsOpen: (currentTabId !== null),
                ytMudoAutoMain: (settings.ytMudoAutoMain === true),
                ytAutoplayBlockMain: (settings.ytAutoplayBlockMain === true),
                prefDimmingAds: (settings.prefDimmingAds !== false)
            };
            // console.log("Background [DEBUG]: Enviando resposta para aba:", sender.tab?.id, resposta);
            sendResponse(resposta);
        });
        return true; // async
    }

    // Fim de vídeo: avança a playlist diretamente no background (funciona mesmo com popup fechado)
    if (request.action === "videoEnded") {
        chrome.storage.session.get(['ytPlaylist', 'ytPlaylistIndex'], (data) => {
            const playlist = data.ytPlaylist || [];
            const currentIdx = (data.ytPlaylistIndex !== undefined) ? data.ytPlaylistIndex : -1;

            if (playlist.length === 0 || currentIdx < 0) {
                // Sem playlist ativa — só repassa para o popup atualizar a UI se estiver aberto
                chrome.runtime.sendMessage({ action: "videoEnded" }, () => { void chrome.runtime.lastError; });
                sendResponse({ ok: true });
                return;
            }

            const nextIdx = currentIdx + 1;
            if (nextIdx >= playlist.length) {
                // Era o último item — não faz nada
                sendResponse({ ok: true });
                return;
            }

            const nextItem = playlist[nextIdx];
            const watchUrl = `https://www.youtube.com/watch?v=${nextItem.id}`;

            // Atualiza o índice na sessão ANTES de navegar
            chrome.storage.session.set({ ytPlaylistIndex: nextIdx }, () => {
                // Navega a aba do projetor para o próximo vídeo
                chrome.storage.local.get(['projetorTabId'], (result) => {
                    const tabId = result.projetorTabId;
                    if (tabId) {
                        chrome.tabs.update(tabId, { url: watchUrl }, () => {
                            if (chrome.runtime.lastError) {
                                console.log("Background: Erro ao navegar para o próximo item:", chrome.runtime.lastError.message);
                            }
                        });
                    }
                    // Notifica o popup para re-renderizar a lista (se estiver aberto)
                    chrome.runtime.sendMessage({ action: "playlistAdvanced", newIndex: nextIdx }, () => {
                        void chrome.runtime.lastError;
                    });
                });
            });
        });
        sendResponse({ ok: true });
        return true; // async
    }

    // Não retorna true globalmente para evitar o erro de canal fechado
});

// ── Limpa o ID e dados de sessão se a aba for fechada ─────────────────────────
chrome.tabs.onRemoved.addListener((tabId) => {
    if (tabId === projetorTabId) {
        projetorTabId = null;
        chrome.storage.local.remove(["projetorTabId", "adLogs"]);
        // Playlist preservada intencionalmente na sessão; apagada apenas ao fechar o navegador.
        chrome.storage.session.set({ ytPlaylistAtivo: false });
        console.log("Background: Aba do projetor fechada. ID e Logs de Anúncios removidos. Playlist preservada.");
    }
});

// ── Limpa estado da sessão ao reiniciar o navegador ────────────────────────
chrome.runtime.onStartup.addListener(() => {
    projetorTabId = null;
    chrome.storage.local.remove(["projetorTabId", "adLogs", "ytVolumeLevel"]);
    chrome.storage.session.clear();

    chrome.storage.local.get(["projetorSettings"], (result) => {
        const settings = result.projetorSettings || {};
        // Por padrão (false / undefined), limpa a galeria ao reiniciar o navegador
        if (!settings.prefMemorizarMidia) {
            chrome.storage.local.remove("midiaState");
            console.log("Background: Galeria de mídias limpa ao iniciar (prefMemorizarMidia desativado)");
        }
    });
});

// ── Limpa estado na primeira instalação / reinstalação ──────────────────────
chrome.runtime.onInstalled.addListener(() => {
    projetorTabId = null;
    chrome.storage.local.remove(["projetorTabId", "adLogs", "ytVolumeLevel"]);
    chrome.storage.session.clear();
});

