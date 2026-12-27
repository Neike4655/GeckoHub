--[[ Gecko Hub | UI Library
     Copyright (c) 2026 Nvrmorrow. All rights reserved. See LICENSE.
     Owner: Nvrmorrow | Developers: WermdDevs, LTRSD3 ]]

local IconId = "rbxthumb://type=Asset&id=126383566400168&w=420&h=420"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local InputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer

-- Locales ----------------------------------------------------------------

local LocaleKeys = {
	"settings", "config", "profile", "about", "background", "textColor", "font", "language",
	"notifications", "notifTime", "clickSkip", "loadingUI", "autoSave", "reset",
	"configName", "create", "save", "delete", "reload", "selectConfig",
	"jobId", "copy", "joinJob", "joinPlace", "players", "refresh", "owner", "developer",
	"loadLang", "loadFonts", "loadSave", "loadColors",
	"done", "failed", "confirm", "noFiles", "aboutText", "profileHint", "legalTitle", "legalText",
}

local LocaleData = {
	{ "pt-BR", "Português (BR)", {
		"Configurações", "Config", "Perfil", "Sobre nós", "Cor de fundo", "Cor das letras", "Fonte", "Idioma",
		"Notificações", "Tempo da notificação", "Clicar para pular", "Tela de carregamento", "Salvamento automático", "Restaurar padrão",
		"Nome da config", "Criar config", "Salvar config", "Apagar config", "Recarregar config", "Escolher config",
		"JobID do servidor", "Copiar", "Entrar pelo JobID", "Entrar pelo ID do jogo", "Jogadores no servidor", "Atualizar", "Dono", "Desenvolvedor",
		"Carregando idiomas...", "Carregando fontes...", "Carregando Auto Save...", "Carregando cores...",
		"Feito", "Falhou", "Clique de novo para confirmar", "Este ambiente não permite arquivos", "Conheça quem faz a Gecko Hub.", "Arraste para girar, botão direito para mover, role para zoom", "Direitos autorais", "A Gecko Hub é protegida por direitos autorais. É proibido copiar, modificar, redistribuir ou vender sem autorização por escrito do dono." } },
	{ "en", "English", {
		"Settings", "Config", "Profile", "About Us", "Background color", "Text color", "Font", "Language",
		"Notifications", "Notification time", "Click to skip", "Loading screen", "Auto Save", "Reset to default",
		"Config name", "Create config", "Save config", "Delete config", "Reload config", "Choose config",
		"Server JobID", "Copy", "Join by JobID", "Join by game ID", "Players in server", "Refresh", "Owner", "Developer",
		"Loading languages...", "Loading fonts...", "Loading Auto Save...", "Loading colors...",
		"Done", "Failed", "Click again to confirm", "Files are not available here", "Meet the people behind Gecko Hub.", "Drag to rotate, right drag to move, scroll to zoom", "Copyright", "Gecko Hub is protected by copyright. Copying, modifying, redistributing or selling it without the owner's written permission is prohibited." } },
	{ "es", "Español", {
		"Ajustes", "Config", "Perfil", "Sobre nosotros", "Color de fondo", "Color del texto", "Fuente", "Idioma",
		"Notificaciones", "Duración de la notificación", "Clic para saltar", "Pantalla de carga", "Guardado automático", "Restablecer",
		"Nombre de config", "Crear config", "Guardar config", "Borrar config", "Recargar config", "Elegir config",
		"JobID del servidor", "Copiar", "Entrar por JobID", "Entrar por ID del juego", "Jugadores en el servidor", "Actualizar", "Dueño", "Desarrollador",
		"Cargando idiomas...", "Cargando fuentes...", "Cargando Auto Save...", "Cargando colores...",
		"Listo", "Error", "Haz clic otra vez para confirmar", "Aquí no se pueden usar archivos", "Conoce a quienes hacen Gecko Hub.", "Arrastra para girar, clic derecho para mover, rueda para zoom", "Derechos de autor", "Gecko Hub está protegido por derechos de autor. Prohibido copiar, modificar, redistribuir o vender sin permiso escrito del dueño." } },
	{ "fr", "Français", {
		"Paramètres", "Config", "Profil", "À propos", "Couleur de fond", "Couleur du texte", "Police", "Langue",
		"Notifications", "Durée des notifications", "Cliquer pour passer", "Écran de chargement", "Sauvegarde auto", "Réinitialiser",
		"Nom de la config", "Créer la config", "Enregistrer la config", "Supprimer la config", "Recharger la config", "Choisir la config",
		"JobID du serveur", "Copier", "Rejoindre par JobID", "Rejoindre par ID du jeu", "Joueurs sur le serveur", "Actualiser", "Propriétaire", "Développeur",
		"Chargement des langues...", "Chargement des polices...", "Chargement de l'Auto Save...", "Chargement des couleurs...",
		"Terminé", "Échec", "Cliquez encore pour confirmer", "Les fichiers ne sont pas disponibles", "Découvrez l'équipe de Gecko Hub.", "Glisser pour tourner, clic droit pour déplacer, molette pour zoomer", "Droits d'auteur", "Gecko Hub est protégé par le droit d'auteur. Toute copie, modification, redistribution ou vente sans autorisation écrite est interdite." } },
	{ "de", "Deutsch", {
		"Einstellungen", "Config", "Profil", "Über uns", "Hintergrundfarbe", "Textfarbe", "Schriftart", "Sprache",
		"Benachrichtigungen", "Anzeigedauer", "Klicken zum Überspringen", "Ladebildschirm", "Automatisch speichern", "Zurücksetzen",
		"Config-Name", "Config erstellen", "Config speichern", "Config löschen", "Config neu laden", "Config wählen",
		"Server-JobID", "Kopieren", "Per JobID beitreten", "Per Spiel-ID beitreten", "Spieler auf dem Server", "Aktualisieren", "Besitzer", "Entwickler",
		"Sprachen werden geladen...", "Schriften werden geladen...", "Auto Save wird geladen...", "Farben werden geladen...",
		"Fertig", "Fehlgeschlagen", "Zum Bestätigen erneut klicken", "Dateien sind hier nicht verfügbar", "Das Team hinter Gecko Hub.", "Ziehen dreht, Rechtsziehen verschiebt, Mausrad zoomt", "Urheberrecht", "Gecko Hub ist urheberrechtlich geschützt. Kopieren, Ändern, Weitergeben oder Verkaufen ohne schriftliche Erlaubnis ist verboten." } },
	{ "it", "Italiano", {
		"Impostazioni", "Config", "Profilo", "Chi siamo", "Colore di sfondo", "Colore del testo", "Carattere", "Lingua",
		"Notifiche", "Durata notifica", "Clic per saltare", "Schermata di caricamento", "Salvataggio automatico", "Ripristina",
		"Nome config", "Crea config", "Salva config", "Elimina config", "Ricarica config", "Scegli config",
		"JobID del server", "Copia", "Entra con JobID", "Entra con ID gioco", "Giocatori nel server", "Aggiorna", "Proprietario", "Sviluppatore",
		"Caricamento lingue...", "Caricamento caratteri...", "Caricamento Auto Save...", "Caricamento colori...",
		"Fatto", "Errore", "Clicca di nuovo per confermare", "I file non sono disponibili", "Chi realizza Gecko Hub.", "Trascina per ruotare, destro per spostare, rotella per zoom", "Diritto d'autore", "Gecko Hub è protetto dal diritto d'autore. È vietato copiare, modificare, ridistribuire o vendere senza permesso scritto." } },
	{ "nl", "Nederlands", {
		"Instellingen", "Config", "Profiel", "Over ons", "Achtergrondkleur", "Tekstkleur", "Lettertype", "Taal",
		"Meldingen", "Duur van melding", "Klik om over te slaan", "Laadscherm", "Automatisch opslaan", "Standaard herstellen",
		"Confignaam", "Config maken", "Config opslaan", "Config verwijderen", "Config herladen", "Config kiezen",
		"Server-JobID", "Kopiëren", "Deelnemen via JobID", "Deelnemen via game-ID", "Spelers op de server", "Vernieuwen", "Eigenaar", "Ontwikkelaar",
		"Talen laden...", "Lettertypen laden...", "Auto Save laden...", "Kleuren laden...",
		"Klaar", "Mislukt", "Klik nogmaals om te bevestigen", "Bestanden zijn hier niet beschikbaar", "De mensen achter Gecko Hub.", "Sleep om te draaien, rechts slepen om te verplaatsen, scroll om te zoomen", "Auteursrecht", "Gecko Hub is auteursrechtelijk beschermd. Kopiëren, wijzigen, verspreiden of verkopen zonder schriftelijke toestemming is verboden." } },
	{ "pl", "Polski", {
		"Ustawienia", "Config", "Profil", "O nas", "Kolor tła", "Kolor tekstu", "Czcionka", "Język",
		"Powiadomienia", "Czas powiadomienia", "Kliknij, aby pominąć", "Ekran ładowania", "Autozapis", "Przywróć domyślne",
		"Nazwa configu", "Utwórz config", "Zapisz config", "Usuń config", "Przeładuj config", "Wybierz config",
		"JobID serwera", "Kopiuj", "Dołącz przez JobID", "Dołącz przez ID gry", "Graczy na serwerze", "Odśwież", "Właściciel", "Programista",
		"Ładowanie języków...", "Ładowanie czcionek...", "Ładowanie Auto Save...", "Ładowanie kolorów...",
		"Gotowe", "Błąd", "Kliknij ponownie, aby potwierdzić", "Pliki są tu niedostępne", "Poznaj twórców Gecko Hub.", "Przeciągnij, aby obrócić, prawym przesuń, kółkiem przybliż", "Prawa autorskie", "Gecko Hub jest chroniony prawem autorskim. Kopiowanie, modyfikowanie, rozpowszechnianie i sprzedaż bez pisemnej zgody są zabronione." } },
	{ "tr", "Türkçe", {
		"Ayarlar", "Config", "Profil", "Hakkımızda", "Arka plan rengi", "Yazı rengi", "Yazı tipi", "Dil",
		"Bildirimler", "Bildirim süresi", "Tıklayıp geç", "Yükleme ekranı", "Otomatik kayıt", "Varsayılana dön",
		"Config adı", "Config oluştur", "Config kaydet", "Config sil", "Config yenile", "Config seç",
		"Sunucu JobID", "Kopyala", "JobID ile katıl", "Oyun ID ile katıl", "Sunucudaki oyuncular", "Yenile", "Sahip", "Geliştirici",
		"Diller yükleniyor...", "Yazı tipleri yükleniyor...", "Auto Save yükleniyor...", "Renkler yükleniyor...",
		"Tamam", "Başarısız", "Onaylamak için tekrar tıkla", "Burada dosya kullanılamıyor", "Gecko Hub ekibiyle tanışın.", "Döndürmek için sürükle, taşımak için sağ tık, yakınlaştırmak için tekerlek", "Telif hakkı", "Gecko Hub telif hakkıyla korunur. Yazılı izin olmadan kopyalamak, değiştirmek, dağıtmak veya satmak yasaktır." } },
	{ "id", "Bahasa Indonesia", {
		"Pengaturan", "Config", "Profil", "Tentang Kami", "Warna latar", "Warna teks", "Font", "Bahasa",
		"Notifikasi", "Durasi notifikasi", "Klik untuk lewati", "Layar pemuatan", "Simpan otomatis", "Atur ulang",
		"Nama config", "Buat config", "Simpan config", "Hapus config", "Muat ulang config", "Pilih config",
		"JobID server", "Salin", "Gabung lewat JobID", "Gabung lewat ID game", "Pemain di server", "Segarkan", "Pemilik", "Pengembang",
		"Memuat bahasa...", "Memuat font...", "Memuat Auto Save...", "Memuat warna...",
		"Selesai", "Gagal", "Klik lagi untuk konfirmasi", "File tidak tersedia di sini", "Kenali tim di balik Gecko Hub.", "Seret untuk memutar, klik kanan untuk geser, gulir untuk zoom", "Hak cipta", "Gecko Hub dilindungi hak cipta. Dilarang menyalin, mengubah, menyebarkan, atau menjual tanpa izin tertulis dari pemilik." } },
	{ "vi", "Tiếng Việt", {
		"Cài đặt", "Config", "Hồ sơ", "Về chúng tôi", "Màu nền", "Màu chữ", "Phông chữ", "Ngôn ngữ",
		"Thông báo", "Thời gian thông báo", "Nhấn để bỏ qua", "Màn hình tải", "Tự động lưu", "Đặt lại mặc định",
		"Tên config", "Tạo config", "Lưu config", "Xóa config", "Tải lại config", "Chọn config",
		"JobID máy chủ", "Sao chép", "Vào bằng JobID", "Vào bằng ID trò chơi", "Người chơi trong máy chủ", "Làm mới", "Chủ sở hữu", "Nhà phát triển",
		"Đang tải ngôn ngữ...", "Đang tải phông chữ...", "Đang tải Auto Save...", "Đang tải màu sắc...",
		"Xong", "Thất bại", "Nhấn lần nữa để xác nhận", "Không dùng được tệp ở đây", "Những người làm nên Gecko Hub.", "Kéo để xoay, chuột phải để di chuyển, cuộn để phóng to", "Bản quyền", "Gecko Hub được bảo vệ bản quyền. Cấm sao chép, sửa đổi, phát tán hoặc bán khi chưa có văn bản cho phép của chủ sở hữu." } },
	{ "ru", "Русский", {
		"Настройки", "Конфиг", "Профиль", "О нас", "Цвет фона", "Цвет текста", "Шрифт", "Язык",
		"Уведомления", "Время уведомления", "Клик для пропуска", "Экран загрузки", "Автосохранение", "Сбросить",
		"Имя конфига", "Создать конфиг", "Сохранить конфиг", "Удалить конфиг", "Перезагрузить конфиг", "Выбрать конфиг",
		"JobID сервера", "Копировать", "Войти по JobID", "Войти по ID игры", "Игроков на сервере", "Обновить", "Владелец", "Разработчик",
		"Загрузка языков...", "Загрузка шрифтов...", "Загрузка Auto Save...", "Загрузка цветов...",
		"Готово", "Ошибка", "Нажмите ещё раз для подтверждения", "Файлы здесь недоступны", "Команда Gecko Hub.", "Тяните для вращения, правой кнопкой для сдвига, колесо для масштаба", "Авторские права", "Gecko Hub защищён авторским правом. Копирование, изменение, распространение и продажа без письменного разрешения запрещены." } },
	{ "uk", "Українська", {
		"Налаштування", "Конфіг", "Профіль", "Про нас", "Колір тла", "Колір тексту", "Шрифт", "Мова",
		"Сповіщення", "Час сповіщення", "Клік, щоб пропустити", "Екран завантаження", "Автозбереження", "Скинути",
		"Назва конфігу", "Створити конфіг", "Зберегти конфіг", "Видалити конфіг", "Перезавантажити конфіг", "Обрати конфіг",
		"JobID сервера", "Копіювати", "Увійти за JobID", "Увійти за ID гри", "Гравців на сервері", "Оновити", "Власник", "Розробник",
		"Завантаження мов...", "Завантаження шрифтів...", "Завантаження Auto Save...", "Завантаження кольорів...",
		"Готово", "Помилка", "Натисніть ще раз для підтвердження", "Файли тут недоступні", "Команда Gecko Hub.", "Тягніть для обертання, правою для зсуву, коліщатко для масштабу", "Авторські права", "Gecko Hub захищений авторським правом. Копіювання, зміна, поширення та продаж без письмового дозволу заборонені." } },
	{ "ar", "العربية", {
		"الإعدادات", "التكوين", "الملف الشخصي", "من نحن", "لون الخلفية", "لون النص", "الخط", "اللغة",
		"الإشعارات", "مدة الإشعار", "انقر للتخطي", "شاشة التحميل", "الحفظ التلقائي", "استعادة الافتراضي",
		"اسم التكوين", "إنشاء تكوين", "حفظ التكوين", "حذف التكوين", "إعادة تحميل التكوين", "اختر التكوين",
		"معرف الخادم JobID", "نسخ", "الدخول عبر JobID", "الدخول عبر معرف اللعبة", "اللاعبون في الخادم", "تحديث", "المالك", "المطور",
		"جارٍ تحميل اللغات...", "جارٍ تحميل الخطوط...", "جارٍ تحميل Auto Save...", "جارٍ تحميل الألوان...",
		"تم", "فشل", "انقر مرة أخرى للتأكيد", "الملفات غير متاحة هنا", "تعرف على فريق Gecko Hub.", "اسحب للتدوير، وبالزر الأيمن للتحريك، ومرر للتكبير", "حقوق النشر", "Gecko Hub محمي بحقوق النشر. يُمنع نسخه أو تعديله أو إعادة توزيعه أو بيعه دون إذن كتابي من المالك." } },
	{ "hi", "हिन्दी", {
		"सेटिंग्स", "कॉन्फ़िग", "प्रोफ़ाइल", "हमारे बारे में", "पृष्ठभूमि रंग", "अक्षर रंग", "फ़ॉन्ट", "भाषा",
		"सूचनाएँ", "सूचना का समय", "हटाने के लिए क्लिक", "लोडिंग स्क्रीन", "ऑटो सेव", "डिफ़ॉल्ट पर लौटें",
		"कॉन्फ़िग नाम", "कॉन्फ़िग बनाएँ", "कॉन्फ़िग सहेजें", "कॉन्फ़िग हटाएँ", "कॉन्फ़िग दोबारा लोड करें", "कॉन्फ़िग चुनें",
		"सर्वर JobID", "कॉपी", "JobID से जुड़ें", "गेम ID से जुड़ें", "सर्वर में खिलाड़ी", "ताज़ा करें", "मालिक", "डेवलपर",
		"भाषाएँ लोड हो रही हैं...", "फ़ॉन्ट लोड हो रहे हैं...", "Auto Save लोड हो रहा है...", "रंग लोड हो रहे हैं...",
		"हो गया", "विफल", "पुष्टि के लिए फिर क्लिक करें", "यहाँ फ़ाइलें उपलब्ध नहीं हैं", "Gecko Hub बनाने वालों से मिलें।", "घुमाने के लिए खींचें, राइट क्लिक से खिसकाएँ, स्क्रॉल से ज़ूम", "कॉपीराइट", "Gecko Hub कॉपीराइट से सुरक्षित है। मालिक की लिखित अनुमति के बिना कॉपी, बदलाव, वितरण या बिक्री वर्जित है।" } },
	{ "th", "ไทย", {
		"การตั้งค่า", "คอนฟิก", "โปรไฟล์", "เกี่ยวกับเรา", "สีพื้นหลัง", "สีตัวอักษร", "แบบอักษร", "ภาษา",
		"การแจ้งเตือน", "เวลาแจ้งเตือน", "คลิกเพื่อข้าม", "หน้าจอโหลด", "บันทึกอัตโนมัติ", "คืนค่าเริ่มต้น",
		"ชื่อคอนฟิก", "สร้างคอนฟิก", "บันทึกคอนฟิก", "ลบคอนฟิก", "โหลดคอนฟิกใหม่", "เลือกคอนฟิก",
		"JobID ของเซิร์ฟเวอร์", "คัดลอก", "เข้าด้วย JobID", "เข้าด้วย ID เกม", "ผู้เล่นในเซิร์ฟเวอร์", "รีเฟรช", "เจ้าของ", "นักพัฒนา",
		"กำลังโหลดภาษา...", "กำลังโหลดแบบอักษร...", "กำลังโหลด Auto Save...", "กำลังโหลดสี...",
		"สำเร็จ", "ล้มเหลว", "คลิกอีกครั้งเพื่อยืนยัน", "ใช้ไฟล์ที่นี่ไม่ได้", "ทีมผู้สร้าง Gecko Hub", "ลากเพื่อหมุน คลิกขวาเพื่อย้าย เลื่อนเพื่อซูม", "ลิขสิทธิ์", "Gecko Hub ได้รับความคุ้มครองลิขสิทธิ์ ห้ามคัดลอก แก้ไข เผยแพร่ หรือจำหน่ายโดยไม่ได้รับอนุญาตเป็นลายลักษณ์อักษร" } },
	{ "ja", "日本語", {
		"設定", "コンフィグ", "プロフィール", "私たちについて", "背景色", "文字色", "フォント", "言語",
		"通知", "通知の表示時間", "クリックでスキップ", "ロード画面", "自動保存", "初期設定に戻す",
		"コンフィグ名", "コンフィグ作成", "コンフィグ保存", "コンフィグ削除", "コンフィグ再読み込み", "コンフィグ選択",
		"サーバーJobID", "コピー", "JobIDで参加", "ゲームIDで参加", "サーバーの人数", "更新", "オーナー", "開発者",
		"言語を読み込み中...", "フォントを読み込み中...", "Auto Saveを読み込み中...", "色を読み込み中...",
		"完了", "失敗", "もう一度クリックして確認", "ここではファイルを使えません", "Gecko Hubの制作メンバー。", "ドラッグで回転、右ドラッグで移動、スクロールで拡大", "著作権", "Gecko Hubは著作権で保護されています。所有者の書面による許可のない複製、改変、再配布、販売を禁じます。" } },
	{ "ko", "한국어", {
		"설정", "컨피그", "프로필", "소개", "배경색", "글자색", "글꼴", "언어",
		"알림", "알림 시간", "클릭해서 넘기기", "로딩 화면", "자동 저장", "기본값 복원",
		"컨피그 이름", "컨피그 만들기", "컨피그 저장", "컨피그 삭제", "컨피그 새로고침", "컨피그 선택",
		"서버 JobID", "복사", "JobID로 참가", "게임 ID로 참가", "서버 인원", "새로고침", "소유자", "개발자",
		"언어 불러오는 중...", "글꼴 불러오는 중...", "Auto Save 불러오는 중...", "색상 불러오는 중...",
		"완료", "실패", "다시 클릭하여 확인", "여기서는 파일을 쓸 수 없습니다", "Gecko Hub를 만든 사람들.", "드래그로 회전, 우클릭 드래그로 이동, 스크롤로 확대", "저작권", "Gecko Hub는 저작권의 보호를 받습니다. 소유자의 서면 허가 없는 복사, 수정, 재배포, 판매를 금지합니다." } },
	{ "zh-CN", "简体中文", {
		"设置", "配置", "个人资料", "关于我们", "背景颜色", "文字颜色", "字体", "语言",
		"通知", "通知时间", "点击跳过", "加载界面", "自动保存", "恢复默认",
		"配置名称", "创建配置", "保存配置", "删除配置", "重新加载配置", "选择配置",
		"服务器 JobID", "复制", "通过 JobID 加入", "通过游戏 ID 加入", "服务器玩家数", "刷新", "所有者", "开发者",
		"正在加载语言...", "正在加载字体...", "正在加载 Auto Save...", "正在加载颜色...",
		"完成", "失败", "再次点击以确认", "此环境无法使用文件", "认识 Gecko Hub 的制作者。", "拖动旋转，右键拖动平移，滚轮缩放", "版权声明", "Gecko Hub 受版权保护。未经所有者书面许可，禁止复制、修改、分发或出售。" } },
	{ "zh-TW", "繁體中文", {
		"設定", "設定檔", "個人檔案", "關於我們", "背景顏色", "文字顏色", "字型", "語言",
		"通知", "通知時間", "點擊略過", "載入畫面", "自動儲存", "恢復預設",
		"設定檔名稱", "建立設定檔", "儲存設定檔", "刪除設定檔", "重新載入設定檔", "選擇設定檔",
		"伺服器 JobID", "複製", "透過 JobID 加入", "透過遊戲 ID 加入", "伺服器玩家數", "重新整理", "擁有者", "開發者",
		"正在載入語言...", "正在載入字型...", "正在載入 Auto Save...", "正在載入顏色...",
		"完成", "失敗", "再次點擊以確認", "此環境無法使用檔案", "認識 Gecko Hub 的製作者。", "拖曳旋轉，右鍵拖曳平移，滾輪縮放", "版權聲明", "Gecko Hub 受版權保護。未經擁有者書面許可，禁止複製、修改、散布或販售。" } },
}

