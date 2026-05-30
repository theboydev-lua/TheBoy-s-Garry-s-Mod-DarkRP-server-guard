TBSG = TBSG or {}
TBSG.Menu = TBSG.Menu or {}
TBSG.Menu.ScreenGrabPreviewChunks = TBSG.Menu.ScreenGrabPreviewChunks or {}

local colors = {
    bg = Color(16, 16, 16),
    shell = Color(20, 20, 20),
    header = Color(28, 28, 28),
    panel = Color(26, 26, 26),
    panel2 = Color(34, 34, 34),
    panel3 = Color(40, 40, 40),
    accent = Color(47, 128, 200),
    accent2 = Color(66, 134, 50),
    text = Color(235, 240, 245),
    muted = Color(185, 190, 198),
    dim = Color(118, 124, 132),
    line = Color(58, 58, 58),
    bad = Color(164, 50, 50),
    warn = Color(214, 174, 34)
}

local currentLanguage = "english"
local translations = {
    turkish = {
        ["Dashboard"] = "Panel",
        ["General"] = "Genel",
        ["Net Guard"] = "Net Koruması",
        ["Movement"] = "Hareket",
        ["DarkRP"] = "DarkRP",
        ["Entity"] = "Varlık",
        ["Client Probe"] = "Client Kontrolü",
        ["Screen Grab"] = "Ekran Görüntüsü",
        ["Lists"] = "Listeler",
        ["Security"] = "Güvenlik",
        ["SERVER-SIDE"] = "SERVER TARAFI",
        ["FALLBACK UI"] = "YEDEK UI",
        ["Save"] = "Kaydet",
        ["Language"] = "Dil",
        ["english"] = "İngilizce",
        ["turkish"] = "Türkçe",
        ["french"] = "Fransızca",
        ["russian"] = "Rusça",
        ["spanish"] = "İspanyolca",
        ["Control Overview"] = "Kontrol Özeti",
        ["Protection Modules"] = "Koruma Modülleri",
        ["Evidence Threshold"] = "Kanıt Eşiği",
        ["Active Punishment"] = "Aktif Ceza",
        ["Quick Profiles"] = "Hızlı Profiller",
        ["Balanced DarkRP"] = "Dengeli DarkRP",
        ["Recommended default for live DarkRP servers."] = "Canlı DarkRP sunucuları için önerilen varsayılan.",
        ["Strict Lockdown"] = "Sıkı Kilit",
        ["Lower thresholds and faster reaction for attack waves."] = "Saldırı dalgaları için düşük eşikler ve hızlı tepki.",
        ["Performance Mode"] = "Performans Modu",
        ["Lighter intervals for high-pop servers."] = "Kalabalık sunucular için daha hafif aralıklar.",
        ["Monitor Only"] = "Sadece İzle",
        ["Collect evidence without automatic punishments."] = "Otomatik ceza olmadan kanıt toplar.",
        ["General Settings"] = "Genel Ayarlar",
        ["Console prefix"] = "Konsol öneki",
        ["Write logs to file"] = "Logları dosyaya yaz",
        ["Log file"] = "Log dosyası",
        ["Ban duration in minutes (0 = permanent)"] = "Ban süresi dakika (0 = kalıcı)",
        ["Enable staff bypass"] = "Yetkili bypass aç",
        ["Staff bypass groups"] = "Yetkili bypass grupları",
        ["User group permissions"] = "Kullanıcı grubu izinleri",
        ["Enforce sv_allowcslua / sv_cheats"] = "sv_allowcslua / sv_cheats zorla",
        ["Block suspicious player names"] = "Şüpheli oyuncu isimlerini engelle",
        ["Block forbidden chat messages"] = "Yasaklı chat mesajlarını engelle",
        ["Forbidden chat message tokens"] = "Yasaklı chat mesaj tokenları",
        ["Forbidden player name tokens"] = "Yasaklı oyuncu isim tokenları",
        ["Add to TheBoy's Server Guard prop blacklist"] = "TheBoy's Server Guard prop kara listesine ekle",
        ["Remove from TheBoy's Server Guard prop blacklist"] = "TheBoy's Server Guard prop kara listesinden çıkar",
        ["Add %d models to TheBoy's Server Guard blacklist"] = "%d modeli TheBoy's Server Guard kara listesine ekle",
        ["Remove %d models from TheBoy's Server Guard blacklist"] = "%d modeli TheBoy's Server Guard kara listesinden çıkar",
        ["Punishments"] = "Cezalar",
        ["Cheat detected"] = "Hile tespit edildi",
        ["Net exploit"] = "Net exploit",
        ["Speed hack"] = "Speed hack",
        ["Bad console command"] = "Kötü konsol komutu",
        ["DarkRP exploit"] = "DarkRP exploit",
        ["Enable net guard"] = "Net korumasını aç",
        ["Enable sandbox spawn guard"] = "Sandbox spawn korumasını aç",
        ["Enable button spam guard"] = "Tuş spam korumasını aç",
        ["Single message byte limit"] = "Tek mesaj byte limiti",
        ["Window duration in seconds"] = "Pencere süresi saniye",
        ["Messages per window"] = "Pencere başına mesaj",
        ["Bytes per window"] = "Pencere başına byte",
        ["Burst message limit"] = "Ani mesaj limiti",
        ["Movement Protection"] = "Hareket Koruması",
        ["Enable speed and movement limits"] = "Hız ve hareket limitlerini aç",
        ["Enable damage guard"] = "Hasar korumasını aç",
        ["Enable weapon pickup guard"] = "Silah alma korumasını aç",
        ["Check interval"] = "Kontrol aralığı",
        ["Max speed multiplier"] = "Maksimum hız çarpanı",
        ["Max vertical velocity"] = "Maksimum dikey hız",
        ["Violations before punishment"] = "Ceza öncesi ihlal sayısı",
        ["DarkRP Limits"] = "DarkRP Limitleri",
        ["Enable DarkRP checks"] = "DarkRP kontrollerini aç",
        ["Salary cooldown"] = "Maaş bekleme süresi",
        ["Max dropped money"] = "Maksimum yere atılan para",
        ["Max cheque amount"] = "Maksimum çek miktarı",
        ["Entity Guard"] = "Varlık Koruması",
        ["Enable entity guard"] = "Varlık korumasını aç",
        ["Block toolgun for non-staff"] = "Yetkisiz toolgun engelle",
        ["Block physgun for non-staff"] = "Yetkisiz physgun engelle",
        ["Block property menu for non-staff"] = "Yetkisiz property menüsünü engelle",
        ["Block explosive entities"] = "Patlayıcı varlıkları engelle",
        ["Enable prop protection"] = "Prop korumasını aç",
        ["Give physgun to all players"] = "Tüm oyunculara physgun ver",
        ["Block props placed inside players"] = "Oyuncu içine konan propları engelle",
        ["Ghost props while held"] = "Tutulan propları hayalet yap",
        ["Freeze props after physgun drop"] = "Physgun bırakınca propu dondur",
        ["Held prop transparency"] = "Tutulan prop şeffaflığı",
        ["Held prop color RGB"] = "Tutulan prop rengi RGB",
        ["Max props per minute"] = "Dakika başına max prop",
        ["Max entities per minute"] = "Dakika başına max varlık",
        ["Blocked prop models"] = "Engellenen prop modelleri",
        ["Explosive entity classes"] = "Patlayıcı varlık classları",
        ["Enable client probe"] = "Client kontrolünü aç",
        ["Probe interval"] = "Kontrol aralığı",
        ["Max missed probe replies"] = "Maksimum cevapsız kontrol",
        ["Known cheat global names"] = "Bilinen hile global isimleri",
        ["ConVar watch list"] = "ConVar izleme listesi",
        ["Screen Grab Settings"] = "Ekran Görüntüsü Ayarları",
        ["Enable screen grab"] = "Ekran görüntüsünü aç",
        ["Notify target player"] = "Hedef oyuncuya bildir",
        ["Save path"] = "Kayıt yolu",
        ["JPEG quality"] = "JPEG kalitesi",
        ["Request cooldown"] = "İstek bekleme süresi",
        ["Max upload bytes"] = "Maksimum upload byte",
        ["Chunk size"] = "Parça boyutu",
        ["Latest Capture"] = "Son Görüntü",
        ["No screen grab loaded yet."] = "Henüz ekran görüntüsü yüklenmedi.",
        ["Online Players"] = "Çevrimiçi Oyuncular",
        ["Refresh Player List"] = "Oyuncu Listesini Yenile",
        ["CAPTURE"] = "YAKALA",
        ["Blacklists"] = "Kara Listeler",
        ["Enable console command guard"] = "Konsol komut korumasını aç",
        ["Blocked net messages"] = "Engellenen net mesajları",
        ["Blocked console commands"] = "Engellenen konsol komutları",
        ["Command Rate Limit"] = "Komut Hız Limiti",
        ["Command window in seconds"] = "Komut penceresi saniye",
        ["Commands per window"] = "Pencere başına komut",
        ["Evidence Scoring"] = "Kanıt Skoru",
        ["Enable evidence logging"] = "Kanıt loglamayı aç",
        ["Evidence file"] = "Kanıt dosyası",
        ["Auto-punish score threshold"] = "Otomatik ceza skor eşiği",
        ["Score decay interval"] = "Skor düşme aralığı",
        ["Score decay amount"] = "Skor düşme miktarı",
        ["Rank Guard"] = "Rütbe Koruması",
        ["Block unauthorized protected rank changes"] = "Yetkisiz korunan rütbe değişimini engelle",
        ["Restore unauthorized protected ranks"] = "Yetkisiz korunan rütbeleri geri al",
        ["Protected user groups"] = "Korunan kullanıcı grupları",
        ["Allowed admin addon source tokens"] = "İzinli admin addon kaynakları",
        ["Integrity Scanner"] = "Bütünlük Tarayıcı",
        ["Enable integrity scanner"] = "Bütünlük tarayıcıyı aç",
        ["Scan on startup"] = "Başlangıçta tara",
        ["Max files per scan"] = "Tarama başına max dosya",
        ["Max bytes per file"] = "Dosya başına max byte",
        ["Ignored scanner paths"] = "Yok sayılan tarama yolları",
        ["Suspicious Lua tokens"] = "Şüpheli Lua tokenları",
        ["Preset applied. Review and press Save."] = "Profil uygulandı. Kontrol edip Kaydet'e basın."
    }
}

