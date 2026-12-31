local _, ns = ...
ns.onLogin = {}

local texts = {
    ptBR = {
        locked = "travado", unlocked = "destravado",
        tip = "Travado pelo BagLocker (Alt+clique destrava)",
        junk = "Vender lixo (itens travados ficam)",
        welcome = "Bem-vindo ao BagLocker!\n\n1. Abra a mochila.\n2. Alt+clique esquerdo em um item para travar.\n3. Itens com cadeado não são vendidos no comerciante.\n\nAlt+clique de novo para destravar.",
        settings = "Configurações", ok = "Entendido",
        language = "Idioma", help = "Ver explicação",
        mini = "Clique: configurações\nArraste: mover",
        nodelete = "Item travado: destrave antes de jogar fora.",
    },
    enUS = {
        locked = "locked", unlocked = "unlocked",
        tip = "Locked by BagLocker (Alt+click to unlock)",
        junk = "Sell junk (keeps locked items)",
        welcome = "Welcome to BagLocker!\n\n1. Open your bags.\n2. Alt+left-click an item to lock it.\n3. Items with a padlock are not sold to vendors.\n\nAlt+click again to unlock.",
        settings = "Settings", ok = "Got it",
        language = "Language", help = "Show tutorial",
        mini = "Click: settings\nDrag: move",
        nodelete = "Locked item: unlock it before destroying.",
    },
}

function ns.T(key)
    local lang = BagLockerDB and BagLockerDB.lang
        or (GetLocale() == "ptBR" and "ptBR" or "enUS")
    return texts[lang][key]
end