-- Blur

-- Change "nome" to your GitHub user. If the download fails, the window opens without blur.
local BlurUrl = "https://raw.githubusercontent.com/Neike4655/GeckoHub/refs/heads/main/Blur.lua"
local blurLoaded, Blur = pcall(function()
	return loadstring(game:HttpGet(BlurUrl))()
end)
if not blurLoaded then
	warn("[Gecko Hub] Blur not loaded: " .. tostring(Blur))
	Blur = nil
end

local Strings, LanguageNames, LanguageCodes = {}, {}, {}
for _, entry in ipairs(LocaleData) do
	local code, name, values = entry[1], entry[2], entry[3]
	local map = {}
	for index, key in ipairs(LocaleKeys) do
		map[key] = values[index]
	end
	Strings[code] = map
	table.insert(LanguageNames, name)
	LanguageCodes[name] = code
end

local function hex(value)
	return Color3.fromRGB(math.floor(value / 65536), math.floor(value / 256) % 256, value % 256)
end

local Backgrounds = {
	0x16181C, 0x000000, 0x1E1E1E, 0x2B2D31, 0x0F172A, 0x111827, 0x1F2937, 0x0B1F17, 0x10261B, 0x14532D,
	0x1A2E05, 0x042F2E, 0x083344, 0x0C4A6E, 0x172554, 0x1E1B4B, 0x2E1065, 0x3B0764, 0x4A044E, 0x500724,
	0x4C0519, 0x450A0A, 0x431407, 0x422006, 0x292524, 0x3F3F46, 0x334155, 0xE5E7EB, 0xF5F5F4, 0xFFFFFF,
}

