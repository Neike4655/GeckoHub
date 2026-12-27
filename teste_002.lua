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

-- Files ------------------------------------------------------------------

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


-- Gecko Hub + Late LibraryUI integration
-- Original Gecko Hub data/locales/config helpers are retained above.
-- UI backend: https://raw.githubusercontent.com/lxte/lates-lib/main/Main.lua

-- Patch the original Late LibraryUI before loading it. These small fixes keep
-- its visual system intact while preventing stacked dropdown popups and
-- restricting window dragging to the top control strip.
local LibrarySource = game:HttpGet("https://raw.githubusercontent.com/lxte/lates-lib/main/Main.lua")
local function replaceLiteral(source, old, new, expected)
    local count = 0
    local startAt = 1
    while true do
        local first, last = string.find(source, old, startAt, true)
        if not first then break end
        source = string.sub(source, 1, first - 1) .. new .. string.sub(source, last + 1)
        startAt = first + #new
        count += 1
    end
    if expected and count ~= expected then
        warn("[Gecko Hub] LibraryUI patch count mismatch:", count, "expected", expected)
    end
    return source, count
end

LibrarySource = replaceLiteral(LibrarySource, "Drag(Window);", "Drag(Sidebar.Top);", 1)
LibrarySource = replaceLiteral(LibrarySource,
[[if Name == "Close" then
					Close()
				elseif Name == "Maximize" then]],
[[if Name == "Close" then
					if BlurEnabled and Blurs[Settings.Title] then
						pcall(function() Blurs[Settings.Title].root:Destroy() end)
						Blurs[Settings.Title] = nil
					end
					if Window and Window.Parent then Window:Destroy() end
					if Screen and Screen.Parent then Screen:Destroy() end
					Opened = false
					return
				elseif Name == "Maximize" then]], 1)
LibrarySource = replaceLiteral(LibrarySource,
[[if (Input == Setup.Keybind or Input.KeyCode == Setup.Keybind) and not Focused then
			Close()
		end]],
[[if Window.Parent and (Input == Setup.Keybind or Input.KeyCode == Setup.Keybind) and not Focused then
			Close()
		end]], 1)

-- The stock dropdown opens a new modal on every click. Keep exactly one modal:
-- clicking its own control closes it; choosing another control replaces it.
LibrarySource = replaceLiteral(LibrarySource,
[[function Options:AddDropdown(Settings: { Title: string, Description: string, Options: {}, Tab: Instance, Callback: any })]],
[[local ActiveDropdown = nil
	local ActiveDropdownOwner = nil
	function Options:AddDropdown(Settings: { Title: string, Description: string, Options: {}, Tab: Instance, Callback: any })]], 1)