translations.french = setmetatable({
    ["Dashboard"] = "Tableau de bord",
    ["General"] = "Général",
    ["Movement"] = "Mouvement",
    ["Entity"] = "Entités",
    ["Client Probe"] = "Sonde client",
    ["Screen Grab"] = "Capture d'écran",
    ["Lists"] = "Listes",
    ["Security"] = "Sécurité",
    ["Save"] = "Enregistrer",
    ["Language"] = "Langue",
    ["english"] = "Anglais",
    ["turkish"] = "Turc",
    ["french"] = "Français",
    ["russian"] = "Russe",
    ["spanish"] = "Espagnol",
    ["General Settings"] = "Paramètres généraux",
    ["Console prefix"] = "Préfixe console",
    ["Write logs to file"] = "Écrire les logs dans un fichier",
    ["Punishments"] = "Sanctions",
    ["Entity Guard"] = "Protection des entités",
    ["Enable prop protection"] = "Activer la protection des props",
    ["Give physgun to all players"] = "Donner le physgun à tous les joueurs",
    ["Block props placed inside players"] = "Bloquer les props placés dans les joueurs",
    ["Screen Grab Settings"] = "Paramètres de capture",
    ["Online Players"] = "Joueurs en ligne",
    ["Refresh Player List"] = "Actualiser la liste",
    ["Blacklists"] = "Listes noires",
    ["Evidence Scoring"] = "Score de preuve",
    ["Rank Guard"] = "Protection des grades",
    ["Integrity Scanner"] = "Scanner d'intégrité",
    ["Preset applied. Review and press Save."] = "Profil appliqué. Vérifiez puis enregistrez."
}, { __index = translations.turkish })

translations.spanish = setmetatable({
    ["Dashboard"] = "Panel",
    ["General"] = "General",
    ["Movement"] = "Movimiento",
    ["Entity"] = "Entidad",
    ["Client Probe"] = "Prueba de cliente",
    ["Screen Grab"] = "Captura de pantalla",
    ["Lists"] = "Listas",
    ["Security"] = "Seguridad",
    ["Save"] = "Guardar",
    ["Language"] = "Idioma",
    ["english"] = "Inglés",
    ["turkish"] = "Turco",
    ["french"] = "Francés",
    ["russian"] = "Ruso",
    ["spanish"] = "Español",
    ["General Settings"] = "Ajustes generales",
    ["Console prefix"] = "Prefijo de consola",
    ["Write logs to file"] = "Escribir logs en archivo",
    ["Punishments"] = "Castigos",
    ["Entity Guard"] = "Protección de entidades",
    ["Enable prop protection"] = "Activar protección de props",
    ["Give physgun to all players"] = "Dar physgun a todos los jugadores",
    ["Block props placed inside players"] = "Bloquear props colocados dentro de jugadores",
    ["Screen Grab Settings"] = "Ajustes de captura",
    ["Online Players"] = "Jugadores en línea",
    ["Refresh Player List"] = "Actualizar lista",
    ["Blacklists"] = "Listas negras",
    ["Evidence Scoring"] = "Puntuación de evidencia",
    ["Rank Guard"] = "Protección de rangos",
    ["Integrity Scanner"] = "Escáner de integridad",
    ["Preset applied. Review and press Save."] = "Perfil aplicado. Revisa y pulsa Guardar."
}, { __index = translations.turkish })

translations.russian = setmetatable({
    ["Dashboard"] = "Панель",
    ["General"] = "Общие",
    ["Movement"] = "Движение",
    ["Entity"] = "Объекты",
    ["Client Probe"] = "Проверка клиента",
    ["Screen Grab"] = "Скриншот",
    ["Lists"] = "Списки",
    ["Security"] = "Безопасность",
    ["Save"] = "Сохранить",
    ["Language"] = "Язык",
    ["english"] = "Английский",
    ["turkish"] = "Турецкий",
    ["french"] = "Французский",
    ["russian"] = "Русский",
    ["spanish"] = "Испанский",
    ["General Settings"] = "Общие настройки",
    ["Console prefix"] = "Префикс консоли",
    ["Write logs to file"] = "Писать логи в файл",
    ["Punishments"] = "Наказания",
    ["Entity Guard"] = "Защита объектов",
    ["Enable prop protection"] = "Включить защиту props",
    ["Give physgun to all players"] = "Выдать physgun всем игрокам",
    ["Block props placed inside players"] = "Блокировать props внутри игроков",
    ["Screen Grab Settings"] = "Настройки скриншотов",
    ["Online Players"] = "Игроки онлайн",
    ["Refresh Player List"] = "Обновить список",
    ["Blacklists"] = "Черные списки",
    ["Evidence Scoring"] = "Очки доказательств",
    ["Rank Guard"] = "Защита рангов",
    ["Integrity Scanner"] = "Сканер целостности",
    ["Preset applied. Review and press Save."] = "Профиль применен. Проверьте и сохраните."
}, { __index = translations.turkish })

translations.english = {
    ["english"] = "English",
    ["turkish"] = "Turkish",
    ["french"] = "French",
    ["russian"] = "Russian",
    ["spanish"] = "Spanish"
}
setmetatable(translations.french, { __index = translations.english })
setmetatable(translations.spanish, { __index = translations.english })
setmetatable(translations.russian, { __index = translations.english })