local TextColors = {
	0xF2F4F3, 0xFFFFFF, 0xD4D4D8, 0xA1A1AA, 0x71717A, 0x111111, 0x000000, 0xFCA5A5, 0xEF4444, 0xFDBA74,
	0xF97316, 0xFCD34D, 0xF59E0B, 0xFDE047, 0xBEF264, 0x84CC16, 0x86EFAC, 0x22C55E, 0x6EE7B7, 0x10B981,
	0x5EEAD4, 0x67E8F9, 0x06B6D4, 0x7DD3FC, 0x3B82F6, 0xA5B4FC, 0x6366F1, 0xC4B5FD, 0x8B5CF6, 0xD8B4FE,
	0xF0ABFC, 0xD946EF, 0xF9A8D4, 0xEC4899, 0xFDA4AF,
}

local FontNames = {
	"Gotham", "GothamMedium", "GothamBold", "SourceSans", "Arial", "Code", "RobotoMono", "Roboto",
	"RobotoCondensed", "Ubuntu", "Nunito", "Oswald", "Merriweather", "Michroma", "Jura", "Sarpanch",
	"TitilliumWeb", "FredokaOne", "PatrickHand", "JosefinSans", "Arcade", "SciFi", "Bangers", "LuckiestGuy",
}

local ACCENT = Color3.fromRGB(76, 194, 108)