LibrarySource = replaceLiteral(LibrarySource,
[[Connect(Dropdown.MouseButton1Click, function()
			local Example = Clone(Examples["DropdownExample"]);]],
[[Connect(Dropdown.MouseButton1Click, function()
			if ActiveDropdown then
				local Previous = ActiveDropdown
				local SameDropdown = ActiveDropdownOwner == Dropdown
				ActiveDropdown = nil
				ActiveDropdownOwner = nil
				Tween(BG, .2, { BackgroundTransparency = 1 })
				pcall(function() Animations:Close(Previous) end)
				task.delay(.3, function()
					if Previous and Previous.Parent then Destroy(Previous) end
				end)
				if SameDropdown then return end
			end
			local Example = Clone(Examples["DropdownExample"]);
			ActiveDropdown = Example
			ActiveDropdownOwner = Dropdown]], 1)
LibrarySource = replaceLiteral(LibrarySource,
[[Connect(Button.MouseButton1Click, function()
						Tween(BG, .25, { BackgroundTransparency = 1 });]],
[[Connect(Button.MouseButton1Click, function()
						if ActiveDropdown == Example then
							ActiveDropdown = nil
							ActiveDropdownOwner = nil
						end
						Tween(BG, .25, { BackgroundTransparency = 1 });]], 1)
LibrarySource = replaceLiteral(LibrarySource,
[[Connect(Button.MouseButton1Click, function() 
					local NewValue = not Selected.Value]],
[[Connect(Button.MouseButton1Click, function() 
					if ActiveDropdown == Example then
						ActiveDropdown = nil
						ActiveDropdownOwner = nil
					end
					local NewValue = not Selected.Value]], 1)

local LibraryUI = loadstring(LibrarySource)()

local Gecko = {}

local function makeTheme(settings)
    local background = hex(Backgrounds[settings.Background])
    local textColor = hex(TextColors[settings.TextColor])
    local light = (background.R * 0.299 + background.G * 0.587 + background.B * 0.114) > 0.6
    local toward = light and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)

    return {
        Primary = background,
        Secondary = background:Lerp(toward, 0.055),
        Component = background:Lerp(toward, 0.10),
        Interactables = background:Lerp(toward, 0.15),
        Tab = textColor:Lerp(background, 0.10),
        Title = textColor,
        Description = textColor:Lerp(background, 0.22),
        Shadow = Color3.new(0, 0, 0),
        Outline = background:Lerp(toward, 0.20),
        Icon = textColor,
    }
end

local function colorOptions(list)
    local options = {}
    for index, colorValue in ipairs(list) do
        options[string.format("%02d  #%06X", index, colorValue)] = index
    end
    return options
end

local function normalizeDropdownOptions(options)
    local normalized = {}
    for key, value in pairs(options or {}) do
        if type(key) == "number" then
            normalized[tostring(value)] = value
        else
            normalized[tostring(key)] = value
        end
    end
    return normalized
end

local function makeTabAdapter(window, tabInstance, tabName, Settings, Flags)
    local tab = { Instance = tabInstance, Name = tabName }

    function tab:AddSection(info)
        info = info or {}
        window:AddSection({
            Name = info.Name or (info.Key and Strings[Settings.Language][info.Key]) or "",
            Tab = tabInstance,
        })
    end

    function tab:AddParagraph(info)
        info = info or {}
        window:AddParagraph({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "",
            Description = info.Description or (info.DescriptionKey and Strings[Settings.Language][info.DescriptionKey]) or "",
            Tab = tabInstance,
        })
    end

    function tab:AddButton(info)
        info = info or {}
        return window:AddButton({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "Button",
            Description = info.Description or "",
            Tab = tabInstance,
            Callback = info.Callback or function() end,
        })
    end

    function tab:AddToggle(info)
        info = info or {}
        local flag = info.Flag or (tabName .. "/" .. tostring(info.Key or info.Title or "Toggle"))
        local saved = Flags[flag]
        return window:AddToggle({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "Toggle",
            Description = info.Description or "",
            Default = type(saved) == "boolean" and saved or (info.Default == true),
            Tab = tabInstance,
            Callback = function(value)
                Flags[flag] = value
                writeData(Root .. "/autosave.json", Flags)
                if info.Callback then info.Callback(value) end
            end,
        })
    end

    function tab:AddSlider(info)
        info = info or {}
        local flag = info.Flag or (tabName .. "/" .. tostring(info.Key or info.Title or "Slider"))
        local saved = Flags[flag]
        local minValue = info.MinValue or 0
        local maxValue = info.MaxValue or 100
        -- Late's native slider starts at zero. Offset values are translated here.
        local default = type(saved) == "number" and saved or (info.Default or minValue)
        return window:AddSlider({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "Slider",
            Description = info.Description or "",
            MaxValue = math.max(1, maxValue - minValue),
            AllowDecimals = info.AllowDecimals == true,
            DecimalAmount = info.DecimalAmount or 2,
            Tab = tabInstance,
            Callback = function(value)
                local actual = value + minValue
                Flags[flag] = actual
                writeData(Root .. "/autosave.json", Flags)
                if info.Callback then info.Callback(actual) end
            end,
        })
    end

    function tab:AddInput(info)
        info = info or {}
        local flag = info.Flag or (tabName .. "/" .. tostring(info.Key or info.Title or "Input"))
        local saved = Flags[flag]
        return window:AddInput({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "Input",
            Description = info.Description or "",
            Tab = tabInstance,
            Callback = function(value)
                Flags[flag] = value
                writeData(Root .. "/autosave.json", Flags)
                if info.Callback then info.Callback(value) end
            end,
        })
    end

    function tab:AddDropdown(info)
        info = info or {}
        local flag = info.Flag or (tabName .. "/" .. tostring(info.Key or info.Title or "Dropdown"))
        return window:AddDropdown({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "Dropdown",
            Description = info.Description or "",
            Options = normalizeDropdownOptions(info.Options or {}),
            Tab = tabInstance,
            Callback = function(value)
                Flags[flag] = value
                writeData(Root .. "/autosave.json", Flags)
                if info.Callback then info.Callback(value) end
            end,
        })
    end

    function tab:AddKeybind(info)
        info = info or {}
        return window:AddKeybind({
            Title = info.Title or (info.Key and Strings[Settings.Language][info.Key]) or "Keybind",
            Description = info.Description or "",
            Tab = tabInstance,
            Callback = function(inputObject)
                if info.Callback then
                    info.Callback(inputObject and inputObject.KeyCode or inputObject)
                end
            end,
        })
    end

    return tab
end

function Gecko:CreateWindow(options)
    options = options or {}

    local stored = readData(Root .. "/settings.json") or {}
    local Settings = {}
    for key, default in pairs(Defaults) do
        Settings[key] = type(stored[key]) == type(default) and stored[key] or default
    end
    if not Strings[Settings.Language] then Settings.Language = Defaults.Language end
    if not Backgrounds[Settings.Background] then Settings.Background = Defaults.Background end
    if not TextColors[Settings.TextColor] then Settings.TextColor = Defaults.TextColor end
    if not table.find(FontNames, Settings.Font) then Settings.Font = Defaults.Font end

    local Flags = readData(Root .. "/autosave.json") or {}
    local window
    local function saveSettings()
        writeData(Root .. "/settings.json", Settings)
    end
    local function notify(title, description, duration)
        if window then
            window:Notify({
                Title = title or "Gecko Hub",
                Description = description or "",
                Duration = duration or Settings.NotifTime,
            })
        end
    end
    local function report(ok, detail)
        notify(ok and Strings[Settings.Language].done or Strings[Settings.Language].failed,
            tostring(detail or ""), Settings.NotifTime)
    end

    if Settings.LoadingUI then
        local loadingGui = Instance.new("ScreenGui")
        loadingGui.Name = "GeckoHubLoading"
        loadingGui.IgnoreGuiInset = true
        loadingGui.ResetOnSpawn = false
        local parent = LocalPlayer:WaitForChild("PlayerGui")
        loadingGui.Parent = parent
        local panel = Instance.new("Frame")
        panel.Size = UDim2.fromOffset(320, 190)
        panel.Position = UDim2.fromScale(0.5, 0.5)
        panel.AnchorPoint = Vector2.new(0.5, 0.5)
        panel.BackgroundColor3 = hex(Backgrounds[Settings.Background])
        panel.BorderSizePixel = 0
        panel.Parent = loadingGui
        Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
        local heading = Instance.new("TextLabel")
        heading.BackgroundTransparency = 1
        heading.Size = UDim2.new(1, -24, 0, 32)
        heading.Position = UDim2.fromOffset(12, 24)
        heading.Font = Enum.Font.GothamBold
        heading.TextSize = 19
        heading.TextColor3 = hex(TextColors[Settings.TextColor])
        heading.Text = options.Title or "Gecko Hub"
        heading.Parent = panel
        local status = Instance.new("TextLabel")
        status.BackgroundTransparency = 1
        status.Size = UDim2.new(1, -24, 0, 24)
        status.Position = UDim2.fromOffset(12, 91)
        status.Font = Enum.Font.Gotham
        status.TextSize = 12
        status.TextColor3 = hex(TextColors[Settings.TextColor])
        status.Text = ""
        status.Parent = panel
        local track = Instance.new("Frame")
        track.Size = UDim2.new(1, -40, 0, 5)
        track.Position = UDim2.fromOffset(20, 137)
        track.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
        track.BorderSizePixel = 0
        track.Parent = panel
        Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
        local fill = Instance.new("Frame")
        fill.Size = UDim2.fromScale(0, 1)
        fill.BackgroundColor3 = ACCENT
        fill.BorderSizePixel = 0
        fill.Parent = track
        Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
        for index, key in ipairs({ "loadLang", "loadFonts", "loadSave", "loadColors" }) do
            status.Text = Strings[Settings.Language][key]
            TweenService:Create(fill, TweenInfo.new(0.22), { Size = UDim2.fromScale(index / 4, 1) }):Play()
            task.wait(0.24)
        end
        loadingGui:Destroy()
    end

    window = LibraryUI:CreateWindow({
        Title = options.Title or "Gecko Hub",
        Theme = "Dark",
        Size = options.Size or UDim2.fromOffset(640, 430),
        Transparency = options.Transparency or 0.05,
        Blurring = options.Blurring ~= false,
        MinimizeKeybind = options.MinimizeKeybind or Enum.KeyCode.LeftControl,
    })
    window:SetTheme(makeTheme(Settings))

    local function findLateScreen()
        local containers = {
            game:GetService("CoreGui"),
            LocalPlayer:FindFirstChildOfClass("PlayerGui"),
        }
        for _, container in ipairs(containers) do
            if container then
                for _, child in ipairs(container:GetChildren()) do
                    if child:FindFirstChild("Components") and child:FindFirstChild("Main") then
                        return child
                    end
                end
            end
        end
        return nil
    end

    local function applyFont(fontName)
        local ok, font = pcall(function() return Enum.Font[fontName] end)
        if not ok or not font then
            warn("[Gecko Hub] Fonte inválida: " .. tostring(fontName))
            return
        end
        local function applyPass()
            local screen = findLateScreen()
            if not screen then return end
            for _, object in ipairs(screen:GetDescendants()) do
                if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
                    pcall(function() object.Font = font end)
                end
            end
        end
        applyPass()
        task.defer(applyPass)
        task.delay(0.15, applyPass)
    end

    local lateNotify = window.Notify
    window.Notify = function(self, info)
        if not Settings.Notifications then return end
        local screen = findLateScreen()
        local tray = screen and screen:FindFirstChild("Frame")
        local previous = {}
        if tray then
            for _, child in ipairs(tray:GetChildren()) do previous[child] = true end
        end
        local result = lateNotify(self, info)
        if Settings.ClickSkip and tray then
            task.defer(function()
                for _, notification in ipairs(tray:GetChildren()) do
                    if notification.Name == "Notification" and not previous[notification] then
                        notification.Active = true
                        notification.InputBegan:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseButton1
                                or input.UserInputType == Enum.UserInputType.Touch then
                                notification:Destroy()
                            end
                        end)
                    end
                end
            end)
        end
        return result
    end
    applyFont(Settings.Font)

    -- Accept both Late's native Tab Instance and Gecko's adapter object.
    for _, methodName in ipairs({ "AddSection", "AddParagraph", "AddButton", "AddToggle", "AddSlider", "AddInput", "AddDropdown", "AddKeybind" }) do
        local nativeMethod = window[methodName]
        window[methodName] = function(self, info)
            info = info or {}
            if type(info.Tab) == "table" and info.Tab.Instance then
                info.Tab = info.Tab.Instance
            end
            return nativeMethod(self, info)
        end
    end

    local sections = {}

    local lateAddTab = window.AddTab
    local function createTab(title, key, icon, section)
        local actualTitle = title or (key and Strings[Settings.Language][key]) or "Tab"
        local instance = lateAddTab(window, {
            Title = actualTitle,
            Icon = icon,
            Section = section or "Gecko",
        })
        return makeTabAdapter(window, instance, actualTitle, Settings, Flags)
    end

    -- Late's section API is used directly; Gecko's wrapper keeps the old call style.
    window:AddTabSection({ Name = "Gecko", Order = 90 })

    -- Keep the familiar Gecko Hub API for custom tabs.
    function window:CreateTab(info)
        info = info or {}
        return createTab(info.Title, nil, info.Icon, info.Section)
    end
    window.AddTab = window.CreateTab


    -- Settings tab
    local settingsTab = createTab(nil, "settings", nil, "Gecko")
    -- Inline color pickers: one reusable panel per control, never stacked modals.
    local activePalette = nil
    local refreshColorPickers = {}
    local function addColorPicker(title, colors, settingName, layoutOrder)
        local holder = Instance.new("Frame")
        holder.Name = "Gecko" .. settingName .. "Picker"
        holder.BackgroundTransparency = 1
        holder.BorderSizePixel = 0
        holder.Size = UDim2.new(1, -12, 0, 0)
        holder.AutomaticSize = Enum.AutomaticSize.Y
        holder.LayoutOrder = layoutOrder
        holder.Parent = settingsTab.Instance

        local stack = Instance.new("UIListLayout")
        stack.FillDirection = Enum.FillDirection.Vertical
        stack.SortOrder = Enum.SortOrder.LayoutOrder
        stack.Padding = UDim.new(0, 5)
        stack.Parent = holder

        local trigger = Instance.new("TextButton")
        trigger.Name = "OpenPalette"
        trigger.Size = UDim2.new(1, 0, 0, 34)
        trigger.BackgroundColor3 = Color3.fromRGB(38, 40, 45)
        trigger.BorderSizePixel = 0
        trigger.AutoButtonColor = true
        trigger.Font = Enum.Font.GothamMedium
        trigger.TextSize = 13
        trigger.TextColor3 = Color3.fromRGB(240, 240, 240)
        trigger.TextXAlignment = Enum.TextXAlignment.Left
        trigger.Parent = holder
        Instance.new("UICorner", trigger).CornerRadius = UDim.new(0, 7)
        local triggerPadding = Instance.new("UIPadding")
        triggerPadding.PaddingLeft = UDim.new(0, 10)
        triggerPadding.PaddingRight = UDim.new(0, 10)
        triggerPadding.Parent = trigger

        local panel = Instance.new("Frame")
        panel.Name = "PalettePanel"
        panel.Size = UDim2.new(1, 0, 0, 0)
        panel.AutomaticSize = Enum.AutomaticSize.None
        panel.BackgroundColor3 = Color3.fromRGB(29, 31, 35)
        panel.BorderSizePixel = 0
        panel.Visible = false
        panel.Parent = holder
        Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 7)
        local panelPadding = Instance.new("UIPadding")
        panelPadding.PaddingTop = UDim.new(0, 8)
        panelPadding.PaddingBottom = UDim.new(0, 8)
        panelPadding.PaddingLeft = UDim.new(0, 8)
        panelPadding.PaddingRight = UDim.new(0, 8)
        panelPadding.Parent = panel

        local grid = Instance.new("UIGridLayout")
        grid.CellSize = UDim2.fromOffset(25, 25)
        grid.CellPadding = UDim2.fromOffset(6, 6)
        grid.SortOrder = Enum.SortOrder.LayoutOrder
        grid.Parent = panel

        local selectedMarks = {}
        local function setPaletteOpen(isOpen)
            panel.Visible = isOpen
            if isOpen then
                panel.AutomaticSize = Enum.AutomaticSize.Y
            else
                panel.AutomaticSize = Enum.AutomaticSize.None
                panel.Size = UDim2.new(1, 0, 0, 0)
            end
        end
        local function refreshPicker()
            local index = Settings[settingName]
            local colorValue = colors[index]
            trigger.Text = "   " .. title .. "     #" .. string.format("%06X", colorValue) .. "     " .. (panel.Visible and "▲" or "▼")
            trigger.TextColor3 = hex(TextColors[Settings.TextColor])
            trigger.BackgroundColor3 = hex(Backgrounds[Settings.Background]):Lerp(Color3.new(1, 1, 1), 0.08)
            for i, mark in ipairs(selectedMarks) do
                mark.Enabled = i == index
            end
        end
        table.insert(refreshColorPickers, refreshPicker)

        for index, colorValue in ipairs(colors) do
            local swatch = Instance.new("TextButton")
            swatch.Name = "Color" .. index
            swatch.LayoutOrder = index
            swatch.Size = UDim2.fromOffset(25, 25)
            swatch.BackgroundColor3 = hex(colorValue)
            swatch.BorderSizePixel = 0
            swatch.Text = ""
            swatch.AutoButtonColor = true
            swatch.Parent = panel
            Instance.new("UICorner", swatch).CornerRadius = UDim.new(0, 5)
            local mark = Instance.new("UIStroke")
            mark.Color = ACCENT
            mark.Thickness = 2
            mark.Enabled = Settings[settingName] == index
            mark.Parent = swatch
            selectedMarks[index] = mark
            swatch.MouseButton1Click:Connect(function()
                Settings[settingName] = index
                saveSettings()
                window:SetTheme(makeTheme(Settings))
                if activePalette == panel then activePalette = nil end
                setPaletteOpen(false)
                for _, refresh in ipairs(refreshColorPickers) do refresh() end
            end)
        end

        trigger.MouseButton1Click:Connect(function()
            if activePalette and activePalette ~= panel then
                local oldPanel = activePalette
                oldPanel.Visible = false
                oldPanel.AutomaticSize = Enum.AutomaticSize.None
                oldPanel.Size = UDim2.new(1, 0, 0, 0)
                local oldHolder = activePalette.Parent
                if oldHolder then
                    local oldButton = oldHolder:FindFirstChild("OpenPalette")
                    if oldButton then
                        oldButton.Text = oldButton.Text:gsub("%s*▲$", " ▼")
                    end
                end
            end
            if panel.Visible then
                setPaletteOpen(false)
                if activePalette == panel then activePalette = nil end
            else
                setPaletteOpen(true)
                activePalette = panel
            end
            refreshPicker()
        end)
        refreshPicker()
    end

    addColorPicker(Strings[Settings.Language].background, Backgrounds, "Background", -20)
    addColorPicker(Strings[Settings.Language].textColor, TextColors, "TextColor", -19)
    settingsTab:AddDropdown({
        Title = Strings[Settings.Language].font,
        Options = normalizeDropdownOptions(FontNames),
        Default = Settings.Font,
        Callback = function(value)
            Settings.Font = value
            saveSettings()
            applyFont(value)
        end,
    })
    settingsTab:AddDropdown({
        Title = Strings[Settings.Language].language,
        Options = normalizeDropdownOptions(LanguageNames),
        Default = (function()
            for name, code in pairs(LanguageCodes) do
                if code == Settings.Language then return name end
            end
            return "Português (BR)"
        end)(),
        Callback = function(value)
            Settings.Language = LanguageCodes[value] or Defaults.Language
            saveSettings()
            notify("Gecko Hub", "Idioma salvo. Reexecute para atualizar todos os textos.")
        end,
    })
    settingsTab:AddToggle({
        Title = Strings[Settings.Language].notifications,
        Default = Settings.Notifications,
        Callback = function(value)
            Settings.Notifications = value
            saveSettings()
        end,
    })
    settingsTab:AddSlider({
        Title = Strings[Settings.Language].notifTime,
        MinValue = 1, MaxValue = 15, Default = Settings.NotifTime,
        Callback = function(value)
            Settings.NotifTime = value
            saveSettings()
        end,
    })
    settingsTab:AddToggle({
        Title = Strings[Settings.Language].clickSkip,
        Default = Settings.ClickSkip,
        Callback = function(value)
            Settings.ClickSkip = value
            saveSettings()
        end,
    })
    settingsTab:AddToggle({
        Title = Strings[Settings.Language].loadingUI,
        Default = Settings.LoadingUI,
        Callback = function(value)
            Settings.LoadingUI = value
            saveSettings()
        end,
    })
    settingsTab:AddParagraph({
        Title = "🔒 " .. Strings[Settings.Language].autoSave,
        Description = "ON  •  Auto Save permanece ativado.",
    })
    settingsTab:AddButton({
        Title = Strings[Settings.Language].reset,
        Callback = function()
            for key, value in pairs(Defaults) do Settings[key] = value end
            saveSettings()
            notify("Gecko Hub", "Configurações restauradas. Reexecute para aplicar tudo.")
        end,
    })

    -- Config tab
    local configTab = createTab(nil, "config", nil, "Gecko")
    local configName = "untitled"
    configTab:AddInput({
        Title = Strings[Settings.Language].configName,
        Callback = function(value) configName = cleanName(value) end,
    })
    local selectedConfig = Settings.Config or "untitled"
    local function configNames()
        local names = listConfigs()
        if #names == 0 then names = { "untitled" } end
        return names
    end
    configTab:AddDropdown({
        Title = Strings[Settings.Language].selectConfig,
        Options = normalizeDropdownOptions(configNames()),
        Default = selectedConfig,
        Callback = function(value)
            selectedConfig = cleanName(value)
            Settings.Config = selectedConfig
            saveSettings()
        end,
    })
    configTab:AddButton({
        Title = Strings[Settings.Language].create,
        Callback = function()
            local path = configPath(configName)
            if readData(path) then
                report(false, configName .. ".txt já existe")
                return
            end
            local ok = writeData(path, Flags)
            if ok then
                selectedConfig = configName
                Settings.Config = selectedConfig
                saveSettings()
            end
            report(ok, configName .. ".txt")
        end,
    })
    configTab:AddButton({
        Title = Strings[Settings.Language].save,
        Callback = function()
            local ok = writeData(configPath(selectedConfig), Flags)
            report(ok, selectedConfig .. ".txt")
        end,
    })
    local deleteArmed = false
    configTab:AddButton({
        Title = Strings[Settings.Language].delete,
        Callback = function()
            if not deleteArmed then
                deleteArmed = true
                notify(Strings[Settings.Language].confirm, selectedConfig .. ".txt", 3)
                task.delay(3, function() deleteArmed = false end)
                return
            end
            deleteArmed = false
            report(deleteConfig(selectedConfig), selectedConfig .. ".txt")
        end,
    })
    configTab:AddButton({
        Title = Strings[Settings.Language].reload,
        Callback = function()
            local data = readData(configPath(selectedConfig))
            if not data then
                report(false, selectedConfig .. ".txt")
                return
            end
            table.clear(Flags)
            for flag, value in pairs(data) do Flags[flag] = value end
            writeData(Root .. "/autosave.json", Flags)
            report(true, selectedConfig .. ".txt carregado. Reexecute para reaplicar controles.")
        end,
    })
    configTab:AddParagraph({
        Title = Strings[Settings.Language].jobId,
        Description = game.JobId ~= "" and game.JobId or "-",
    })
    configTab:AddButton({
        Title = Strings[Settings.Language].copy,
        Callback = function()
            if typeof(setclipboard) == "function" then
                setclipboard(game.JobId)
                report(true, game.JobId)
            else
                report(false, "setclipboard indisponível")
            end
        end,
    })
    local jobIdValue = ""
    configTab:AddInput({ Title = "JobID", Callback = function(value) jobIdValue = value end })
    configTab:AddButton({
        Title = Strings[Settings.Language].joinJob,
        Callback = function()
            local jobId = jobIdValue:match("^%s*(.-)%s*$")
            if jobId == "" then return report(false, "JobID") end
            local ok, err = pcall(function()
                TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, LocalPlayer)
            end)
            if not ok then report(false, err) end
        end,
    })
    local placeIdValue = ""
    configTab:AddInput({ Title = "Place ID", Callback = function(value) placeIdValue = value end })
    configTab:AddButton({
        Title = Strings[Settings.Language].joinPlace,
        Callback = function()
            local placeId = tonumber(placeIdValue)
            if not placeId then return report(false, "Place ID inválido") end
            local ok, err = pcall(function()
                TeleportService:Teleport(placeId, LocalPlayer)
            end)
            if not ok then report(false, err) end
        end,
    })
    configTab:AddParagraph({
        Title = Strings[Settings.Language].players,
        Description = #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
    })
    -- Update count using a small label in the tab's content area.
    local countLabel = Instance.new("TextLabel")
    countLabel.Name = "GeckoPlayerCount"
    countLabel.BackgroundTransparency = 1
    countLabel.Size = UDim2.new(1, -12, 0, 22)
    countLabel.TextXAlignment = Enum.TextXAlignment.Left
    countLabel.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
    countLabel.LayoutOrder = 50
    countLabel.Parent = configTab.Instance
    Players.PlayerAdded:Connect(function()
        countLabel.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
    end)
    Players.PlayerRemoving:Connect(function()
        task.defer(function()
            if countLabel.Parent then
                countLabel.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
            end
        end)
    end)

    -- Profile tab (avatar preview)
    local profileTab = createTab(nil, "profile", nil, "Gecko")
    profileTab:AddParagraph({
        Title = LocalPlayer.DisplayName,
        Description = "@" .. LocalPlayer.Name .. "  |  ID " .. LocalPlayer.UserId,
    })
    profileTab:AddParagraph({
        Title = Strings[Settings.Language].profileHint,
        Description = "Pré-visualização 3D do personagem.",
    })
    local viewport = Instance.new("ViewportFrame")
    viewport.Name = "GeckoAvatarPreview"
    viewport.Size = UDim2.new(1, -12, 0, 220)
    viewport.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    viewport.BorderSizePixel = 0
    viewport.LayoutOrder = 50
    viewport.Parent = profileTab.Instance
    local world = Instance.new("WorldModel")
    world.Parent = viewport
    local camera = Instance.new("Camera")
    camera.FieldOfView = 40
    camera.Parent = viewport
    viewport.CurrentCamera = camera
    local avatarModel
    local yaw, pitch, distance = 0, 0, 9
    local pan = Vector2.new()

    local function updateAvatarCamera()
        if not avatarModel then return end
        local center = avatarModel:GetPivot().Position
        camera.CFrame = CFrame.new(center) * CFrame.Angles(0, yaw, 0)
            * CFrame.Angles(pitch, 0, 0) * CFrame.new(pan.X, pan.Y, distance)
    end
    local function loadAvatar()
        local character = LocalPlayer.Character
        if not character then return end
        local oldArchivable = character.Archivable
        character.Archivable = true
        local ok, clone = pcall(function() return character:Clone() end)
        character.Archivable = oldArchivable
        if not ok or not clone then return end
        for _, object in ipairs(clone:GetDescendants()) do
            if object:IsA("LuaSourceContainer") then object:Destroy() end
        end
        if avatarModel then avatarModel:Destroy() end
        avatarModel = clone
        avatarModel.Parent = world
        yaw, pitch, distance, pan = 0, 0, 9, Vector2.new()
        updateAvatarCamera()
    end
    local dragMode, lastPosition = nil, nil
    viewport.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton2 then
            dragMode, lastPosition = "pan", input.Position
        elseif input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragMode, lastPosition = "rotate", input.Position
        end
        if dragMode then profileTab.Instance.ScrollingEnabled = false end
    end)
    InputService.InputChanged:Connect(function(input)
        if dragMode and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - lastPosition
            lastPosition = input.Position
            if dragMode == "rotate" then
                yaw -= delta.X * 0.01
                pitch = math.clamp(pitch - delta.Y * 0.01, -1.2, 1.2)
            else
                pan += Vector2.new(-delta.X, delta.Y) * 0.01
            end
            updateAvatarCamera()
        end
    end)
    InputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.MouseButton2
            or input.UserInputType == Enum.UserInputType.Touch then
            dragMode = nil
            profileTab.Instance.ScrollingEnabled = true
        end
    end)
    viewport.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseWheel then
            distance = math.clamp(distance - input.Position.Z, 4, 20)
            updateAvatarCamera()
        end
    end)
    profileTab:AddButton({ Title = "Zoom +", Callback = function()
        distance = math.max(4, distance - 1.5)
        updateAvatarCamera()
    end })
    profileTab:AddButton({ Title = "Zoom -", Callback = function()
        distance = math.min(20, distance + 1.5)
        updateAvatarCamera()
    end })
    profileTab:AddButton({ Title = Strings[Settings.Language].refresh, Callback = loadAvatar })
    LocalPlayer.CharacterAdded:Connect(function() task.delay(2, loadAvatar) end)
    task.spawn(loadAvatar)

    -- About
    local aboutTab = createTab(nil, "about", nil, "Gecko")
    aboutTab:AddParagraph({ Title = "Gecko Hub", Description = Strings[Settings.Language].aboutText })
    aboutTab:AddParagraph({ Title = Strings[Settings.Language].owner, Description = "Nvrmorrow" })
    aboutTab:AddParagraph({ Title = Strings[Settings.Language].developer, Description = "WermdDevs" })
    aboutTab:AddParagraph({ Title = Strings[Settings.Language].developer, Description = "LTRSD3" })
    aboutTab:AddParagraph({
        Title = "© 2026 Nvrmorrow",
        Description = Strings[Settings.Language].legalText,
    })

    -- Expose the Gecko Hub controls/data without replacing Late's internal UI.
    window.Flags = Flags
    window.Settings = Settings
    return window
end

return Gecko