local supplementalTranslations = {
    french = {
        ["Control Overview"] = "Vue d'ensemble",
        ["Protection Modules"] = "Modules de protection",
        ["Evidence Threshold"] = "Seuil de preuve",
        ["Active Punishment"] = "Sanction active",
        ["Quick Profiles"] = "Profils rapides",
        ["Balanced DarkRP"] = "DarkRP équilibré",
        ["Recommended default for live DarkRP servers."] = "Réglage recommandé pour les serveurs DarkRP actifs.",
        ["Strict Lockdown"] = "Verrouillage strict",
        ["Lower thresholds and faster reaction for attack waves."] = "Seuils plus bas et réaction rapide aux vagues d'attaque.",
        ["Performance Mode"] = "Mode performance",
        ["Lighter intervals for high-pop servers."] = "Intervalles plus légers pour les serveurs très peuplés.",
        ["Monitor Only"] = "Surveillance seule",
        ["Collect evidence without automatic punishments."] = "Collecte des preuves sans sanctions automatiques.",
        ["Log file"] = "Fichier de logs",
        ["Ban duration in minutes (0 = permanent)"] = "Durée du ban en minutes (0 = permanent)",
        ["Enable staff bypass"] = "Activer le bypass staff",
        ["Staff bypass groups"] = "Groupes bypass staff",
        ["User group permissions"] = "Permissions des groupes",
        ["Enforce sv_allowcslua / sv_cheats"] = "Forcer sv_allowcslua / sv_cheats",
        ["Block suspicious player names"] = "Bloquer les noms de joueurs suspects",
        ["Block forbidden chat messages"] = "Bloquer les messages de chat interdits",
        ["Forbidden chat message tokens"] = "Jetons de chat interdits",
        ["Forbidden player name tokens"] = "Jetons de noms de joueurs interdits",
        ["Add to TheBoy's Server Guard prop blacklist"] = "Ajouter a la liste noire de props TheBoy's Server Guard",
        ["Remove from TheBoy's Server Guard prop blacklist"] = "Retirer de la liste noire de props TheBoy's Server Guard",
        ["Add %d models to TheBoy's Server Guard blacklist"] = "Ajouter %d modeles a la liste noire TheBoy's Server Guard",
        ["Remove %d models from TheBoy's Server Guard blacklist"] = "Retirer %d modeles de la liste noire TheBoy's Server Guard",
        ["Cheat detected"] = "Triche détectée",
        ["Net exploit"] = "Exploit réseau",
        ["Speed hack"] = "Speed hack",
        ["Bad console command"] = "Commande console interdite",
        ["DarkRP exploit"] = "Exploit DarkRP",
        ["Enable net guard"] = "Activer la protection réseau",
        ["Enable sandbox spawn guard"] = "Activer la protection spawn sandbox",
        ["Enable button spam guard"] = "Activer la protection spam de touches",
        ["Single message byte limit"] = "Limite d'octets par message",
        ["Window duration in seconds"] = "Durée de fenêtre en secondes",
        ["Messages per window"] = "Messages par fenêtre",
        ["Bytes per window"] = "Octets par fenêtre",
        ["Burst message limit"] = "Limite de rafale",
        ["Movement Protection"] = "Protection du mouvement",
        ["Enable speed and movement limits"] = "Activer les limites de vitesse et mouvement",
        ["Enable damage guard"] = "Activer la protection des dégâts",
        ["Enable weapon pickup guard"] = "Activer la protection de ramassage d'armes",
        ["Check interval"] = "Intervalle de contrôle",
        ["Max speed multiplier"] = "Multiplicateur de vitesse max",
        ["Max vertical velocity"] = "Vitesse verticale max",
        ["Violations before punishment"] = "Infractions avant sanction",
        ["DarkRP Limits"] = "Limites DarkRP",
        ["Enable DarkRP checks"] = "Activer les contrôles DarkRP",
        ["Salary cooldown"] = "Cooldown du salaire",
        ["Max dropped money"] = "Argent jeté max",
        ["Max cheque amount"] = "Montant max du chèque",
        ["Enable entity guard"] = "Activer la protection des entités",
        ["Block toolgun for non-staff"] = "Bloquer le toolgun pour non-staff",
        ["Block physgun for non-staff"] = "Bloquer le physgun pour non-staff",
        ["Block property menu for non-staff"] = "Bloquer le menu propriétés pour non-staff",
        ["Block explosive entities"] = "Bloquer les entités explosives",
        ["Ghost props while held"] = "Rendre les props tenus fantômes",
        ["Freeze props after physgun drop"] = "Geler les props après lâcher physgun",
        ["Held prop transparency"] = "Transparence du prop tenu",
        ["Held prop color RGB"] = "Couleur RGB du prop tenu",
        ["Max props per minute"] = "Props max par minute",
        ["Max entities per minute"] = "Entités max par minute",
        ["Blocked prop models"] = "Modèles de props bloqués",
        ["Explosive entity classes"] = "Classes d'entités explosives",
        ["Enable client probe"] = "Activer la sonde client",
        ["Probe interval"] = "Intervalle de sonde",
        ["Max missed probe replies"] = "Réponses manquées max",
        ["Known cheat global names"] = "Noms globaux de cheats connus",
        ["ConVar watch list"] = "Liste de surveillance ConVar",
        ["Enable screen grab"] = "Activer la capture d'écran",
        ["Notify target player"] = "Notifier le joueur ciblé",
        ["Save path"] = "Chemin de sauvegarde",
        ["JPEG quality"] = "Qualité JPEG",
        ["Request cooldown"] = "Cooldown des requêtes",
        ["Max upload bytes"] = "Octets upload max",
        ["Chunk size"] = "Taille des paquets",
        ["Latest Capture"] = "Dernière capture",
        ["No screen grab loaded yet."] = "Aucune capture chargée.",
        ["CAPTURE"] = "CAPTURER",
        ["Enable console command guard"] = "Activer la protection des commandes console",
        ["Blocked net messages"] = "Messages net bloqués",
        ["Blocked console commands"] = "Commandes console bloquées",
        ["Command Rate Limit"] = "Limite de fréquence des commandes",
        ["Command window in seconds"] = "Fenêtre des commandes en secondes",
        ["Commands per window"] = "Commandes par fenêtre",
        ["Enable evidence logging"] = "Activer les logs de preuve",
        ["Evidence file"] = "Fichier de preuve",
        ["Auto-punish score threshold"] = "Seuil de score pour sanction automatique",
        ["Score decay interval"] = "Intervalle de réduction du score",
        ["Score decay amount"] = "Montant de réduction du score",
        ["Block unauthorized protected rank changes"] = "Bloquer les changements de rang protégés non autorisés",
        ["Restore unauthorized protected ranks"] = "Restaurer les rangs protégés non autorisés",
        ["Protected user groups"] = "Groupes protégés",
        ["Allowed admin addon source tokens"] = "Sources d'addons admin autorisées",
        ["Enable integrity scanner"] = "Activer le scanner d'intégrité",
        ["Scan on startup"] = "Scanner au démarrage",
        ["Max files per scan"] = "Fichiers max par scan",
        ["Max bytes per file"] = "Octets max par fichier",
        ["Ignored scanner paths"] = "Chemins ignorés par le scanner",
        ["Suspicious Lua tokens"] = "Tokens Lua suspects"
    },
    spanish = {
        ["Control Overview"] = "Resumen de control",
        ["Protection Modules"] = "Módulos de protección",
        ["Evidence Threshold"] = "Umbral de evidencia",
        ["Active Punishment"] = "Castigo activo",
        ["Quick Profiles"] = "Perfiles rápidos",
        ["Balanced DarkRP"] = "DarkRP equilibrado",
        ["Recommended default for live DarkRP servers."] = "Valor recomendado para servidores DarkRP activos.",
        ["Strict Lockdown"] = "Bloqueo estricto",
        ["Lower thresholds and faster reaction for attack waves."] = "Umbrales bajos y respuesta rápida ante ataques.",
        ["Performance Mode"] = "Modo rendimiento",
        ["Lighter intervals for high-pop servers."] = "Intervalos más ligeros para servidores con muchos jugadores.",
        ["Monitor Only"] = "Solo monitoreo",
        ["Collect evidence without automatic punishments."] = "Recolecta evidencia sin castigos automáticos.",
        ["Log file"] = "Archivo de logs",
        ["Ban duration in minutes (0 = permanent)"] = "Duración del ban en minutos (0 = permanente)",
        ["Enable staff bypass"] = "Activar bypass de staff",
        ["Staff bypass groups"] = "Grupos con bypass",
        ["User group permissions"] = "Permisos de grupos",
        ["Enforce sv_allowcslua / sv_cheats"] = "Forzar sv_allowcslua / sv_cheats",
        ["Block suspicious player names"] = "Bloquear nombres sospechosos",
        ["Block forbidden chat messages"] = "Bloquear mensajes de chat prohibidos",
        ["Forbidden chat message tokens"] = "Tokens de chat prohibidos",
        ["Forbidden player name tokens"] = "Tokens de nombres de jugador prohibidos",
        ["Add to TheBoy's Server Guard prop blacklist"] = "Agregar a la lista negra de props de TheBoy's Server Guard",
        ["Remove from TheBoy's Server Guard prop blacklist"] = "Quitar de la lista negra de props de TheBoy's Server Guard",
        ["Add %d models to TheBoy's Server Guard blacklist"] = "Agregar %d modelos a la lista negra de TheBoy's Server Guard",
        ["Remove %d models from TheBoy's Server Guard blacklist"] = "Quitar %d modelos de la lista negra de TheBoy's Server Guard",
        ["Cheat detected"] = "Trampa detectada",
        ["Net exploit"] = "Exploit de red",
        ["Speed hack"] = "Speed hack",
        ["Bad console command"] = "Comando de consola prohibido",
        ["DarkRP exploit"] = "Exploit DarkRP",
        ["Enable net guard"] = "Activar protección de red",
        ["Enable sandbox spawn guard"] = "Activar protección de spawn sandbox",
        ["Enable button spam guard"] = "Activar protección contra spam de botones",
        ["Single message byte limit"] = "Límite de bytes por mensaje",
        ["Window duration in seconds"] = "Duración de ventana en segundos",
        ["Messages per window"] = "Mensajes por ventana",
        ["Bytes per window"] = "Bytes por ventana",
        ["Burst message limit"] = "Límite de ráfaga",
        ["Movement Protection"] = "Protección de movimiento",
        ["Enable speed and movement limits"] = "Activar límites de velocidad y movimiento",
        ["Enable damage guard"] = "Activar protección de daño",
        ["Enable weapon pickup guard"] = "Activar protección de recogida de armas",
        ["Check interval"] = "Intervalo de control",
        ["Max speed multiplier"] = "Multiplicador de velocidad máxima",
        ["Max vertical velocity"] = "Velocidad vertical máxima",
        ["Violations before punishment"] = "Violaciones antes del castigo",
        ["DarkRP Limits"] = "Límites DarkRP",
        ["Enable DarkRP checks"] = "Activar controles DarkRP",
        ["Salary cooldown"] = "Cooldown de salario",
        ["Max dropped money"] = "Dinero soltado máximo",
        ["Max cheque amount"] = "Cantidad máxima de cheque",
        ["Enable entity guard"] = "Activar protección de entidades",
        ["Block toolgun for non-staff"] = "Bloquear toolgun para no staff",
        ["Block physgun for non-staff"] = "Bloquear physgun para no staff",
        ["Block property menu for non-staff"] = "Bloquear menú de propiedades para no staff",
        ["Block explosive entities"] = "Bloquear entidades explosivas",
        ["Ghost props while held"] = "Hacer fantasma los props al sostenerlos",
        ["Freeze props after physgun drop"] = "Congelar props al soltar con physgun",
        ["Held prop transparency"] = "Transparencia del prop sostenido",
        ["Held prop color RGB"] = "Color RGB del prop sostenido",
        ["Max props per minute"] = "Props máximos por minuto",
        ["Max entities per minute"] = "Entidades máximas por minuto",
        ["Blocked prop models"] = "Modelos de props bloqueados",
        ["Explosive entity classes"] = "Clases de entidades explosivas",
        ["Enable client probe"] = "Activar prueba de cliente",
        ["Probe interval"] = "Intervalo de prueba",
        ["Max missed probe replies"] = "Respuestas perdidas máximas",
        ["Known cheat global names"] = "Nombres globales de cheats conocidos",
        ["ConVar watch list"] = "Lista de ConVars vigiladas",
        ["Enable screen grab"] = "Activar captura de pantalla",
        ["Notify target player"] = "Notificar al jugador objetivo",
        ["Save path"] = "Ruta de guardado",
        ["JPEG quality"] = "Calidad JPEG",
        ["Request cooldown"] = "Cooldown de solicitud",
        ["Max upload bytes"] = "Bytes máximos de subida",
        ["Chunk size"] = "Tamaño de fragmento",
        ["Latest Capture"] = "Última captura",
        ["No screen grab loaded yet."] = "Aún no hay captura cargada.",
        ["CAPTURE"] = "CAPTURAR",
        ["Enable console command guard"] = "Activar protección de comandos de consola",
        ["Blocked net messages"] = "Mensajes net bloqueados",
        ["Blocked console commands"] = "Comandos de consola bloqueados",
        ["Command Rate Limit"] = "Límite de comandos",
        ["Command window in seconds"] = "Ventana de comandos en segundos",
        ["Commands per window"] = "Comandos por ventana",
        ["Enable evidence logging"] = "Activar logs de evidencia",
        ["Evidence file"] = "Archivo de evidencia",
        ["Auto-punish score threshold"] = "Umbral de castigo automático",
        ["Score decay interval"] = "Intervalo de reducción de score",
        ["Score decay amount"] = "Cantidad de reducción de score",
        ["Block unauthorized protected rank changes"] = "Bloquear cambios de rango protegido no autorizados",
        ["Restore unauthorized protected ranks"] = "Restaurar rangos protegidos no autorizados",
        ["Protected user groups"] = "Grupos protegidos",
        ["Allowed admin addon source tokens"] = "Fuentes de addons admin permitidas",
        ["Enable integrity scanner"] = "Activar escáner de integridad",
        ["Scan on startup"] = "Escanear al iniciar",
        ["Max files per scan"] = "Archivos máximos por escaneo",
        ["Max bytes per file"] = "Bytes máximos por archivo",
        ["Ignored scanner paths"] = "Rutas ignoradas",
        ["Suspicious Lua tokens"] = "Tokens Lua sospechosos"
    },
    russian = {
        ["Control Overview"] = "Обзор контроля",
        ["Protection Modules"] = "Модули защиты",
        ["Evidence Threshold"] = "Порог доказательств",
        ["Active Punishment"] = "Активное наказание",
        ["Quick Profiles"] = "Быстрые профили",
        ["Balanced DarkRP"] = "Сбалансированный DarkRP",
        ["Recommended default for live DarkRP servers."] = "Рекомендуемый режим для live DarkRP серверов.",
        ["Strict Lockdown"] = "Строгая блокировка",
        ["Lower thresholds and faster reaction for attack waves."] = "Низкие пороги и быстрая реакция на атаки.",
        ["Performance Mode"] = "Режим производительности",
        ["Lighter intervals for high-pop servers."] = "Более легкие интервалы для крупных серверов.",
        ["Monitor Only"] = "Только мониторинг",
        ["Collect evidence without automatic punishments."] = "Сбор доказательств без автоматических наказаний.",
        ["Log file"] = "Файл логов",
        ["Ban duration in minutes (0 = permanent)"] = "Длительность бана в минутах (0 = навсегда)",
        ["Enable staff bypass"] = "Включить bypass staff",
        ["Staff bypass groups"] = "Группы bypass staff",
        ["User group permissions"] = "Права групп пользователей",
        ["Enforce sv_allowcslua / sv_cheats"] = "Принудительно sv_allowcslua / sv_cheats",
        ["Block suspicious player names"] = "Блокировать подозрительные имена игроков",
        ["Block forbidden chat messages"] = "Блокировать запрещенные сообщения чата",
        ["Forbidden chat message tokens"] = "Запрещенные токены чата",
        ["Forbidden player name tokens"] = "Запрещенные токены имен игроков",
        ["Add to TheBoy's Server Guard prop blacklist"] = "Добавить в черный список props TheBoy's Server Guard",
        ["Remove from TheBoy's Server Guard prop blacklist"] = "Удалить из черного списка props TheBoy's Server Guard",
        ["Add %d models to TheBoy's Server Guard blacklist"] = "Добавить %d моделей в черный список TheBoy's Server Guard",
        ["Remove %d models from TheBoy's Server Guard blacklist"] = "Удалить %d моделей из черного списка TheBoy's Server Guard",
        ["Cheat detected"] = "Чит обнаружен",
        ["Net exploit"] = "Сетевой exploit",
        ["Speed hack"] = "Speed hack",
        ["Bad console command"] = "Запрещенная консольная команда",
        ["DarkRP exploit"] = "DarkRP exploit",
        ["Enable net guard"] = "Включить сетевую защиту",
        ["Enable sandbox spawn guard"] = "Включить защиту sandbox spawn",
        ["Enable button spam guard"] = "Включить защиту от спама кнопок",
        ["Single message byte limit"] = "Лимит байт на сообщение",
        ["Window duration in seconds"] = "Длительность окна в секундах",
        ["Messages per window"] = "Сообщений за окно",
        ["Bytes per window"] = "Байт за окно",
        ["Burst message limit"] = "Лимит всплеска сообщений",
        ["Movement Protection"] = "Защита движения",
        ["Enable speed and movement limits"] = "Включить лимиты скорости и движения",
        ["Enable damage guard"] = "Включить защиту урона",
        ["Enable weapon pickup guard"] = "Включить защиту подбора оружия",
        ["Check interval"] = "Интервал проверки",
        ["Max speed multiplier"] = "Макс. множитель скорости",
        ["Max vertical velocity"] = "Макс. вертикальная скорость",
        ["Violations before punishment"] = "Нарушений до наказания",
        ["DarkRP Limits"] = "Лимиты DarkRP",
        ["Enable DarkRP checks"] = "Включить проверки DarkRP",
        ["Salary cooldown"] = "Кулдаун зарплаты",
        ["Max dropped money"] = "Макс. выброшенные деньги",
        ["Max cheque amount"] = "Макс. сумма чека",
        ["Enable entity guard"] = "Включить защиту объектов",
        ["Block toolgun for non-staff"] = "Блокировать toolgun для не-staff",
        ["Block physgun for non-staff"] = "Блокировать physgun для не-staff",
        ["Block property menu for non-staff"] = "Блокировать меню свойств для не-staff",
        ["Block explosive entities"] = "Блокировать взрывные объекты",
        ["Ghost props while held"] = "Делать props прозрачными при удержании",
        ["Freeze props after physgun drop"] = "Замораживать props после отпускания physgun",
        ["Held prop transparency"] = "Прозрачность удерживаемого prop",
        ["Held prop color RGB"] = "RGB цвет удерживаемого prop",
        ["Max props per minute"] = "Макс. props в минуту",
        ["Max entities per minute"] = "Макс. объектов в минуту",
        ["Blocked prop models"] = "Заблокированные модели props",
        ["Explosive entity classes"] = "Классы взрывных объектов",
        ["Enable client probe"] = "Включить проверку клиента",
        ["Probe interval"] = "Интервал проверки",
        ["Max missed probe replies"] = "Макс. пропущенных ответов",
        ["Known cheat global names"] = "Известные global имена читов",
        ["ConVar watch list"] = "Список ConVar для наблюдения",
        ["Enable screen grab"] = "Включить скриншоты",
        ["Notify target player"] = "Уведомлять целевого игрока",
        ["Save path"] = "Путь сохранения",
        ["JPEG quality"] = "Качество JPEG",
        ["Request cooldown"] = "Кулдаун запроса",
        ["Max upload bytes"] = "Макс. байт загрузки",
        ["Chunk size"] = "Размер части",
        ["Latest Capture"] = "Последний снимок",
        ["No screen grab loaded yet."] = "Снимок еще не загружен.",
        ["CAPTURE"] = "СНИМОК",
        ["Enable console command guard"] = "Включить защиту консольных команд",
        ["Blocked net messages"] = "Заблокированные net сообщения",
        ["Blocked console commands"] = "Заблокированные консольные команды",
        ["Command Rate Limit"] = "Лимит частоты команд",
        ["Command window in seconds"] = "Окно команд в секундах",
        ["Commands per window"] = "Команд за окно",
        ["Enable evidence logging"] = "Включить логирование доказательств",
        ["Evidence file"] = "Файл доказательств",
        ["Auto-punish score threshold"] = "Порог авто-наказания",
        ["Score decay interval"] = "Интервал снижения score",
        ["Score decay amount"] = "Величина снижения score",
        ["Block unauthorized protected rank changes"] = "Блокировать неавторизованные изменения защищенных рангов",
        ["Restore unauthorized protected ranks"] = "Восстанавливать неавторизованные защищенные ранги",
        ["Protected user groups"] = "Защищенные группы",
        ["Allowed admin addon source tokens"] = "Разрешенные источники admin addons",
        ["Enable integrity scanner"] = "Включить сканер целостности",
        ["Scan on startup"] = "Сканировать при запуске",
        ["Max files per scan"] = "Макс. файлов за скан",
        ["Max bytes per file"] = "Макс. байт на файл",
        ["Ignored scanner paths"] = "Игнорируемые пути",
        ["Suspicious Lua tokens"] = "Подозрительные Lua токены"
    }
}