local Defaults = {
	Background = 1, TextColor = 1, Font = "GothamMedium", Language = "pt-BR",
	Notifications = true, NotifTime = 4, ClickSkip = true, LoadingUI = true, Config = "untitled",
}

-- Files

local Root = "GeckoHub"
local ConfigFolder = Root .. "/configs"
local HasFiles = typeof(writefile) == "function" and typeof(readfile) == "function"
	and typeof(isfile) == "function" and typeof(makefolder) == "function" and typeof(isfolder) == "function"

local Memory = {}

local function ensureFolders()
	if HasFiles then
		if not isfolder(Root) then makefolder(Root) end
		if not isfolder(ConfigFolder) then makefolder(ConfigFolder) end
	end
end

local function writeData(path, data)
	local ok, encoded = pcall(HttpService.JSONEncode, HttpService, data)
	if not ok then return false end
	if not HasFiles then
		Memory[path] = encoded
		return true
	end
	return (pcall(function()
		ensureFolders()
		writefile(path, encoded)
	end))
end

local function readData(path)
	local ok, data = pcall(function()
		local text = Memory[path]
		if HasFiles then
			text = isfile(path) and readfile(path) or nil
		end
		return text and HttpService:JSONDecode(text) or nil
	end)
	return ok and type(data) == "table" and data or nil
end

local function cleanName(name)
	name = tostring(name or ""):gsub("%.txt$", ""):gsub("[^%w _%-]", ""):sub(1, 40)
	name = name:match("^%s*(.-)%s*$")
	return name ~= "" and name or "untitled"
end

local function configPath(name)
	return ConfigFolder .. "/" .. cleanName(name) .. ".txt"
end

local function listConfigs()
	local names = {}
	if HasFiles and typeof(listfiles) == "function" then
		pcall(function()
			ensureFolders()
			for _, path in ipairs(listfiles(ConfigFolder)) do
				local name = path:match("([^/\\]+)%.txt$")
				if name then table.insert(names, name) end
			end
		end)
	else
		for path in pairs(Memory) do
			local name = path:match("^" .. ConfigFolder .. "/(.+)%.txt$")
			if name then table.insert(names, name) end
		end
	end
	table.sort(names)
	return names
end

local function deleteConfig(name)
	local path = configPath(name)
	if not HasFiles then
		local existed = Memory[path] ~= nil
		Memory[path] = nil
		return existed
	end
	if typeof(delfile) ~= "function" or not isfile(path) then return false end
	return (pcall(delfile, path))
end

-- UI helpers

local function create(className, properties, children)
	local object = Instance.new(className)
	for key, value in pairs(properties or {}) do
		if key ~= "Parent" then object[key] = value end
	end
	for _, child in ipairs(children or {}) do
		child.Parent = object
	end
	if properties and properties.Parent then object.Parent = properties.Parent end
	return object
end

local function corner(radius)
	return create("UICorner", { CornerRadius = UDim.new(0, radius or 8) })
end

local function padding(amount)
	local size = UDim.new(0, amount)
	return create("UIPadding", { PaddingTop = size, PaddingBottom = size, PaddingLeft = size, PaddingRight = size })
end

local function list(gap)
	return create("UIListLayout", { Padding = UDim.new(0, gap or 6), SortOrder = Enum.SortOrder.LayoutOrder })
end