for lang, dict in pairs(supplementalTranslations) do
    for key, value in pairs(dict) do
        translations[lang][key] = value
    end
end

local function L(text)
    text = tostring(text or "")
    local lang = string.lower(tostring(currentLanguage or "english"))
    local dict = translations[lang] or translations.english
    return dict[text] or text
end

TBSG.Language = currentLanguage
TBSG.Translate = L

local allTabs = {
    { id = "dashboard", title = "Dashboard" },
    { id = "general", title = "General" },
    { id = "net", title = "Net Guard" },
    { id = "movement", title = "Movement" },
    { id = "darkrp", title = "DarkRP" },
    { id = "entity", title = "Entity" },
    { id = "client", title = "Client Probe" },
    { id = "screengrab", title = "Screen Grab" },
    { id = "performance", title = "Performance" },
    { id = "lists", title = "Lists" },
    { id = "security", title = "Security" }
}

local function getVisibleTabs()
    local perms = TBSG.Menu.Permissions or {}
    if perms.config then return allTabs end

    local out = {}
    if perms.screengrab then
        out[#out + 1] = { id = "screengrab", title = "Screen Grab" }
    elseif perms.menu then
        out[#out + 1] = { id = "dashboard", title = "Dashboard" }
    end

    return #out > 0 and out or { { id = "dashboard", title = "Dashboard" } }
end

local sounds = {
    hover = "garrysmod/ui_hover.wav",
    click = "garrysmod/ui_click.wav",
    save = "buttons/button14.wav"
}

local function hasPixel()
    return PIXEL and PIXEL.Scale and PIXEL.DrawRoundedBox and PIXEL.DrawSimpleText
end

local function scale(value)
    if hasPixel() then return PIXEL.Scale(value) end
    return math.max(math.floor(value * math.Clamp(ScrH() / 900, 0.75, 1.15)), 1)
end

local fontsReady = false

local function registerFonts()
    if fontsReady then return end
    fontsReady = true

    surface.CreateFont("TBSG.Title", { font = "Open Sans Bold", size = scale(24), weight = 800, extended = true })
    surface.CreateFont("TBSG.Subtitle", { font = "Open Sans SemiBold", size = scale(15), weight = 600, extended = true })
    surface.CreateFont("TBSG.Section", { font = "Open Sans Bold", size = scale(19), weight = 800, extended = true })
    surface.CreateFont("TBSG.Label", { font = "Open Sans SemiBold", size = scale(16), weight = 600, extended = true })
    surface.CreateFont("TBSG.Button", { font = "Open Sans SemiBold", size = scale(16), weight = 700, extended = true })
    surface.CreateFont("TBSG.Small", { font = "Open Sans SemiBold", size = scale(13), weight = 600, extended = true })

    if PIXEL and PIXEL.RegisterFont then
        PIXEL.RegisterFont("TBSG.Title", "Open Sans Bold", 24)
        PIXEL.RegisterFont("TBSG.Subtitle", "Open Sans SemiBold", 15)
        PIXEL.RegisterFont("TBSG.Section", "Open Sans Bold", 19)
        PIXEL.RegisterFont("TBSG.Label", "Open Sans SemiBold", 16)
        PIXEL.RegisterFont("TBSG.Button", "Open Sans SemiBold", 16)
        PIXEL.RegisterFont("TBSG.Small", "Open Sans SemiBold", 13)
    end
end

hook.Add("OnScreenSizeChanged", "TBSG_MenuFontsRefresh", function()
    fontsReady = false
    registerFonts()
end)

local function drawBox(radius, x, y, w, h, color)
    if hasPixel() then
        PIXEL.DrawRoundedBox(scale(radius), x, y, w, h, color)
    else
        draw.RoundedBox(scale(radius), x, y, w, h, color)
    end
end

local function drawBoxEx(radius, x, y, w, h, color, tl, tr, bl, br)
    if PIXEL and PIXEL.DrawRoundedBoxEx then
        PIXEL.DrawRoundedBoxEx(scale(radius), x, y, w, h, color, tl, tr, bl, br)
    else
        draw.RoundedBoxEx(scale(radius), x, y, w, h, color, tl, tr, bl, br)
    end
end

local function drawOutline(radius, x, y, w, h, color, thickness)
    if PIXEL and PIXEL.DrawOutlinedRoundedBox then
        PIXEL.DrawOutlinedRoundedBox(scale(radius), x, y, w, h, color, thickness or 1)
    else
        surface.SetDrawColor(color)
        surface.DrawOutlinedRect(x, y, w, h, thickness or 1)
    end
end

local function drawText(text, font, x, y, color, alignX, alignY)
    text = L(text)
    if hasPixel() then
        PIXEL.DrawSimpleText(text, font, x, y, color, alignX, alignY)
    else
        draw.SimpleText(text, font, x, y, color, alignX, alignY)
    end
end

local function getPath(tbl, path)
    local current = tbl
    for part in string.gmatch(path, "[^%.]+") do
        if type(current) ~= "table" then return nil end
        current = current[part]
    end

    return current
end

local function setPath(tbl, path, value)
    local current = tbl
    local parts = {}
    for part in string.gmatch(path, "[^%.]+") do
        parts[#parts + 1] = part
    end

    for i = 1, #parts - 1 do
        current[parts[i]] = current[parts[i]] or {}
        current = current[parts[i]]
    end

    current[parts[#parts]] = value
end

local function copyTable(value)
    if type(value) ~= "table" then return value end

    local out = {}
    for k, v in pairs(value) do
        out[k] = copyTable(v)
    end

    return out
end

local function tableToLines(value)
    if type(value) ~= "table" then return "" end

    local out = {}
    for key, item in pairs(value) do
        if isnumber(key) then
            out[#out + 1] = tostring(item)
        elseif item == true then
            out[#out + 1] = tostring(key)
        end
    end

    table.sort(out)
    return table.concat(out, "\n")
end

local function countEnabled(config)
    local paths = {
        "Net.Enabled",
        "Net.SandboxSpawnGuardEnabled",
        "Net.ButtonSpamGuardEnabled",
        "Movement.Enabled",
        "Movement.DamageGuardEnabled",
        "Movement.WeaponPickupGuardEnabled",
        "DarkRP.Enabled",
        "EntityGuard.Enabled",
        "ClientProbe.Enabled",
        "ConCommands.Enabled",
        "Hardening.EnforceServerConVars",
        "Hardening.BlockLuaUploadNames",
        "Hardening.BlockForbiddenChatMessages",
        "Integrity.Enabled",
        "Evidence.Enabled",
        "ScreenGrab.Enabled"
    }

    local enabled = 0
    for _, path in ipairs(paths) do
        if getPath(config, path) == true then enabled = enabled + 1 end
    end

    return enabled, #paths
end

local function applyPreset(config, name)
    if name == "strict" then
        setPath(config, "Punishments.NetExploit", "ban")
        setPath(config, "Punishments.BadConCommand", "ban")
        setPath(config, "Evidence.AutoPunishScore", 75)
        setPath(config, "Net.MaxMessagesPerWindow", 70)
        setPath(config, "Net.BurstMessages", 12)
        setPath(config, "Movement.MaxSpeedMultiplier", 1.85)
        setPath(config, "Movement.ViolationsBeforeAction", 5)
        setPath(config, "ClientProbe.Interval", 15)
        setPath(config, "EntityGuard.MaxPropsPerMinute", 12)
        setPath(config, "Net.SandboxSpawnGuardEnabled", false)
        setPath(config, "EntityGuard.BlockToolgunForNonStaff", false)
        setPath(config, "EntityGuard.BlockPhysgunForNonStaff", false)
        setPath(config, "EntityGuard.BlockPropertyMenuForNonStaff", false)
    elseif name == "balanced" then
        setPath(config, "Punishments.NetExploit", "ban")
        setPath(config, "Punishments.BadConCommand", "ban")
        setPath(config, "Evidence.AutoPunishScore", 100)
        setPath(config, "Net.MaxMessagesPerWindow", 90)
        setPath(config, "Net.BurstMessages", 16)
        setPath(config, "Movement.MaxSpeedMultiplier", 2.25)
        setPath(config, "Movement.ViolationsBeforeAction", 8)
        setPath(config, "ClientProbe.Interval", 20)
        setPath(config, "EntityGuard.MaxPropsPerMinute", 18)
        setPath(config, "Net.SandboxSpawnGuardEnabled", false)
        setPath(config, "EntityGuard.BlockToolgunForNonStaff", false)
        setPath(config, "EntityGuard.BlockPhysgunForNonStaff", false)
        setPath(config, "EntityGuard.BlockPropertyMenuForNonStaff", false)
    elseif name == "performance" then
        setPath(config, "Evidence.AutoPunishScore", 120)
        setPath(config, "Net.MaxMessagesPerWindow", 120)
        setPath(config, "Net.BurstMessages", 24)
        setPath(config, "Movement.CheckInterval", 0.5)
        setPath(config, "Movement.ViolationsBeforeAction", 10)
        setPath(config, "ClientProbe.Interval", 35)
        setPath(config, "Integrity.ScanOnStartup", false)
    elseif name == "monitor" then
        setPath(config, "Punishments.CheatDetected", "none")
        setPath(config, "Punishments.NetExploit", "none")
        setPath(config, "Punishments.SpeedHack", "none")
        setPath(config, "Punishments.BadConCommand", "none")
        setPath(config, "Punishments.DarkRPExploit", "none")
        setPath(config, "Evidence.Enabled", true)
    end
end

local function playSound(name)
    surface.PlaySound(sounds[name] or sounds.click)
end

local function paintButton(self, w, h)
    local active = self.Active == true
    local hovered = self:IsHovered()
    local bg = active and colors.accent or (hovered and colors.panel3 or colors.panel)
    local text = self.TBSGText or self:GetText()

    drawBox(4, 0, 0, w, h, bg)
    drawOutline(4, 0, 0, w, h, active and ColorAlpha(colors.accent, 120) or ColorAlpha(colors.line, hovered and 180 or 110), 1)

    if active then
        drawBox(2, 0, scale(7), scale(3), h - scale(14), color_white)
    end

    drawText(text, "TBSG.Button", w * 0.5, h * 0.5, active and color_white or colors.text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

local function setButtonText(button, text)
    button.TBSGText = L(text)
    button:SetText("")
end

local function wireButtonSound(button)
    button.OnCursorEntered = function()
        playSound("hover")
    end

    local oldClick = button.DoClick
    button.DoClick = function(self)
        playSound("click")
        if oldClick then oldClick(self) end
    end
end

local function label(parent, text)
    local lbl = parent:Add("DLabel")
    lbl:Dock(TOP)
    lbl:DockMargin(0, scale(8), 0, scale(4))
    lbl:SetTall(scale(20))
    lbl:SetText(L(text))
    lbl:SetTextColor(colors.text)
    lbl:SetFont("TBSG.Label")
    return lbl
end

local function makeRow(parent)
    local row = parent:Add("DPanel")
    row:Dock(TOP)
    row:DockMargin(0, 0, 0, scale(8))
    row:SetTall(scale(54))
    row.Paint = function(_, w, h)
        drawBox(4, 0, 0, w, h, colors.panel)
        drawOutline(4, 0, 0, w, h, ColorAlpha(colors.line, 90), 1)
    end
    return row
end

local addSection

local function addCard(parent, title, value, tone)
    local card = parent:Add("DPanel")
    card:Dock(TOP)
    card:DockMargin(0, 0, 0, scale(10))
    card:SetTall(scale(72))
    card.Paint = function(_, w, h)
        local col = tone == "good" and colors.accent2 or tone == "warn" and colors.warn or colors.accent
        drawBox(4, 0, 0, w, h, colors.panel)
        drawOutline(4, 0, 0, w, h, ColorAlpha(col, 150), 1)
        drawBox(2, 0, scale(10), scale(4), h - scale(20), col)
        drawText(title, "TBSG.Small", scale(16), scale(14), colors.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        drawText(value, "TBSG.Section", scale(16), scale(36), colors.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
end

local function addPreset(parent, title, subtitle, presetName, config, onApply)
    local btn = parent:Add("DButton")
    btn:Dock(TOP)
    btn:DockMargin(0, 0, 0, scale(8))
    btn:SetTall(scale(58))
    btn:SetText("")
    btn.Paint = function(self, w, h)
        local hovered = self:IsHovered()
        drawBox(4, 0, 0, w, h, hovered and colors.panel3 or colors.panel)
        drawOutline(4, 0, 0, w, h, ColorAlpha(hovered and colors.accent or colors.line, hovered and 190 or 100), 1)
        drawText(title, "TBSG.Label", scale(14), scale(10), colors.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        drawText(subtitle, "TBSG.Small", scale(14), scale(32), colors.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
    btn.DoClick = function()
        applyPreset(config, presetName)
        notification.AddLegacy(L("Preset applied. Review and press Save."), NOTIFY_GENERIC, 3)
        if onApply then onApply() end
    end
    wireButtonSound(btn)
end

local function addPlayerGrab(parent, row)
    local btn = parent:Add("DButton")
    btn:Dock(TOP)
    btn:DockMargin(0, 0, 0, scale(8))
    btn:SetTall(scale(58))
    btn:SetText("")
    btn.Paint = function(self, w, h)
        local hovered = self:IsHovered()
        drawBox(4, 0, 0, w, h, hovered and colors.panel3 or colors.panel)
        drawOutline(4, 0, 0, w, h, ColorAlpha(hovered and colors.accent or colors.line, hovered and 190 or 100), 1)
        drawText(row.nick or "unknown", "TBSG.Label", scale(14), scale(9), colors.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        drawText((row.steamid or "unknown") .. " / UserID " .. tostring(row.userid), "TBSG.Small", scale(14), scale(31), colors.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        drawText("CAPTURE", "TBSG.Small", w - scale(18), h * 0.5, colors.accent, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end
    btn.DoClick = function()
        net.Start("tbsg_screengrab_request")
            net.WriteUInt(tonumber(row.userid) or 0, 16)
        net.SendToServer()
    end
    wireButtonSound(btn)
end

local function addScreenGrabPreview(parent)
    addSection(parent, "Latest Capture")

    local preview = TBSG.Menu.ScreenGrabPreview
    local panel = parent:Add("DPanel")
    panel:Dock(TOP)
    panel:DockMargin(0, 0, 0, scale(10))
    panel:SetTall(scale(310))
    panel.Paint = function(_, w, h)
        drawBox(4, 0, 0, w, h, colors.panel)
        drawOutline(4, 0, 0, w, h, ColorAlpha(colors.line, 110), 1)

        if not preview or not preview.material then
            drawText("No screen grab loaded yet.", "TBSG.Label", w * 0.5, h * 0.5, colors.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            return
        end

        local top = scale(38)
        drawText(preview.target .. " / " .. preview.steamid, "TBSG.Label", scale(14), scale(10), colors.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        drawText(preview.file .. " / " .. preview.time, "TBSG.Small", w - scale(14), scale(13), colors.muted, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

        local imgW = w - scale(28)
        local imgH = h - top - scale(14)
        local ratio = preview.width / math.max(preview.height, 1)
        local boxRatio = imgW / math.max(imgH, 1)

        if ratio > boxRatio then
            imgH = imgW / ratio
        else
            imgW = imgH * ratio
        end

        local x = (w - imgW) * 0.5
        local y = top + ((h - top - scale(14)) - imgH) * 0.5

        surface.SetMaterial(preview.material)
        surface.SetDrawColor(color_white)
        surface.DrawTexturedRect(x, y, imgW, imgH)
    end
end

local function addToggle(parent, title, value, controls, path)
    local row = makeRow(parent)
    row:SetTall(scale(48))

    local text = row:Add("DLabel")
    text:Dock(LEFT)
    text:DockMargin(scale(12), 0, 0, 0)
    text:SetWide(scale(260))
    text:SetText(L(title))
    text:SetTextColor(colors.text)
    text:SetFont("TBSG.Label")

    local check = row:Add("DCheckBox")
    check:Dock(RIGHT)
    check:DockMargin(0, scale(12), scale(14), scale(12))
    check:SetWide(scale(42))
    check:SetValue(value and 1 or 0)
    check.OnChange = function()
        playSound("click")
    end
    check.Paint = function(self, w, h)
        local on = self:GetChecked()
        local bg = on and colors.accent2 or colors.panel3
        drawBox(h * 0.5 / scale(1), 0, 0, w, h, bg)
        drawOutline(h * 0.5 / scale(1), 0, 0, w, h, ColorAlpha(on and colors.accent2 or colors.line, 180), 1)

        local knobSize = h - scale(8)
        local knobX = on and (w - knobSize - scale(4)) or scale(4)
        drawBox(knobSize * 0.5 / scale(1), knobX, scale(4), knobSize, knobSize, color_white)
    end

    controls[path] = function()
        return check:GetChecked()
    end
end

local function addText(parent, title, value, controls, path)
    local row = makeRow(parent)
    row:SetTall(scale(54))

    local text = row:Add("DLabel")
    text:Dock(LEFT)
    text:DockMargin(scale(12), 0, scale(10), 0)
    text:SetWide(scale(230))
    text:SetText(L(title))
    text:SetTextColor(colors.text)
    text:SetFont("TBSG.Label")

    local entry = row:Add("DTextEntry")
    entry:Dock(FILL)
    entry:DockMargin(0, scale(10), scale(12), scale(10))
    entry:SetText(tostring(value or ""))
    entry:SetTextColor(colors.text)
    entry:SetCursorColor(colors.accent)
    entry:SetFont("TBSG.Label")
    entry:SetDrawBackground(false)
    entry.Paint = function(self, w, h)
        drawBox(3, 0, 0, w, h, colors.panel3)
        drawOutline(3, 0, 0, w, h, ColorAlpha(self:HasFocus() and colors.accent or colors.line, self:HasFocus() and 220 or 110), 1)
        self:DrawTextEntryText(colors.text, colors.accent, colors.text)
    end

    controls[path] = function()
        return entry:GetValue()
    end
end

local function addNumber(parent, title, value, min, max, controls, path)
    local row = makeRow(parent)
    row:SetTall(scale(62))

    local slider = row:Add("DNumSlider")
    slider:Dock(FILL)
    slider:DockMargin(scale(12), 0, scale(12), 0)
    slider:SetText(L(title))
    slider:SetMin(min or 0)
    slider:SetMax(max or 100)
    slider:SetDecimals(max and max <= 10 and 2 or 0)
    slider:SetValue(tonumber(value) or 0)
    slider.Label:SetTextColor(colors.text)
    slider.Label:SetFont("TBSG.Label")
    slider.TextArea:SetTextColor(colors.text)
    slider.TextArea:SetFont("TBSG.Small")
    slider.TextArea:SetDrawBackground(false)

    if slider.Slider then
        slider.Slider.Paint = function(_, w, h)
            drawBox(2, 0, h * 0.5 - scale(3), w, scale(6), colors.panel3)
            local fraction = math.Clamp((slider:GetValue() - slider:GetMin()) / math.max(slider:GetMax() - slider:GetMin(), 1), 0, 1)
            drawBox(2, 0, h * 0.5 - scale(3), w * fraction, scale(6), colors.accent)
        end

        if slider.Slider.Knob then
            slider.Slider.Knob.Paint = function(self, w, h)
                drawBox(4, 0, 0, w, h, self.Depressed and colors.accent2 or colors.accent)
                drawOutline(4, 0, 0, w, h, ColorAlpha(color_white, 80), 1)
            end
        end
    end

    controls[path] = function()
        return slider:GetValue()
    end
end

local function addChoice(parent, title, value, choices, controls, path)
    label(parent, title)

    local row = parent:Add("DPanel")
    row:Dock(TOP)
    row:DockMargin(0, 0, 0, scale(8))
    row:SetTall(scale(42))
    row.Paint = nil

    local buttons = {}
    local selected = tostring(value or "kick")

    for _, choice in ipairs(choices) do
        local btn = row:Add("DButton")
        btn:Dock(LEFT)
        btn:DockMargin(0, 0, scale(8), 0)
        btn:SetWide(scale(104))
        setButtonText(btn, choice)
        btn.Active = selected == choice
        btn.Paint = paintButton
        btn.DoClick = function()
            selected = choice
            if path == "Language" then
                currentLanguage = string.lower(tostring(choice or "english"))
                TBSG.Language = currentLanguage
            end
            for _, other in ipairs(buttons) do
                other.Active = other.Value == selected
            end
        end
        wireButtonSound(btn)
        btn.Value = choice
        buttons[#buttons + 1] = btn
    end

    controls[path] = function()
        return selected
    end
end

local function addList(parent, title, value, controls, path)
    label(parent, title)

    local entry = parent:Add("DTextEntry")
    entry:Dock(TOP)
    entry:DockMargin(0, 0, 0, scale(10))
    entry:SetTall(scale(130))
    entry:SetMultiline(true)
    entry:SetText(tableToLines(value))
    entry:SetTextColor(colors.text)
    entry:SetCursorColor(colors.accent)
    entry:SetFont("TBSG.Label")
    entry:SetDrawBackground(false)
    entry.Paint = function(self, w, h)
        drawBox(4, 0, 0, w, h, colors.panel)
        drawOutline(4, 0, 0, w, h, ColorAlpha(self:HasFocus() and colors.accent or colors.line, self:HasFocus() and 220 or 110), 1)
        self:DrawTextEntryText(colors.text, colors.accent, colors.text)
    end

    controls[path] = function()
        local out = {}
        for line in string.gmatch(entry:GetValue() or "", "[^\r\n]+") do
            line = string.Trim(line)
            if line ~= "" then out[#out + 1] = line end
        end
        return out
    end
end

addSection = function(parent, title)
    local lbl = parent:Add("DLabel")
    lbl:Dock(TOP)
    lbl:DockMargin(0, scale(14), 0, scale(8))
    lbl:SetTall(scale(24))
    lbl:SetText(L(title))
    lbl:SetTextColor(colors.accent)
    lbl:SetFont("TBSG.Section")
end

local function buildControls(parent, config, activeTab, controls)
    parent:Clear()

    if activeTab == "dashboard" then
        local rebuild = function()
            buildControls(parent, config, activeTab, controls)
        end
        local enabled, total = countEnabled(config)
        addSection(parent, "Control Overview")
        addCard(parent, "Protection Modules", enabled .. " / " .. total .. " enabled", enabled >= total - 2 and "good" or "warn")
        addCard(parent, "Evidence Threshold", tostring(getPath(config, "Evidence.AutoPunishScore") or 0) .. " score", "info")
        addCard(parent, "Active Punishment", "Net: " .. tostring(getPath(config, "Punishments.NetExploit")) .. " / Commands: " .. tostring(getPath(config, "Punishments.BadConCommand")), "good")

        addSection(parent, "Quick Profiles")
        addPreset(parent, "Balanced DarkRP", "Recommended default for live DarkRP servers.", "balanced", config, rebuild)
        addPreset(parent, "Strict Lockdown", "Lower thresholds and faster reaction for attack waves.", "strict", config, rebuild)
        addPreset(parent, "Performance Mode", "Lighter intervals for high-pop servers.", "performance", config, rebuild)
        addPreset(parent, "Monitor Only", "Collect evidence without automatic punishments.", "monitor", config, rebuild)
    elseif activeTab == "general" then
        addSection(parent, "General Settings")
        addChoice(parent, "Language", getPath(config, "Language") or "english", { "english", "turkish", "french", "russian", "spanish" }, controls, "Language")
        addText(parent, "Console prefix", getPath(config, "Prefix"), controls, "Prefix")
        addToggle(parent, "Write logs to file", getPath(config, "LogToFile"), controls, "LogToFile")
        addText(parent, "Log file", getPath(config, "LogFile"), controls, "LogFile")
        addNumber(parent, "Ban duration in minutes (0 = permanent)", getPath(config, "BanMinutes"), 0, 5256000, controls, "BanMinutes")
        addToggle(parent, "Enable staff bypass", getPath(config, "StaffBypass.enabled"), controls, "StaffBypass.enabled")
        addList(parent, "Staff bypass groups", getPath(config, "StaffBypass.groups"), controls, "StaffBypass.groups")
        addList(parent, "User group permissions", getPath(config, "Access.PermissionLines"), controls, "Access.PermissionLines")
        addToggle(parent, "Enforce sv_allowcslua / sv_cheats", getPath(config, "Hardening.EnforceServerConVars"), controls, "Hardening.EnforceServerConVars")
        addToggle(parent, "Block suspicious player names", getPath(config, "Hardening.BlockLuaUploadNames"), controls, "Hardening.BlockLuaUploadNames")
        addToggle(parent, "Block forbidden chat messages", getPath(config, "Hardening.BlockForbiddenChatMessages"), controls, "Hardening.BlockForbiddenChatMessages")
        addList(parent, "Forbidden chat message tokens", getPath(config, "Hardening.ForbiddenChatMessages"), controls, "Hardening.ForbiddenChatMessages")
        addList(parent, "Forbidden player name tokens", getPath(config, "Hardening.ForbiddenNameTokens"), controls, "Hardening.ForbiddenNameTokens")

        addSection(parent, "Punishments")
        addChoice(parent, "Cheat detected", getPath(config, "Punishments.CheatDetected"), { "kick", "ban", "none" }, controls, "Punishments.CheatDetected")
        addChoice(parent, "Net exploit", getPath(config, "Punishments.NetExploit"), { "ban", "kick", "none" }, controls, "Punishments.NetExploit")
        addChoice(parent, "Speed hack", getPath(config, "Punishments.SpeedHack"), { "kick", "ban", "none" }, controls, "Punishments.SpeedHack")
        addChoice(parent, "Bad console command", getPath(config, "Punishments.BadConCommand"), { "ban", "kick", "none" }, controls, "Punishments.BadConCommand")
        addChoice(parent, "DarkRP exploit", getPath(config, "Punishments.DarkRPExploit"), { "kick", "ban", "none" }, controls, "Punishments.DarkRPExploit")
    elseif activeTab == "net" then
        addSection(parent, "Net Guard")
        addToggle(parent, "Enable net guard", getPath(config, "Net.Enabled"), controls, "Net.Enabled")
        addToggle(parent, "Enable sandbox spawn guard", getPath(config, "Net.SandboxSpawnGuardEnabled"), controls, "Net.SandboxSpawnGuardEnabled")
        addToggle(parent, "Enable button spam guard", getPath(config, "Net.ButtonSpamGuardEnabled"), controls, "Net.ButtonSpamGuardEnabled")
        addNumber(parent, "Single message byte limit", getPath(config, "Net.MaxBytesPerMessage"), 512, 65535, controls, "Net.MaxBytesPerMessage")
        addNumber(parent, "Window duration in seconds", getPath(config, "Net.WindowSeconds"), 1, 10, controls, "Net.WindowSeconds")
        addNumber(parent, "Messages per window", getPath(config, "Net.MaxMessagesPerWindow"), 5, 500, controls, "Net.MaxMessagesPerWindow")
        addNumber(parent, "Bytes per window", getPath(config, "Net.MaxBytesPerWindow"), 2048, 500000, controls, "Net.MaxBytesPerWindow")
        addNumber(parent, "Burst message limit", getPath(config, "Net.BurstMessages"), 3, 80, controls, "Net.BurstMessages")
    elseif activeTab == "movement" then
        addSection(parent, "Movement Protection")
        addToggle(parent, "Enable speed and movement limits", getPath(config, "Movement.Enabled"), controls, "Movement.Enabled")
        addToggle(parent, "Enable damage guard", getPath(config, "Movement.DamageGuardEnabled"), controls, "Movement.DamageGuardEnabled")
        addToggle(parent, "Enable weapon pickup guard", getPath(config, "Movement.WeaponPickupGuardEnabled"), controls, "Movement.WeaponPickupGuardEnabled")
        addNumber(parent, "Check interval", getPath(config, "Movement.CheckInterval"), 0.1, 2, controls, "Movement.CheckInterval")
        addNumber(parent, "Max speed multiplier", getPath(config, "Movement.MaxSpeedMultiplier"), 1, 8, controls, "Movement.MaxSpeedMultiplier")
        addNumber(parent, "Max vertical velocity", getPath(config, "Movement.MaxVerticalVelocity"), 200, 5000, controls, "Movement.MaxVerticalVelocity")
        addNumber(parent, "Violations before punishment", getPath(config, "Movement.ViolationsBeforeAction"), 1, 50, controls, "Movement.ViolationsBeforeAction")
        addSection(parent, "Aim Guard")
        addToggle(parent, "Enable aim snap detection", getPath(config, "AimGuard.Enabled"), controls, "AimGuard.Enabled")
        addToggle(parent, "Require attack while snapping", getPath(config, "AimGuard.RequireAttack"), controls, "AimGuard.RequireAttack")
        addNumber(parent, "Snap angle threshold", getPath(config, "AimGuard.SnapAngle"), 8, 180, controls, "AimGuard.SnapAngle")
        addNumber(parent, "Snap time window", getPath(config, "AimGuard.SnapWindow"), 0.05, 1, controls, "AimGuard.SnapWindow")
        addNumber(parent, "Aim trace distance", getPath(config, "AimGuard.TraceDistance"), 1000, 50000, controls, "AimGuard.TraceDistance")
        addNumber(parent, "Aim snap evidence score", getPath(config, "AimGuard.Score"), 1, 200, controls, "AimGuard.Score")
    elseif activeTab == "darkrp" then
        addSection(parent, "DarkRP Limits")
        addToggle(parent, "Enable DarkRP checks", getPath(config, "DarkRP.Enabled"), controls, "DarkRP.Enabled")
        addNumber(parent, "Salary cooldown", getPath(config, "DarkRP.SalaryCooldown"), 5, 3600, controls, "DarkRP.SalaryCooldown")
        addNumber(parent, "Max dropped money", getPath(config, "DarkRP.MaxDropMoney"), 1, 100000000, controls, "DarkRP.MaxDropMoney")
        addNumber(parent, "Max cheque amount", getPath(config, "DarkRP.MaxCheque"), 1, 100000000, controls, "DarkRP.MaxCheque")
    elseif activeTab == "entity" then
        addSection(parent, "Entity Guard")
        addToggle(parent, "Enable entity guard", getPath(config, "EntityGuard.Enabled"), controls, "EntityGuard.Enabled")
        addToggle(parent, "Block toolgun for non-staff", getPath(config, "EntityGuard.BlockToolgunForNonStaff"), controls, "EntityGuard.BlockToolgunForNonStaff")
        addToggle(parent, "Block physgun for non-staff", getPath(config, "EntityGuard.BlockPhysgunForNonStaff"), controls, "EntityGuard.BlockPhysgunForNonStaff")
        addToggle(parent, "Block property menu for non-staff", getPath(config, "EntityGuard.BlockPropertyMenuForNonStaff"), controls, "EntityGuard.BlockPropertyMenuForNonStaff")
        addToggle(parent, "Block explosive entities", getPath(config, "EntityGuard.BlockExplosiveEntities"), controls, "EntityGuard.BlockExplosiveEntities")
        addToggle(parent, "Enable prop protection", getPath(config, "EntityGuard.PropProtectionEnabled"), controls, "EntityGuard.PropProtectionEnabled")
        addToggle(parent, "Give physgun to all players", getPath(config, "EntityGuard.GivePhysgunToPlayers"), controls, "EntityGuard.GivePhysgunToPlayers")
        addToggle(parent, "Block props placed inside players", getPath(config, "EntityGuard.BlockPropsInsidePlayers"), controls, "EntityGuard.BlockPropsInsidePlayers")
        addToggle(parent, "Ghost props while held", getPath(config, "EntityGuard.GhostHeldProps"), controls, "EntityGuard.GhostHeldProps")
        addToggle(parent, "Freeze props after physgun drop", getPath(config, "EntityGuard.FreezePhysgunDroppedProps"), controls, "EntityGuard.FreezePhysgunDroppedProps")
        addNumber(parent, "Held prop transparency", getPath(config, "EntityGuard.GhostHeldPropAlpha"), 20, 255, controls, "EntityGuard.GhostHeldPropAlpha")
        addText(parent, "Held prop color RGB", getPath(config, "EntityGuard.GhostHeldPropColor"), controls, "EntityGuard.GhostHeldPropColor")
        addNumber(parent, "Max props per minute", getPath(config, "EntityGuard.MaxPropsPerMinute"), 1, 300, controls, "EntityGuard.MaxPropsPerMinute")
        addNumber(parent, "Max entities per minute", getPath(config, "EntityGuard.MaxEntitiesPerMinute"), 1, 500, controls, "EntityGuard.MaxEntitiesPerMinute")
        addList(parent, "Blocked prop models", getPath(config, "EntityGuard.BlockedPropModels"), controls, "EntityGuard.BlockedPropModels")
        addList(parent, "Explosive entity classes", getPath(config, "EntityGuard.ExplosiveClasses"), controls, "EntityGuard.ExplosiveClasses")
    elseif activeTab == "client" then
        addSection(parent, "Client Probe")
        addToggle(parent, "Enable client probe", getPath(config, "ClientProbe.Enabled"), controls, "ClientProbe.Enabled")
        addNumber(parent, "Probe interval", getPath(config, "ClientProbe.Interval"), 5, 180, controls, "ClientProbe.Interval")
        addNumber(parent, "Max missed probe replies", getPath(config, "ClientProbe.MaxMissedReplies"), 1, 12, controls, "ClientProbe.MaxMissedReplies")
        addList(parent, "Known cheat global names", getPath(config, "ClientProbe.KnownGlobals"), controls, "ClientProbe.KnownGlobals")
        addList(parent, "ConVar watch list", getPath(config, "ClientProbe.BadConVars"), controls, "ClientProbe.BadConVars")
        addList(parent, "Suspicious hook name tokens", getPath(config, "ClientProbe.SuspiciousHookTokens"), controls, "ClientProbe.SuspiciousHookTokens")
        addList(parent, "Suspicious console command tokens", getPath(config, "ClientProbe.SuspiciousConCommands"), controls, "ClientProbe.SuspiciousConCommands")
    elseif activeTab == "screengrab" then
        addSection(parent, "Screen Grab Settings")
        addToggle(parent, "Enable screen grab", getPath(config, "ScreenGrab.Enabled"), controls, "ScreenGrab.Enabled")
        addToggle(parent, "Notify target player", getPath(config, "ScreenGrab.NotifyTarget"), controls, "ScreenGrab.NotifyTarget")
        addText(parent, "Save path", getPath(config, "ScreenGrab.SavePath"), controls, "ScreenGrab.SavePath")
        addNumber(parent, "JPEG quality", getPath(config, "ScreenGrab.Quality"), 35, 95, controls, "ScreenGrab.Quality")
        addNumber(parent, "Request cooldown", getPath(config, "ScreenGrab.Cooldown"), 5, 300, controls, "ScreenGrab.Cooldown")
        addNumber(parent, "Max upload bytes", getPath(config, "ScreenGrab.MaxBytes"), 100000, 3000000, controls, "ScreenGrab.MaxBytes")
        addNumber(parent, "Chunk size", getPath(config, "ScreenGrab.ChunkSize"), 8000, 60000, controls, "ScreenGrab.ChunkSize")
        addToggle(parent, "Detect black screen captures", getPath(config, "ScreenGrab.BlackScreenDetection"), controls, "ScreenGrab.BlackScreenDetection")
        addNumber(parent, "Black screen brightness threshold", getPath(config, "ScreenGrab.BlackScreenBrightness"), 0, 40, controls, "ScreenGrab.BlackScreenBrightness")
        addNumber(parent, "Black screen evidence score", getPath(config, "ScreenGrab.BlackScreenScore"), 1, 200, controls, "ScreenGrab.BlackScreenScore")

        addScreenGrabPreview(parent)

        addSection(parent, "Online Players")
        local refresh = parent:Add("DButton")
        refresh:Dock(TOP)
        refresh:DockMargin(0, 0, 0, scale(8))
        refresh:SetTall(scale(38))
        setButtonText(refresh, "Refresh Player List")
        refresh.Paint = paintButton
        refresh.DoClick = function()
            net.Start("tbsg_screengrab_request_players")
            net.SendToServer()
        end
        wireButtonSound(refresh)

        for _, row in ipairs(TBSG.Menu.ScreenGrabPlayers or {}) do
            addPlayerGrab(parent, row)
        end
    elseif activeTab == "performance" then
        addSection(parent, "Performance Optimizer")
        addToggle(parent, "Enable performance optimizer", getPath(config, "Performance.Enabled"), controls, "Performance.Enabled")

        addSection(parent, "Client FPS Boost")
        addToggle(parent, "Apply client FPS boost", getPath(config, "Performance.ClientFpsBoost"), controls, "Performance.ClientFpsBoost")
        addToggle(parent, "Aggressive client boost", getPath(config, "Performance.AggressiveClient"), controls, "Performance.AggressiveClient")
        addToggle(parent, "Clear client decals", getPath(config, "Performance.ClearClientDecals"), controls, "Performance.ClearClientDecals")
        addToggle(parent, "Disable client shadows", getPath(config, "Performance.DisableClientShadows"), controls, "Performance.DisableClientShadows")
        addToggle(parent, "Disable client gibs", getPath(config, "Performance.DisableClientGibs"), controls, "Performance.DisableClientGibs")
        addToggle(parent, "Disable client ragdolls", getPath(config, "Performance.DisableClientRagdolls"), controls, "Performance.DisableClientRagdolls")
        addNumber(parent, "Client boost apply interval", getPath(config, "Performance.ApplyInterval"), 15, 600, controls, "Performance.ApplyInterval")
        addNumber(parent, "Max client ragdolls", getPath(config, "Performance.MaxClientRagdolls"), 0, 64, controls, "Performance.MaxClientRagdolls")

        addSection(parent, "Server Cleanup")
        addToggle(parent, "Enable server cleanup", getPath(config, "Performance.ServerCleanup"), controls, "Performance.ServerCleanup")
        addNumber(parent, "Cleanup interval", getPath(config, "Performance.CleanupInterval"), 10, 600, controls, "Performance.CleanupInterval")
        addNumber(parent, "Remove ragdolls after seconds", getPath(config, "Performance.RemoveRagdollsAfter"), 5, 600, controls, "Performance.RemoveRagdollsAfter")
        addNumber(parent, "Remove dropped weapons after seconds", getPath(config, "Performance.RemoveDroppedWeaponsAfter"), 10, 1800, controls, "Performance.RemoveDroppedWeaponsAfter")
        addNumber(parent, "Max server ragdolls", getPath(config, "Performance.MaxServerRagdolls"), 0, 256, controls, "Performance.MaxServerRagdolls")
        addNumber(parent, "Max dropped weapons", getPath(config, "Performance.MaxDroppedWeapons"), 0, 512, controls, "Performance.MaxDroppedWeapons")
    elseif activeTab == "lists" then
        addSection(parent, "Blacklists")
        addToggle(parent, "Enable console command guard", getPath(config, "ConCommands.Enabled"), controls, "ConCommands.Enabled")
        addList(parent, "Blocked net messages", getPath(config, "Net.BlacklistedNames"), controls, "Net.BlacklistedNames")
        addList(parent, "Blocked console commands", getPath(config, "ConCommands.Blacklist"), controls, "ConCommands.Blacklist")
        addSection(parent, "Command Rate Limit")
        addNumber(parent, "Command window in seconds", getPath(config, "ConCommands.RateWindow"), 0.25, 10, controls, "ConCommands.RateWindow")
        addNumber(parent, "Commands per window", getPath(config, "ConCommands.MaxPerWindow"), 2, 120, controls, "ConCommands.MaxPerWindow")
    elseif activeTab == "security" then
        addSection(parent, "Evidence Scoring")
        addToggle(parent, "Enable evidence logging", getPath(config, "Evidence.Enabled"), controls, "Evidence.Enabled")
        addText(parent, "Evidence file", getPath(config, "Evidence.File"), controls, "Evidence.File")
        addNumber(parent, "Auto-punish score threshold", getPath(config, "Evidence.AutoPunishScore"), 20, 500, controls, "Evidence.AutoPunishScore")
        addNumber(parent, "Score decay interval", getPath(config, "Evidence.ScoreDecayInterval"), 5, 300, controls, "Evidence.ScoreDecayInterval")
        addNumber(parent, "Score decay amount", getPath(config, "Evidence.ScoreDecayAmount"), 1, 100, controls, "Evidence.ScoreDecayAmount")

        addSection(parent, "Rank Guard")
        addToggle(parent, "Block unauthorized protected rank changes", getPath(config, "RankGuard.Enabled"), controls, "RankGuard.Enabled")
        addToggle(parent, "Restore unauthorized protected ranks", getPath(config, "RankGuard.RestoreUnauthorized"), controls, "RankGuard.RestoreUnauthorized")
        addList(parent, "Protected user groups", getPath(config, "RankGuard.ProtectedGroups"), controls, "RankGuard.ProtectedGroups")
        addList(parent, "Allowed admin addon source tokens", getPath(config, "RankGuard.AllowedSourceTokens"), controls, "RankGuard.AllowedSourceTokens")

        addSection(parent, "Integrity Scanner")
        addToggle(parent, "Enable integrity scanner", getPath(config, "Integrity.Enabled"), controls, "Integrity.Enabled")
        addToggle(parent, "Scan on startup", getPath(config, "Integrity.ScanOnStartup"), controls, "Integrity.ScanOnStartup")
        addNumber(parent, "Max files per scan", getPath(config, "Integrity.MaxFiles"), 50, 20000, controls, "Integrity.MaxFiles")
        addNumber(parent, "Max bytes per file", getPath(config, "Integrity.MaxBytesPerFile"), 8192, 2097152, controls, "Integrity.MaxBytesPerFile")
        addList(parent, "Ignored scanner paths", getPath(config, "Integrity.IgnorePaths"), controls, "Integrity.IgnorePaths")
        addList(parent, "Suspicious Lua tokens", getPath(config, "Integrity.SuspiciousTokens"), controls, "Integrity.SuspiciousTokens")
    end
end

function TBSG.Menu.Open(config)
    currentLanguage = string.lower(tostring(getPath(config or {}, "Language") or "english"))
    TBSG.Language = currentLanguage
    registerFonts()

    if IsValid(TBSG.Menu.Frame) then TBSG.Menu.Frame:Remove() end

    local frame = vgui.Create("DFrame")
    TBSG.Menu.Frame = frame
    frame:SetSize(math.min(ScrW() - scale(34), scale(1180)), math.min(ScrH() - scale(34), scale(800)))
    frame:Center()
    frame:SetTitle("")
    frame:ShowCloseButton(false)
    frame:MakePopup()
    frame.Paint = function(_, w, h)
        drawBox(6, 0, 0, w, h, colors.shell)
        drawOutline(6, 0, 0, w, h, ColorAlpha(colors.line, 180), 1)
        drawBoxEx(6, 0, 0, w, scale(76), colors.header, true, true, false, false)
        drawBox(2, 0, scale(75), w, 1, ColorAlpha(colors.line, 180))

        drawText("TheBoy's Server Guard", "TBSG.Title", scale(22), scale(18), colors.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        local chipY = scale(22)
        local chipH = scale(28)
        local chipW = scale(116)
        local chipX = w - scale(304)

        drawBox(4, chipX, chipY, chipW, chipH, ColorAlpha(colors.accent2, 32))
        drawOutline(4, chipX, chipY, chipW, chipH, ColorAlpha(colors.accent2, 160), 1)
        drawText("SERVER-SIDE", "TBSG.Small", chipX + chipW * 0.5, chipY + chipH * 0.5, colors.text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local close = frame:Add("DButton")
    setButtonText(close, "X")
    close:SetSize(scale(38), scale(34))
    close:SetPos(frame:GetWide() - scale(50), scale(16))
    close.Paint = paintButton
    close.DoClick = function() frame:Close() end
    wireButtonSound(close)

    local save
    if not TBSG.Menu.Permissions or TBSG.Menu.Permissions.config then
        save = frame:Add("DButton")
        setButtonText(save, "Save")
        save:SetSize(scale(96), scale(34))
        save:SetPos(frame:GetWide() - scale(154), scale(18))
        save.Paint = paintButton
        save.OnCursorEntered = function()
            playSound("hover")
        end
    end

    local sidebar = frame:Add("DPanel")
    sidebar:Dock(LEFT)
    sidebar:DockMargin(scale(12), scale(88), scale(12), scale(12))
    sidebar:SetWide(scale(172))
    sidebar.Paint = function(_, w, h)
        drawBox(4, 0, 0, w, h, colors.header)
        drawOutline(4, 0, 0, w, h, ColorAlpha(colors.line, 120), 1)
    end

    local content = frame:Add("DScrollPanel")
    content:Dock(FILL)
    content:DockMargin(0, scale(88), scale(12), scale(12))
    content.Paint = function(_, w, h)
        drawBox(4, 0, 0, w, h, Color(18, 18, 18))
        drawOutline(4, 0, 0, w, h, ColorAlpha(colors.line, 90), 1)
    end

    local canvas = content:GetCanvas()
    canvas:DockPadding(scale(10), scale(10), scale(10), scale(10))

    local vbar = content:GetVBar()
    if IsValid(vbar) then
        vbar:SetWide(scale(8))
        vbar.Paint = function(_, w, h)
            drawBox(4, 0, 0, w, h, colors.panel)
        end
        vbar.btnGrip.Paint = function(_, w, h)
            drawBox(4, 0, 0, w, h, colors.accent)
        end
        vbar.btnUp.Paint = nil
        vbar.btnDown.Paint = nil
    end

    local controls = {}
    local visibleTabs = getVisibleTabs()
    local activeTab = TBSG.Menu.FocusTab ~= "" and TBSG.Menu.FocusTab or visibleTabs[1].id
    local tabAllowed = {}

    for _, tab in ipairs(visibleTabs) do
        tabAllowed[tab.id] = true
    end

    if not tabAllowed[activeTab] then
        activeTab = visibleTabs[1].id
    end
    local tabButtons = {}

    local function collectCurrent()
        for path, getter in pairs(controls) do
            setPath(config, path, getter())
        end
    end

    local function refresh()
        controls = {}
        TBSG.Menu.ActiveTab = activeTab
        for _, btn in ipairs(tabButtons) do
            btn.Active = btn.TabID == activeTab
        end
        buildControls(content, config, activeTab, controls)
    end

    TBSG.Menu.Refresh = refresh

    for _, tab in ipairs(visibleTabs) do
        local btn = sidebar:Add("DButton")
        btn:Dock(TOP)
        btn:DockMargin(scale(8), scale(8), scale(8), 0)
        btn:SetTall(scale(38))
        setButtonText(btn, tab.title)
        btn.TabID = tab.id
        btn.Paint = paintButton
        btn.DoClick = function()
            collectCurrent()
            activeTab = tab.id
            if activeTab == "screengrab" then
                net.Start("tbsg_screengrab_request_players")
                net.SendToServer()
            end
            refresh()
        end
        wireButtonSound(btn)
        tabButtons[#tabButtons + 1] = btn
    end

    if IsValid(save) then
        save.DoClick = function()
            playSound("save")
            collectCurrent()
            local outgoing = copyTable(config)

            net.Start("tbsg_config_save")
                net.WriteTable(outgoing)
            net.SendToServer()
        end
    end

    refresh()
end

net.Receive("tbsg_config_sync", function()
    local schemaCount = net.ReadUInt(9)
    for _ = 1, schemaCount do
        net.ReadString()
        net.ReadString()
        net.ReadFloat()
        net.ReadFloat()
    end

    local config = net.ReadTable() or {}
    TBSG.Menu.Permissions = net.ReadTable() or {}
    TBSG.Menu.FocusTab = net.ReadString() or ""
    TBSG.Menu.Open(config)
end)

net.Receive("tbsg_config_notice", function()
    local ok = net.ReadBool()
    local message = net.ReadString()
    notification.AddLegacy(message, ok and NOTIFY_GENERIC or NOTIFY_ERROR, 4)
    surface.PlaySound(ok and "buttons/button15.wav" or "buttons/button10.wav")
end)

net.Receive("tbsg_screengrab_players", function()
    TBSG.Menu.ScreenGrabPlayers = net.ReadTable() or {}

    if IsValid(TBSG.Menu.Frame) and TBSG.Menu.ActiveTab == "screengrab" and TBSG.Menu.Refresh then
        TBSG.Menu.Refresh()
    end
end)

net.Receive("tbsg_screengrab_preview", function()
    local meta = net.ReadTable() or {}
    local index = net.ReadUInt(16)
    local count = net.ReadUInt(16)
    local totalBytes = net.ReadUInt(32)
    local size = net.ReadUInt(16)
    local chunk = net.ReadData(size)
    local key = meta.file or "latest"

    local item = TBSG.Menu.ScreenGrabPreviewChunks[key] or {
        meta = meta,
        count = count,
        totalBytes = totalBytes,
        chunks = {},
        received = 0
    }

    TBSG.Menu.ScreenGrabPreviewChunks[key] = item

    if not item.chunks[index] then
        item.chunks[index] = chunk
        item.received = item.received + 1
    end

    if item.received < item.count then return end

    local assembled = {}
    for i = 1, item.count do
        if not item.chunks[i] then return end
        assembled[#assembled + 1] = item.chunks[i]
    end

    local body = table.concat(assembled, "")
    if #body ~= item.totalBytes then return end

    file.CreateDir("theboys_server_guard")
    file.CreateDir("theboys_server_guard/previews")

    local previewPath = "theboys_server_guard/previews/latest_" .. tostring(SysTime()):gsub("%.", "_") .. ".jpg"
    file.Write(previewPath, body)

    local matPath = "../data/" .. previewPath
    local mat = Material(matPath, "smooth noclamp")

    local width = mat:Width()
    local height = mat:Height()

    TBSG.Menu.ScreenGrabPreview = {
        material = mat,
        target = item.meta.target or "unknown",
        steamid = item.meta.steamid or "unknown",
        file = item.meta.file or "unknown",
        time = item.meta.time or "",
        width = width > 0 and width or 16,
        height = height > 0 and height or 9
    }

    TBSG.Menu.ScreenGrabPreviewChunks[key] = nil

    if IsValid(TBSG.Menu.Frame) and TBSG.Menu.ActiveTab == "screengrab" and TBSG.Menu.Refresh then
        TBSG.Menu.Refresh()
    end
end)

concommand.Add("tbsg_config_open", function()
    net.Start("tbsg_config_request")
    net.SendToServer()
end)