local function tween(object, duration, properties, style)
	local animation = TweenService:Create(object, TweenInfo.new(duration, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties)
	animation:Play()
	return animation
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function isMove(input)
	return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

local function guiParent()
	if typeof(gethui) == "function" then return gethui() end
	local ok, core = pcall(function()
		local service = game:GetService("CoreGui")
		local probe = Instance.new("Folder")
		probe.Parent = service
		probe:Destroy()
		return service
	end)
	return ok and core or LocalPlayer:WaitForChild("PlayerGui")
end

-- Library

local Library = {}

function Library:CreateWindow(options)
	options = options or {}

	local Settings = {}
	local stored = readData(Root .. "/settings.json") or {}
	for key, default in pairs(Defaults) do
		if type(stored[key]) == type(default) then
			Settings[key] = stored[key]
		else
			Settings[key] = default
		end
	end
	if not Strings[Settings.Language] then Settings.Language = Defaults.Language end
	if not Backgrounds[Settings.Background] then Settings.Background = 1 end
	if not TextColors[Settings.TextColor] then Settings.TextColor = 1 end

	local Flags = readData(Root .. "/autosave.json") or {}
	local Controls = {}
	local themed, translated, texts, connections = {}, {}, {}, {}
	local Window = { Flags = Flags }
	local destroyed = false
	local capturing = false

	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end

	local function T(key)
		return Strings[Settings.Language][key] or key
	end

	local function palette(role)
		local base = hex(Backgrounds[Settings.Background])
		local light = (base.R * 0.299 + base.G * 0.587 + base.B * 0.114) > 0.6
		local toward = light and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)
		if role == "background" then return base end
		if role == "panel" then return base:Lerp(toward, 0.05) end
		if role == "item" then return base:Lerp(toward, 0.1) end
		if role == "stroke" then return base:Lerp(toward, 0.18) end
		if role == "text" then return hex(TextColors[Settings.TextColor]) end
		if role == "muted" then return hex(TextColors[Settings.TextColor]):Lerp(base, 0.4) end
		return ACCENT
	end

	local function paint(object, property, role)
		themed[object] = themed[object] or {}
		themed[object][property] = role
		object[property] = palette(role)
		return object
	end

	local function setFont(object)
		local ok, font = pcall(function() return Enum.Font[Settings.Font] end)
		if ok then object.Font = font end
	end

	local function text(className, properties)
		properties.BackgroundTransparency = properties.BackgroundTransparency or 1
		properties.BorderSizePixel = 0
		properties.TextSize = properties.TextSize or 14
		properties.TextXAlignment = properties.TextXAlignment or Enum.TextXAlignment.Left
		if className ~= "TextBox" then properties.TextTruncate = Enum.TextTruncate.AtEnd end
		local object = create(className, properties)
		texts[object] = true
		setFont(object)
		paint(object, "TextColor3", "text")
		return object
	end

	local function localize(object, key, prefix)
		translated[object] = { key = key, prefix = prefix or "" }
		object.Text = (prefix or "") .. T(key)
		return object
	end

	local function refreshAll()
		for object, properties in pairs(themed) do
			for property, role in pairs(properties) do
				object[property] = palette(role)
			end
		end
		for object in pairs(texts) do setFont(object) end
		for object, entry in pairs(translated) do
			object.Text = entry.prefix .. T(entry.key)
		end
		for _, control in pairs(Controls) do
			if control.redraw then control.redraw() end
		end
	end

	local function saveSettings()
		writeData(Root .. "/settings.json", Settings)
	end

	local function autoSave()
		writeData(Root .. "/autosave.json", Flags)
	end

	local function run(callback, ...)
		if callback then task.spawn(callback, ...) end
	end

	local screen = create("ScreenGui", {
		Name = "GeckoHub", ResetOnSpawn = false, IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50,
	})
	screen.Parent = guiParent()

	-- Loading screen
	if Settings.LoadingUI then
		local cover = paint(create("Frame", {
			Size = UDim2.fromOffset(320, 210), Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5), Parent = screen,
		}, { corner(14) }), "BackgroundColor3", "background")
		local icon = create("ImageLabel", {
			Image = IconId, BackgroundTransparency = 1, Size = UDim2.fromOffset(72, 72),
			Position = UDim2.new(0.5, 0, 0, 62), AnchorPoint = Vector2.new(0.5, 0.5), Parent = cover,
		}, { corner(16) })
		text("TextLabel", {
			Text = options.Title or "Gecko Hub", TextSize = 20, Size = UDim2.new(1, 0, 0, 24),
			Position = UDim2.fromOffset(0, 108), TextXAlignment = Enum.TextXAlignment.Center, Parent = cover,
		})
		local status = text("TextLabel", {
			Text = "", TextSize = 12, Size = UDim2.new(1, -40, 0, 18), Position = UDim2.fromOffset(20, 144),
			TextXAlignment = Enum.TextXAlignment.Center, Parent = cover,
		})
		local track = paint(create("Frame", {
			Size = UDim2.new(1, -60, 0, 4), Position = UDim2.fromOffset(30, 176), BorderSizePixel = 0, Parent = cover,
		}, { corner(2) }), "BackgroundColor3", "item")
		local bar = create("Frame", {
			Size = UDim2.fromScale(0, 1), BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = track,
		}, { corner(2) })

		local pulse = TweenService:Create(icon, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{ Size = UDim2.fromOffset(78, 78) })
		pulse:Play()
		for step, key in ipairs({ "loadLang", "loadFonts", "loadSave", "loadColors" }) do
			status.Text = T(key)
			tween(bar, 0.4, { Size = UDim2.fromScale(step / 4, 1) })
			task.wait(0.45)
		end
		pulse:Cancel()
		cover:Destroy()
	end

	-- Main window
	local size = options.Size or UDim2.fromOffset(640, 430)
	local main = paint(create("Frame", {
		Name = "Window", Size = size, Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5), Active = true, ClipsDescendants = true, Parent = screen,
	}, { corner(14) }), "BackgroundColor3", "background")
	paint(create("UIStroke", { Thickness = 1, Parent = main }), "Color", "stroke")

	local scale = create("UIScale", { Parent = main })
	local camera = workspace.CurrentCamera
	if camera and size.X.Offset > 0 and size.Y.Offset > 0 then
		local view = camera.ViewportSize
		scale.Scale = math.min(1, (view.X - 20) / size.X.Offset, (view.Y - 20) / size.Y.Offset)
	end
	local baseScale = scale.Scale
	scale.Scale = baseScale * 0.9
	tween(scale, 0.3, { Scale = baseScale }, Enum.EasingStyle.Back)

	local header = create("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Active = true, Parent = main })
	create("ImageLabel", {
		Image = IconId, BackgroundTransparency = 1, Size = UDim2.fromOffset(32, 32),
		Position = UDim2.fromOffset(14, 10), Parent = header,
	}, { corner(9) })
	text("TextLabel", {
		Text = options.Title or "Gecko Hub", TextSize = 16, Size = UDim2.new(1, -170, 0, 18),
		Position = UDim2.fromOffset(56, 9), Parent = header,
	})
	paint(text("TextLabel", {
		Text = options.Subtitle or "by Nvrmorrow", TextSize = 11, Size = UDim2.new(1, -170, 0, 14),
		Position = UDim2.fromOffset(56, 29), Parent = header,
	}), "TextColor3", "muted")
	paint(create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0, Parent = header }), "BackgroundColor3", "stroke")

	local function headerButton(color, offset)
		local dot = create("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = color, BorderSizePixel = 0,
			Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, offset, 0, 19), Parent = header,
		}, { corner(7) })
		connect(dot.MouseEnter, function() tween(dot, 0.12, { BackgroundTransparency = 0.35 }) end)
		connect(dot.MouseLeave, function() tween(dot, 0.12, { BackgroundTransparency = 0 }) end)
		return dot
	end

	local minimize = headerButton(Color3.fromRGB(245, 190, 72), -76)
	local maximize = headerButton(ACCENT, -52)
	local close = headerButton(Color3.fromRGB(240, 92, 92), -28)

	local maximized = false
	connect(maximize.MouseButton1Click, function()
		maximized = not maximized
		tween(main, 0.2, {
			Size = maximized and UDim2.new(1, -40, 1, -40) or size,
			Position = UDim2.fromScale(0.5, 0.5),
		})
		tween(scale, 0.2, { Scale = maximized and 1 or baseScale })
	end)

	local bubble = create("ImageButton", {
		Image = IconId, Size = UDim2.fromOffset(46, 46), Position = UDim2.new(0, 14, 0.5, -23),
		BackgroundTransparency = 1, Visible = false, Parent = screen,
	}, { corner(23) })

	local blur = options.Blurring and Blur and Blur.new(12) or nil
	if blur then blur:SetEnabled(true) end

	local function setVisible(visible)
		main.Visible = visible
		bubble.Visible = not visible
		if blur then blur:SetEnabled(visible) end
	end

	function Window:Destroy()
		if destroyed then return end
		destroyed = true
		for _, connection in ipairs(connections) do connection:Disconnect() end
		if blur then blur:Destroy() end
		screen:Destroy()
	end

	connect(minimize.MouseButton1Click, function() setVisible(false) end)
	connect(bubble.MouseButton1Click, function() setVisible(true) end)
	connect(close.MouseButton1Click, function() Window:Destroy() end)

	local toggleKey = options.MinimizeKeybind or Enum.KeyCode.LeftControl
	connect(InputService.InputBegan, function(input, processed)
		if not processed and not capturing and input.KeyCode == toggleKey then setVisible(not main.Visible) end
	end)

	-- Window dragging
	local dragStart, startPosition
	connect(header.InputBegan, function(input)
		if isPress(input) then dragStart, startPosition = input.Position, main.Position end
	end)
	connect(InputService.InputChanged, function(input)
		if dragStart and isMove(input) then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
				startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
		end
	end)
	connect(InputService.InputEnded, function(input)
		if isPress(input) then dragStart = nil end
	end)

	local side = paint(create("Frame", {
		Size = UDim2.new(0, 170, 1, -52), Position = UDim2.fromOffset(0, 52), BorderSizePixel = 0, Parent = main,
	}), "BackgroundColor3", "panel")
	local sidebar = create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, -56), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = side,
	}, { list(4), padding(10) })
	local userCard = paint(create("Frame", {
		Size = UDim2.new(1, -20, 0, 44), Position = UDim2.new(0, 10, 1, -52), BorderSizePixel = 0, Parent = side,
	}, { corner(10) }), "BackgroundColor3", "item")
	create("ImageLabel", {
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150",
		BackgroundColor3 = ACCENT, BorderSizePixel = 0, Size = UDim2.fromOffset(30, 30),
		Position = UDim2.fromOffset(7, 7), Parent = userCard,
	}, { corner(15) })
	text("TextLabel", { Text = LocalPlayer.DisplayName, TextSize = 12, Size = UDim2.new(1, -50, 0, 16), Position = UDim2.fromOffset(44, 7), Parent = userCard })
	paint(text("TextLabel", { Text = "@" .. LocalPlayer.Name, TextSize = 10, Size = UDim2.new(1, -50, 0, 14), Position = UDim2.fromOffset(44, 23), Parent = userCard }), "TextColor3", "muted")
	local pages = create("Frame", {
		Size = UDim2.new(1, -170, 1, -52), Position = UDim2.fromOffset(170, 52), BackgroundTransparency = 1, Parent = main,
	})

	-- Notifications
	local tray = create("Frame", {
		Size = UDim2.new(0, 260, 1, -24), Position = UDim2.new(1, -272, 0, 12), BackgroundTransparency = 1, Parent = screen,
	}, { create("UIListLayout", { Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom }) })

	function Window:Notify(info)
		if destroyed or not Settings.Notifications then return end
		local card = paint(text("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundTransparency = 0,
			Size = UDim2.new(1, 0, 0, 62), Parent = tray,
		}), "BackgroundColor3", "panel")
		corner(10).Parent = card
		paint(create("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = card }), "Color", "stroke")
		local title = text("TextLabel", { Text = info.Title or "Gecko Hub", Size = UDim2.new(1, -20, 0, 20), Position = UDim2.fromOffset(10, 8), Parent = card })
		local body = text("TextLabel", { Text = info.Description or "", TextSize = 12, Size = UDim2.new(1, -20, 0, 20), Position = UDim2.fromOffset(10, 30), Parent = card })
		local duration = info.Duration or Settings.NotifTime
		local timer = create("Frame", { Size = UDim2.new(1, 0, 0, 3), Position = UDim2.new(0, 0, 1, -3), BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = card })
		tween(timer, duration, { Size = UDim2.new(0, 0, 0, 3) }, Enum.EasingStyle.Linear)

		local gone = false
		local function dismiss()
			if gone then return end
			gone = true
			for _, object in ipairs({ card, title, body }) do
				themed[object], texts[object] = nil, nil
			end
			card:Destroy()
		end
		card.MouseButton1Click:Connect(function()
			if Settings.ClickSkip then dismiss() end
		end)
		task.delay(duration, dismiss)
	end

	local function report(ok, detail)
		Window:Notify({ Title = T(ok and "done" or "failed"), Description = detail or "" })
	end

	-- Tabs and components
	local tabs, tabCount = {}, 0
	local sections = {}

	local function selectTab(selected)
		for _, tab in ipairs(tabs) do
			local active = tab == selected
			tab.page.Visible = active
			tab.marker.Visible = active
			tween(tab.button, 0.18, { BackgroundTransparency = active and 0 or 1 })
		end
	end

	local Tab = {}
	Tab.__index = Tab

	local function sidebarHeading(name, order)
		return paint(text("TextLabel", { Text = string.upper(name), TextSize = 10, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = order, Parent = sidebar }), "TextColor3", "muted")
	end

	local function makeTab(title, key, icon, order)
		tabCount += 1
		local button = paint(text("TextButton", {
			Text = "", BackgroundTransparency = 1, AutoButtonColor = false,
			Size = UDim2.new(1, 0, 0, 34), LayoutOrder = order or tabCount, Parent = sidebar,
		}), "BackgroundColor3", "item")
		corner(8).Parent = button
		local marker = create("Frame", { Size = UDim2.fromOffset(3, 16), Position = UDim2.fromOffset(0, 9), BackgroundColor3 = ACCENT, BorderSizePixel = 0, Visible = false, Parent = button }, { corner(2) })
		local label = text("TextLabel", { Text = title or "", TextSize = 13, Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(40, 0), Parent = button })
		if key then localize(label, key) end
		if icon then
			create("ImageLabel", { Image = icon, BackgroundTransparency = 1, Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(13, 8), Parent = button })
		else
			local badge = create("Frame", { Size = UDim2.fromOffset(22, 22), Position = UDim2.fromOffset(11, 6), BackgroundColor3 = ACCENT, BackgroundTransparency = 0.8, BorderSizePixel = 0, Parent = button }, { corner(6) })
			local initial = text("TextLabel", { Text = "", TextSize = 12, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, Parent = badge })
			local glyphs = { settings = "⚙", config = "💾", profile = "👤", about = "★" }
			initial.Text = glyphs[key] or string.upper(string.sub(title or "?", 1, 1))
		end
		local page = create("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = pages,
		}, { list(8), padding(14) })
		local heading = text("TextLabel", { Text = title or "", TextSize = 20, Size = UDim2.new(1, -4, 0, 28), LayoutOrder = 0, Parent = page })
		if key then localize(heading, key) end
		local tab = setmetatable({ page = page, marker = marker, button = button, id = title or key, order = 0 }, Tab)
		table.insert(tabs, tab)
		connect(button.MouseButton1Click, function() selectTab(tab) end)
		return tab
	end

	local function nextOrder(tab)
		tab.order += 1
		return tab.order
	end

	local function row(tab, info, height, className, plain)
		local described = not plain and info.Description ~= nil and info.Description ~= ""
		height = height or 42
		if described then height = math.max(height, 56) end
		local frame = create(className or "Frame", {
			Size = UDim2.new(1, -4, 0, height), LayoutOrder = nextOrder(tab), BorderSizePixel = 0, Parent = tab.page,
		}, { corner(10) })
		if className == "TextButton" then
			frame.Text = ""
			frame.AutoButtonColor = false
		end
		paint(frame, "BackgroundColor3", "item")
		local stroke = paint(create("UIStroke", { Thickness = 1, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = frame }), "Color", "stroke")
		connect(frame.MouseEnter, function() tween(stroke, 0.15, { Transparency = 0 }) end)
		connect(frame.MouseLeave, function() tween(stroke, 0.15, { Transparency = 0.5 }) end)
		local top = described and 9 or (plain and 6 or math.floor((height - 20) / 2))
		local label = text("TextLabel", { Text = info.Title or "", Size = UDim2.new(0.55, -14, 0, 20), Position = UDim2.fromOffset(14, top), Parent = frame })
		if info.Key then localize(label, info.Key, info.Prefix) end
		if described then
			paint(text("TextLabel", { Text = info.Description, TextSize = 11, Size = UDim2.new(0.55, -14, 0, 16), Position = UDim2.fromOffset(14, 31), Parent = frame }), "TextColor3", "muted")
		end
		return frame, label, height
	end

	local function register(tab, info, control)
		if info.NoSave then return nil end
		local flag = info.Flag or (tostring(tab.id) .. "/" .. tostring(info.Title))
		Controls[flag] = control
		return flag
	end

	local function commit(flag, value)
		if flag then
			Flags[flag] = value
			autoSave()
		end
	end

	function Tab:AddSection(info)
		local label = text("TextLabel", { Text = info.Name or "", TextSize = 12, Size = UDim2.new(1, -4, 0, 20), LayoutOrder = nextOrder(self), Parent = self.page })
		if info.Key then localize(label, info.Key) end
		return label
	end

	function Tab:AddParagraph(info)
		local height = info.Height or 58
		local frame = row(self, info, height, nil, true)
		local body = paint(text("TextLabel", { Text = info.Description or "", TextSize = 12, TextWrapped = true, Size = UDim2.new(1, -28, 0, height - 34), Position = UDim2.fromOffset(14, 28), Parent = frame }), "TextColor3", "muted")
		if info.DescriptionKey then localize(body, info.DescriptionKey) end
		return body
	end

	function Tab:AddButton(info)
		local frame, label = row(self, info, nil, "TextButton")
		text("TextLabel", { Text = "›", TextSize = 22, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0, 20, 1, 0), Position = UDim2.new(1, -34, 0, 0), Parent = frame })
		connect(frame.MouseButton1Click, function() run(info.Callback) end)
		return frame, label
	end

	function Tab:AddToggle(info)
		local frame = row(self, info, nil, "TextButton")
		local track = create("Frame", { Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -50, 0.5, -9), BorderSizePixel = 0, Parent = frame }, { corner(9) })
		local knob = create("Frame", { Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = track }, { corner(7) })
		local control = { value = info.Default == true }
		control.redraw = function()
			track.BackgroundColor3 = control.value and ACCENT or palette("stroke")
			knob.Position = control.value and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
		end
		local flag = register(self, info, control)
		Controls[flag or control] = control
		function control.set(value)
			if type(value) ~= "boolean" then return end
			control.value = value
			control.redraw()
			commit(flag, value)
			run(info.Callback, value)
		end
		control.redraw()
		if flag and type(Flags[flag]) == "boolean" then control.set(Flags[flag]) end
		connect(frame.MouseButton1Click, function() control.set(not control.value) end)
		return control
	end

	function Tab:AddSlider(info)
		local minimum, maximum = info.MinValue or 0, info.MaxValue or 100
		local factor = info.AllowDecimals and 10 ^ (info.DecimalAmount or 2) or 1
		local frame, _, height = row(self, info, info.Description and 68 or 54, nil, info.Description == nil)
		local number = text("TextLabel", { Text = "", TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0, 70, 0, 30), Position = UDim2.new(1, -82, 0, 2), Parent = frame })
		local track = paint(create("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, -24, 0, 6), Position = UDim2.fromOffset(12, height - 13), BorderSizePixel = 0, Parent = frame }, { corner(3) }), "BackgroundColor3", "stroke")
		local fill = create("Frame", { BackgroundColor3 = ACCENT, BorderSizePixel = 0, Parent = track }, { corner(3) })
		local control = {}
		local function show(value)
			control.value = value
			number.Text = tostring(value)
			fill.Size = UDim2.fromScale(maximum > minimum and (value - minimum) / (maximum - minimum) or 0, 1)
		end
		local function clean(value)
			return math.clamp(math.floor(value * factor + 0.5) / factor, minimum, maximum)
		end
		local flag = register(self, info, control)
		function control.set(value)
			if type(value) ~= "number" or value ~= value then return end
			show(clean(value))
			commit(flag, control.value)
			run(info.Callback, control.value)
		end
		show(clean(info.Default or minimum))
		if flag and type(Flags[flag]) == "number" then control.set(Flags[flag]) end

		local sliding = false
		local function fromInput(input)
			local ratio = math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			local value = clean(minimum + ratio * (maximum - minimum))
			if value ~= control.value then control.set(value) end
		end
		connect(track.InputBegan, function(input)
			if isPress(input) then
				sliding = true
				fromInput(input)
			end
		end)
		connect(InputService.InputChanged, function(input)
			if sliding and isMove(input) then fromInput(input) end
		end)
		connect(InputService.InputEnded, function(input)
			if isPress(input) then sliding = false end
		end)
		return control
	end

	function Tab:AddInput(info)
		local frame, _, height = row(self, info)
		local box = paint(text("TextBox", { Text = info.Default or "", PlaceholderText = info.Placeholder or "...", ClearTextOnFocus = false, BackgroundTransparency = 0, Size = UDim2.new(0.45, -12, 0, 26), Position = UDim2.new(0.55, 0, 0, (height - 26) / 2), ClipsDescendants = true, TextXAlignment = Enum.TextXAlignment.Center, Parent = frame }), "BackgroundColor3", "panel")
		corner(6).Parent = box
		local control = {}
		local flag = register(self, info, control)
		function control.set(value)
			if type(value) ~= "string" then return end
			box.Text = value
			commit(flag, value)
			run(info.Callback, value)
		end
		function control.get() return box.Text end
		if flag and type(Flags[flag]) == "string" then control.set(Flags[flag]) end
		connect(box.FocusLost, function() control.set(box.Text) end)
		return control
	end

	function Tab:AddKeybind(info)
		local frame = row(self, info, nil, "TextButton")
		local label = text("TextLabel", { Text = "-", TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0.4, 0, 1, 0), Position = UDim2.new(0.6, -12, 0, 0), Parent = frame })
		local control, waiting = {}, false
		local flag = register(self, info, control)
		-- Callback receives the chosen Enum.KeyCode.
		function control.set(name)
			local ok, code = pcall(function() return Enum.KeyCode[name] end)
			if not ok then return end
			label.Text = name
			commit(flag, name)
			run(info.Callback, code)
		end
		if flag and type(Flags[flag]) == "string" then control.set(Flags[flag]) end
		connect(frame.MouseButton1Click, function()
			waiting, capturing = true, true
			label.Text = "..."
		end)
		connect(InputService.InputBegan, function(input)
			if waiting and input.UserInputType == Enum.UserInputType.Keyboard then
				waiting = false
				-- Deferred so the window toggle handler ignores this same key press.
				task.defer(function() capturing = false end)
				control.set(input.KeyCode.Name)
			end
		end)
		return control
	end

	-- Options may be an array of values or a { [label] = value } table.
	function Tab:AddDropdown(info)
		local frame, _, height = row(self, info)
		local head = paint(text("TextButton", { Text = "▼", BackgroundTransparency = 0, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(0.45, -12, 0, 26), Position = UDim2.new(0.55, 0, 0, (height - 26) / 2), Parent = frame }), "BackgroundColor3", "panel")
		corner(6).Parent = head
		local menu = create("ScrollingFrame", { Size = UDim2.new(1, -16, 0, 110), Position = UDim2.fromOffset(8, height + 2), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = frame }, { list(3) })
		local control, values, labels, buttons = {}, {}, {}, {}
		local flag = register(self, info, control)

		local function open(state)
			menu.Visible = state
			frame.Size = UDim2.new(1, -4, 0, state and height + 120 or height)
		end
		function control.set(label)
			if values[label] == nil then return end
			control.value = label
			head.Text = label .. "  ▼"
			commit(flag, label)
			run(info.Callback, values[label])
		end
		function control.refresh(options_, selected)
			for _, button in ipairs(buttons) do
				themed[button], texts[button] = nil, nil
				button:Destroy()
			end
			table.clear(values)
			table.clear(labels)
			table.clear(buttons)
			for key, value in pairs(options_) do
				local label = type(key) == "number" and tostring(value) or tostring(key)
				values[label] = value
				table.insert(labels, label)
			end
			if #options_ > 0 then
				table.clear(labels)
				for _, value in ipairs(options_) do table.insert(labels, tostring(value)) end
			else
				table.sort(labels)
			end
			for index, label in ipairs(labels) do
				local button = paint(text("TextButton", { Text = label, TextSize = 13, BackgroundTransparency = 0, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, -6, 0, 24), LayoutOrder = index, Parent = menu }), "BackgroundColor3", "panel")
				corner(5).Parent = button
				table.insert(buttons, button)
				button.MouseButton1Click:Connect(function()
					open(false)
					control.set(label)
				end)
			end
			control.value = selected
			head.Text = (selected or "") .. "  ▼"
		end
		control.refresh(info.Options or {}, info.Default)
		if flag and type(Flags[flag]) == "string" then control.set(Flags[flag]) end
		connect(head.MouseButton1Click, function() open(not menu.Visible) end)
		return control
	end

	local function addSwatches(tab, key, colors, settingName)
		tab:AddSection({ Key = key })
		local holder = create("Frame", { Size = UDim2.new(1, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nextOrder(tab), Parent = tab.page }, {
			create("UIGridLayout", { CellSize = UDim2.fromOffset(24, 24), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		local marks = {}
		for index, value in ipairs(colors) do
			local swatch = create("TextButton", { Text = "", BackgroundColor3 = hex(value), BorderSizePixel = 0, LayoutOrder = index, Parent = holder }, { corner(6) })
			marks[index] = create("UIStroke", { Color = ACCENT, Thickness = 2, Enabled = Settings[settingName] == index, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = swatch })
			connect(swatch.MouseButton1Click, function()
				Settings[settingName] = index
				saveSettings()
				refreshAll()
			end)
		end
		Controls[settingName] = { redraw = function()
			for index, mark in ipairs(marks) do mark.Enabled = Settings[settingName] == index end
		end }
	end

	-- Public API
	function Window:AddTabSection(info)
		local order = (info.Order or 1) * 100
		sections[info.Name] = { order = order, count = 0 }
		sidebarHeading(info.Name, order)
	end

	function Window:CreateTab(info)
		info = info or {}
		local section = sections[info.Section]
		local tab = makeTab(info.Title, nil, info.Icon)
		if section then
			section.count += 1
			tab.button.LayoutOrder = section.order + section.count
		else
			tab.button.LayoutOrder = 500 + tabCount
		end
		if tabCount == 1 then selectTab(tab) end
		return tab
	end
	Window.AddTab = Window.CreateTab

	local transparencyTargets = { main, side }
	function Window:SetSetting(setting, value)
		if setting == "Size" then
			size = value
			main.Size = value
		elseif setting == "Transparency" then
			for _, object in ipairs(transparencyTargets) do object.BackgroundTransparency = value end
		elseif setting == "Keybind" then
			toggleKey = value
		elseif setting == "Blur" then
			if value and not blur and Blur then blur = Blur.new(12) end
			if blur then blur:SetEnabled(value == true) end
		else
			warn("[Gecko Hub] Unknown setting: " .. tostring(setting))
		end
	end

	-- Alternative style: Window:AddButton({ Tab = tab, ... })
	for _, name in ipairs({ "AddSection", "AddParagraph", "AddButton", "AddToggle", "AddSlider", "AddInput", "AddKeybind", "AddDropdown" }) do
		Window[name] = function(_, info)
			return info.Tab[name](info.Tab, info)
		end
	end

	-- Built-in tabs sit below the user tabs.
	sidebarHeading("Gecko", 900)
	local settingsTab = makeTab(nil, "settings", nil, 901)
	local configTab = makeTab(nil, "config", nil, 902)
	local profileTab = makeTab(nil, "profile", nil, 903)
	local aboutTab = makeTab(nil, "about", nil, 904)
	tabCount = 0

	-- Settings
	local function settingToggle(key, name)
		settingsTab:AddToggle({ Key = key, NoSave = true, Default = Settings[name], Callback = function(value)
			Settings[name] = value
			saveSettings()
		end })
	end

	addSwatches(settingsTab, "background", Backgrounds, "Background")
	addSwatches(settingsTab, "textColor", TextColors, "TextColor")

	local fontControl = settingsTab:AddDropdown({ Key = "font", NoSave = true, Options = FontNames, Default = Settings.Font, Callback = function(value)
		Settings.Font = value
		saveSettings()
		refreshAll()
	end })

	local currentLanguage
	for name, code in pairs(LanguageCodes) do
		if code == Settings.Language then currentLanguage = name end
	end
	local languageControl = settingsTab:AddDropdown({ Key = "language", NoSave = true, Options = LanguageNames, Default = currentLanguage, Callback = function(value)
		Settings.Language = LanguageCodes[value]
		saveSettings()
		refreshAll()
	end })

	settingToggle("notifications", "Notifications")
	settingsTab:AddSlider({ Key = "notifTime", NoSave = true, MinValue = 1, MaxValue = 15, Default = Settings.NotifTime, Callback = function(value)
		Settings.NotifTime = value
		saveSettings()
	end })
	settingToggle("clickSkip", "ClickSkip")
	settingToggle("loadingUI", "LoadingUI")

	local locked = row(settingsTab, { Key = "autoSave", Prefix = "🔒 " })
	text("TextLabel", { Text = "ON", TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0, 50, 1, 0), Position = UDim2.new(1, -62, 0, 0), Parent = locked })

	settingsTab:AddButton({ Key = "reset", Callback = function()
		for _, name in ipairs({ "Background", "TextColor", "Font", "Language" }) do
			Settings[name] = Defaults[name]
		end
		fontControl.refresh(FontNames, Settings.Font)
		for name, code in pairs(LanguageCodes) do
			if code == Settings.Language then languageControl.refresh(LanguageNames, name) end
		end
		saveSettings()
		refreshAll()
	end })

	-- Config
	if not HasFiles then configTab:AddSection({ Key = "noFiles" }) end

	local nameBox = configTab:AddInput({ Key = "configName", NoSave = true, Default = "untitled" })
	local picker

	local function applyConfig(name)
		local data = readData(configPath(name))
		if not data then return false end
		for flag, value in pairs(data) do
			Flags[flag] = value
			local control = Controls[flag]
			if control and control.set then control.set(value) end
		end
		autoSave()
		return true
	end

	local function refreshConfigs()
		picker.refresh(listConfigs(), Settings.Config)
	end

	local function choose(name)
		Settings.Config = cleanName(name)
		saveSettings()
		refreshConfigs()
	end

	configTab:AddButton({ Key = "create", Callback = function()
		local name = cleanName(nameBox.get())
		local taken = readData(configPath(name)) ~= nil
		if not taken and writeData(configPath(name), Flags) then
			choose(name)
			report(true, name .. ".txt")
		else
			report(false, name .. ".txt")
		end
	end })

	picker = configTab:AddDropdown({ Key = "selectConfig", NoSave = true, Options = listConfigs(), Default = Settings.Config, Callback = function(name)
		Settings.Config = name
		saveSettings()
		report(applyConfig(name), name .. ".txt")
	end })

	configTab:AddButton({ Key = "save", Callback = function()
		local ok = writeData(configPath(Settings.Config), Flags)
		refreshConfigs()
		report(ok, Settings.Config .. ".txt")
	end })

	local armed = 0
	configTab:AddButton({ Key = "delete", Callback = function()
		if os.clock() - armed > 3 then
			armed = os.clock()
			Window:Notify({ Title = T("confirm"), Description = Settings.Config .. ".txt", Duration = 3 })
			return
		end
		armed = 0
		local name = Settings.Config
		local ok = deleteConfig(name)
		refreshConfigs()
		report(ok, name .. ".txt")
	end })

	configTab:AddButton({ Key = "reload", Callback = function()
		refreshConfigs()
		report(applyConfig(Settings.Config), Settings.Config .. ".txt")
	end })

	configTab:AddParagraph({ Key = "jobId", Description = game.JobId ~= "" and game.JobId or "-" })
	configTab:AddButton({ Key = "copy", Callback = function()
		if typeof(setclipboard) == "function" then
			setclipboard(game.JobId)
			report(true, game.JobId)
		else
			report(false, "setclipboard")
		end
	end })

	-- Client teleports can be refused by Roblox; TeleportInitFailed reports why.
	local function teleport(action)
		local ok, message = pcall(action)
		if not ok then report(false, tostring(message)) end
	end
	connect(TeleportService.TeleportInitFailed, function(player, _, message)
		if player == LocalPlayer then report(false, message) end
	end)

	local jobBox = configTab:AddInput({ Title = "JobID", NoSave = true })
	configTab:AddButton({ Key = "joinJob", Callback = function()
		local jobId = jobBox.get():match("^%s*([%x%-]+)%s*$")
		if not jobId then return report(false, "JobID") end
		teleport(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, LocalPlayer) end)
	end })

	local placeBox = configTab:AddInput({ Title = "Place ID", NoSave = true })
	configTab:AddButton({ Key = "joinPlace", Callback = function()
		local placeId = tonumber(placeBox.get():match("^%s*(%d+)%s*$"))
		if not placeId then return report(false, "Place ID") end
		teleport(function() TeleportService:Teleport(placeId, LocalPlayer) end)
	end })

	local count = configTab:AddParagraph({ Key = "players" })
	local function updateCount()
		count.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
	end
	connect(Players.PlayerAdded, updateCount)
	connect(Players.PlayerRemoving, function() task.defer(updateCount) end)
	updateCount()

	-- Profile
	profileTab:AddParagraph({ Title = LocalPlayer.DisplayName, Description = "@" .. LocalPlayer.Name .. "  |  ID " .. LocalPlayer.UserId })
	local hint = profileTab:AddSection({ Key = "profileHint" })
	hint.TextSize = 11
	local viewport = paint(create("ViewportFrame", { Size = UDim2.new(1, -4, 0, 210), Active = true, BorderSizePixel = 0, LayoutOrder = nextOrder(profileTab), Parent = profileTab.page }, { corner(8) }), "BackgroundColor3", "panel")
	local world = create("WorldModel", { Parent = viewport })
	local view = create("Camera", { FieldOfView = 40, Parent = viewport })
	viewport.CurrentCamera = view

	local model, center, yaw, pitch, distance, pan = nil, Vector3.new(), 0, 0, 9, Vector2.new()

	local function updateCamera()
		if not model then return end
		local orbit = CFrame.new(center) * CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
		view.CFrame = orbit * CFrame.new(pan.X, pan.Y, distance)
	end

	local function loadAvatar()
		local character = LocalPlayer.Character
		if not character then return end
		local wasArchivable = character.Archivable
		character.Archivable = true
		local copy = character:Clone()
		character.Archivable = wasArchivable
		if not copy then return end
		for _, child in ipairs(copy:GetDescendants()) do
			if child:IsA("LuaSourceContainer") then child:Destroy() end
		end
		if model then model:Destroy() end
		model = copy
		model.Parent = world
		local pivot = model:GetPivot()
		center = pivot.Position
		yaw = math.atan2(pivot.LookVector.X, pivot.LookVector.Z)
		pitch, distance, pan = 0, 9, Vector2.new()
		updateCamera()
	end

	local mode, last
	connect(viewport.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			mode, last = "pan", input.Position
		elseif isPress(input) then
			mode, last = "rotate", input.Position
		end
		if mode then profileTab.page.ScrollingEnabled = false end
	end)
	connect(InputService.InputChanged, function(input)
		if mode and isMove(input) then
			local delta = input.Position - last
			last = input.Position
			if mode == "rotate" then
				yaw -= delta.X * 0.01
				pitch = math.clamp(pitch - delta.Y * 0.01, -1.2, 1.2)
			else
				pan += Vector2.new(-delta.X, delta.Y) * 0.01
			end
			updateCamera()
		end
	end)
	connect(InputService.InputEnded, function(input)
		if isPress(input) or input.UserInputType == Enum.UserInputType.MouseButton2 then
			mode = nil
			profileTab.page.ScrollingEnabled = true
		end
	end)
	connect(viewport.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			distance = math.clamp(distance - input.Position.Z, 4, 20)
			updateCamera()
		end
	end)
	-- Scrolling the page would also move while zooming, so it pauses over the avatar.
	connect(viewport.MouseEnter, function() profileTab.page.ScrollingEnabled = false end)
	connect(viewport.MouseLeave, function() profileTab.page.ScrollingEnabled = true end)

	-- Buttons cover touch screens, which have no wheel or right button.
	profileTab:AddButton({ Title = "Zoom +", Callback = function() distance = math.max(4, distance - 1.5) updateCamera() end })
	profileTab:AddButton({ Title = "Zoom -", Callback = function() distance = math.min(20, distance + 1.5) updateCamera() end })
	profileTab:AddButton({ Key = "refresh", Callback = loadAvatar })
	connect(LocalPlayer.CharacterAdded, function() task.delay(2, loadAvatar) end)
	task.spawn(loadAvatar)

	-- About Us
	create("ImageLabel", { Image = IconId, BackgroundTransparency = 1, Size = UDim2.fromOffset(80, 80), LayoutOrder = nextOrder(aboutTab), Parent = aboutTab.page }, { corner(16) })
	aboutTab:AddParagraph({ Title = "Gecko Hub", DescriptionKey = "aboutText" })
	aboutTab:AddParagraph({ Key = "owner", Description = "Nvrmorrow" })
	aboutTab:AddParagraph({ Key = "developer", Description = "WermdDevs" })
	aboutTab:AddParagraph({ Key = "developer", Description = "LTRSD3" })
	aboutTab:AddParagraph({ Key = "legalTitle", Prefix = "© ", DescriptionKey = "legalText", Height = 100 })
	aboutTab:AddSection({ Name = "© 2026 Nvrmorrow. All rights reserved. | Gecko Hub" })

	selectTab(settingsTab)
	-- The first user tab created afterwards takes over the selection.
	return Window
end

return Library
