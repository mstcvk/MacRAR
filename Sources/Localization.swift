import Foundation

/// Basit yerelleştirme: Türkçe metinler anahtar, İngilizce ve Rusça karşılıklar tabloda.
/// Dil seçimi: MACRAR_LANG ortam değişkeni → uygulamanın tercih edilen yerelleştirmesi (Sistem Ayarları'ndaki
/// sistem dili ya da uygulamaya özel dil) → Türkçe/Rusça değilse İngilizce.
enum L10n {
    /// "tr", "ru" ya da başka bir şey (İngilizce)
    static let lang: String = {
        if let o = ProcessInfo.processInfo.environment["MACRAR_LANG"], !o.isEmpty { return String(o.lowercased().prefix(2)) }
        if let o = UserDefaults.standard.string(forKey: "Language"), !o.isEmpty { return String(o.lowercased().prefix(2)) }
        if let pref = Bundle.main.preferredLocalizations.first { return String(pref.lowercased().prefix(2)) }
        if let first = Locale.preferredLanguages.first { return String(first.lowercased().prefix(2)) }
        return "en"
    }()
    static let isTurkish = lang == "tr"
    static let isRussian = lang == "ru"

    static let en: [String: String] = [
        // Genel
        "Tamam": "OK", "İptal": "Cancel", "Çıkart": "Extract", "Aç": "Open", "Seç": "Choose", "Ekle": "Add", "Sil": "Delete",
        "Evet": "Yes", "Hayır": "No", "arşiv": "archive", "Bilinmeyen hata.": "Unknown error.",
        "Çalıştırılamadı: %@": "Could not run: %@",
        // Şifre / üzerine yazma
        "Şifre hatalı": "Wrong password", "Şifre gerekli": "Password required", "Şifre": "Password",
        "\"%@\" arşivi şifreli. Lütfen şifreyi girin.": "\"%@\" is encrypted. Please enter the password.",
        "Hedefte aynı adlı öğeler var": "Items with the same names already exist",
        "\"%@\" klasöründe şu öğeler zaten mevcut:\n%@\n\nNe yapılsın?": "The folder \"%@\" already contains:\n%@\n\nWhat would you like to do?",
        "Üzerine Yaz": "Overwrite", "Yeniden Adlandır": "Rename",
        // İlerleme
        "Detayları Göster": "Show Details", "Detayları Gizle": "Hide Details", "Hazırlanıyor…": "Preparing…", "İptal ediliyor…": "Cancelling…",
        "  •  kalan ~%@  •  geçen %@": "  •  remaining ~%@  •  elapsed %@", "  •  geçen %@": "  •  elapsed %@",
        "%%%d": "%d%%", "%d sn": "%ds", "%d dk %d sn": "%dm %ds", "%d sa %d dk": "%dh %dm",
        "Çıkartılıyor: %@": "Extracting: %@", "Test ediliyor: %@": "Testing: %@", "Ekleniyor: %@": "Adding: %@", "Siliniyor: %@": "Deleting: %@",
        "Sıkıştırılıyor": "Compressing", "Paketleniyor": "Packing",
        // İşlem sonuçları
        "Arşiv açılamadı": "Could not open archive", "\"%@\" desteklenen bir arşiv değil.": "\"%@\" is not a supported archive.",
        "Çıkartma başarısız": "Extraction failed", "Çıkartma uyarılarla tamamlandı": "Extraction finished with warnings",
        "Çıkartma reddedildi": "Extraction refused",
        "Arşivde güvenli olmayan yollar var (../ veya mutlak yol). Bu arşiv çıkartılmadı.": "The archive contains unsafe paths (../ or absolute paths). It was not extracted.",
        "Test başarılı": "Test passed", "\"%@\" arşivinde hata bulunmadı.": "No errors were found in \"%@\".", "Test başarısız": "Test failed",
        "\"%@\" zaten var": "\"%@\" already exists",
        "Aynı adlı mevcut arşiv şifreli. Yeni, şifresiz bir arşiv oluşturulsun mu, yoksa dosyalar şifreli arşive mi eklensin?":
            "An archive with this name already exists and is encrypted. Create a new unencrypted archive, or add the files to the encrypted archive?",
        "Yeni Arşiv Oluştur": "Create New Archive", "Şifreli Arşive Ekle…": "Add to Encrypted Archive…", "Mevcut Arşive Ekle": "Add to Existing Archive",
        "Yeni bir arşiv oluşturulsun mu, yoksa dosyalar mevcut arşive mi eklensin?": "Create a new archive, or add the files to the existing one?",
        "Bu biçimde mevcut arşive ekleme yapılamaz. Yeni bir arşiv oluşturulsun mu?": "Files cannot be added to an existing archive of this format. Create a new archive?",
        "Sıkıştırma başarısız": "Compression failed", "Desteklenmiyor": "Not supported",
        "tar.gz / tar.xz türü arşivlere dosya eklenemez. Yeni bir arşiv oluşturun.": "Files cannot be added to tar.gz / tar.xz archives. Create a new archive instead.",
        "tar.gz / tar.xz türü arşivlerden dosya silinemez.": "Entries cannot be deleted from tar.gz / tar.xz archives.",
        "Ekleme başarısız": "Adding failed", "Silme başarısız": "Deletion failed",
        // Ana pencere
        "Bir arşiv açmak için ⌘O kullanın\nveya bir arşiv dosyasını (RAR, ZIP, 7z…) bu pencereye sürükleyin.": "Press ⌘O to open an archive\nor drop an archive file (RAR, ZIP, 7z…) onto this window.",
        "Ad": "Name", "Boyut": "Size", "Paketli": "Packed", "Oran": "Ratio", "Değiştirilme": "Modified",
        "Arşivden Sil": "Delete from Archive", "Arşiv açık değil": "No archive open",
        "Seçili: %d öğe, %@": "Selected: %d item(s), %@", "%d eşleşme": "%d match(es)", "%d dosya, %@ (paketli %@)": "%d file(s), %@ (packed %@)",
        "şifreli başlıklar": "encrypted headers", "katı": "solid", "kurtarma kaydı": "recovery record", "parça": "volume", "kilitli": "locked",
        ", şifreli dosyalar": ", encrypted files",
        "Arşiv Aç": "Open Archive", "Sıkıştırılacak dosya ve klasörleri seçin": "Choose files and folders to compress",
        "Nereye çıkartılsın?": "Extract to where?", "Seçilenler nereye çıkartılsın?": "Extract the selected items to where?",
        "Arşive eklenecek dosya ve klasörleri seçin": "Choose files and folders to add",
        "%d öğe arşivden silinsin mi?": "Delete %d item(s) from the archive?", "\n\nBu işlem geri alınamaz.": "\n\nThis cannot be undone.",
        "Dosya: %@\nArşiv boyutu: %@\nBiçim: %@\nDosya sayısı: %d\nKlasör sayısı: %d\nToplam boyut: %@\nPaketli boyut: %@\nŞifreli: %@":
            "File: %@\nArchive size: %@\nFormat: %@\nFiles: %d\nFolders: %d\nTotal size: %@\nPacked size: %@\nEncrypted: %@",
        "Ara": "Search", "Arşivde ara": "Search archive",
        "Sıkıştır": "Compress", "Çıkart…": "Extract…", "Buraya": "Here", "Klasöre": "To Folder", "Bilgi": "Info",
        "Arşiv aç": "Open archive", "Yeni arşiv oluştur": "Create new archive", "Seçilen klasöre çıkart": "Extract to a chosen folder",
        "Arşivin bulunduğu klasöre çıkart": "Extract next to the archive", "Arşiv adıyla yeni klasöre çıkart": "Extract into a folder named after the archive",
        "Arşivi test et": "Test archive", "Arşive dosya ekle": "Add files to archive", "Seçilenleri arşivden sil": "Delete selected from archive", "Arşiv bilgisi": "Archive info",
        "\"%@\" \"%@\" klasörüne çıkartılsın mı?": "Extract \"%@\" to \"%@\"?", "%d öğe \"%@\" klasörüne çıkartılsın mı?": "Extract %d item(s) to \"%@\"?",
        "Arşiv: %@\nHedef: %@\nÖğeler: %@": "Archive: %@\nDestination: %@\nItems: %@",
        // Menüler
        "Finder Hızlı Eylemlerini (Yeniden) Yükle": "(Re)install Finder Quick Actions",
        "Diğerlerini Gizle": "Hide Others", "Tümünü Göster": "Show All",
        "Yardım": "Help", "%@ Yardımı": "%@ Help", "Sürüm Notları": "Release Notes", "Sorun Bildir…": "Report a Problem…",
        "Dosya": "File", "Arşiv Aç…": "Open Archive…", "Yeni Arşiv Oluştur…": "New Archive…", "Buraya Çıkart": "Extract Here",
        "Klasöre Çıkart": "Extract to Folder", "Şuraya Çıkart…": "Extract To…", "Seçilenleri Buraya Çıkart": "Extract Selected Here",
        "Seçilenleri Şuraya Çıkart…": "Extract Selected To…", "Arşivi Test Et": "Test Archive", "Arşiv Bilgisi": "Archive Info",
        "Arşive Dosya Ekle…": "Add Files to Archive…", "Seçilenleri Arşivden Sil": "Delete Selected from Archive", "Kapat": "Close",
        "Düzen": "Edit", "Geri Al": "Undo", "Yinele": "Redo", "Kes": "Cut", "Kopyala": "Copy", "Yapıştır": "Paste", "Tümünü Seç": "Select All",
        "Pencere": "Window", "Küçült": "Minimize", "Büyüt": "Zoom", "Tümünü Öne Getir": "Bring All to Front",
        "Finder hızlı eylemleri yüklendi": "Finder Quick Actions installed",
        "%d hızlı eylem kuruldu. Finder'da bir dosyaya sağ tıklayıp \"Hızlı Eylemler\" menüsünden kullanabilirsiniz.": "%d Quick Action(s) installed. Right-click a file in Finder and use the \"Quick Actions\" menu.",
        "Geliştirici: Mesut Çevik\n": "Developer: Mesut Çevik\n",
        // Ayarlar
        "Ayarlar": "Settings", "Ayarlar…": "Settings…", "Hızlı sıkıştırma varsayılanları": "Quick compression defaults", "Davranış": "Behaviour",
        "Çıkartma bitince öğeleri Finder'da göster": "Reveal extracted items in Finder", "Sıkıştırma bitince arşivi Finder'da göster": "Reveal the new archive in Finder",
        "Günde bir kez GitHub'dan güncelleme denetle": "Check GitHub for updates once a day", "Dil:": "Language:", "Sistem dili": "System language",
        "Dil değişikliği uygulama yeniden açılınca geçerli olur.": "Language changes take effect after relaunching the app.",
        // Görünüm / klavye
        "Görünüm": "View", "Tümünü Genişlet": "Expand All", "Tümünü Daralt": "Collapse All", "Yenile": "Refresh", "Arşivi Finder'da Göster": "Show Archive in Finder",
        "Göz At": "Quick Look", "Son Kullanılanlar": "Open Recent", "Listeyi Temizle": "Clear Menu", "Yeni Arşiv…": "New Archive…",
        "Atla": "Skip", "Şifreyi göster": "Show password", "Ayrıntıları Kopyala": "Copy Details",
        // Uygulamalar klasörüne taşıma (DMG / İndirilenler'den açılınca)
        "%@ Uygulamalar klasörüne taşınsın mı?": "Move %@ to the Applications folder?",
        "%@ şu anda disk görüntüsünden çalışıyor. Finder sağ tık menüsü ve dosya ilişkilendirmeleri için uygulamanın Uygulamalar klasöründe olması gerekir. Taşıdıktan sonra disk görüntüsünü çıkarabilirsiniz.":
            "%@ is running from the disk image. The Finder right-click menu and file associations only work when the app lives in the Applications folder. You can eject the disk image after moving.",
        "%@ şu anda “%@” klasöründe. Finder sağ tık menüsü ve dosya ilişkilendirmeleri için uygulamanın Uygulamalar klasöründe olması gerekir.":
            "%@ is currently in the “%@” folder. The Finder right-click menu and file associations only work when the app lives in the Applications folder.",
        "Uygulamalar Klasörüne Taşı": "Move to Applications", "Buradan Çalıştır": "Run from Here", "Bir daha sorma": "Don't ask again",
        "Uygulamalar klasörüne taşınamadı": "Could not move to the Applications folder",
        // RAR aracı / klasör izinleri / ad
        "RAR 5 (RAR aracı gerekir)": "RAR 5 (needs RAR tool)",
        "RARLAB'ın RAR aracını gerektirir; Oluştur'a basınca indirme adımları gösterilir.": "Needs RARLAB's RAR tool; pressing Create shows how to get it.",
        "RAR aracı gerekli": "RAR tool required",
        "RAR biçiminde arşiv oluşturmak veya RAR arşivini değiştirmek için RARLAB'ın “RAR for macOS” aracı gerekir (ücretli, 40 gün denenebilir). Lisansı gereği uygulamayla birlikte dağıtılamıyor.\n\n1. İndirme sayfasından “RAR for macOS ARM” (Apple Silicon) veya “RAR for macOS x64” (Intel) dosyasını indirin.\n2. “İndirdiğim Dosyayı Seç…” ile o dosyayı gösterin.\n\nRAR açmak, ZIP, 7z ve TAR için bu araç gerekmez.":
            "Creating or modifying RAR archives needs RARLAB's “RAR for macOS” tool (paid, 40-day trial). Its licence does not allow bundling it with this app.\n\n1. On the download page, get “RAR for macOS ARM” (Apple Silicon) or “RAR for macOS x64” (Intel).\n2. Use “Choose Downloaded File…” to point to it.\n\nOpening RAR archives and working with ZIP, 7z and TAR does not need it.",
        "İndirdiğim Dosyayı Seç…": "Choose Downloaded File…", "İndirme Sayfasını Aç": "Open Download Page",
        "İndirme bitince dosyayı seçin": "Choose the file when the download finishes",
        "Tarayıcıda “RAR for macOS” dosyasını indirdikten sonra “Dosyayı Seç…” düğmesine basın.": "After downloading “RAR for macOS” in your browser, press “Choose File…”.",
        "Dosyayı Seç…": "Choose File…", "RAR for macOS dosyasını seçin": "Choose the RAR for macOS download",
        "İndirdiğiniz rarmacos-….tar.gz dosyasını, onu açtığınız “rar” klasörünü ya da içindeki “rar” programını seçin.": "Choose the rarmacos-….tar.gz you downloaded, the “rar” folder you extracted, or the “rar” program inside it.",
        "Kur": "Install", "RAR aracı kuruldu": "RAR tool installed", "%@ hazır. Artık RAR arşivi oluşturabilirsiniz.": "%@ is ready. You can now create RAR archives.",
        "RAR aracı kurulamadı": "Could not install the RAR tool",
        "Dosya açılamadı. Bozuk ya da farklı bir dosya olabilir.": "The file could not be opened. It may be damaged or a different file.",
        "Seçilen yerde “rar” programı bulunamadı. RARLAB'dan indirdiğiniz “RAR for macOS” dosyasını seçin.": "No “rar” program was found there. Choose the “RAR for macOS” download from RARLAB.",
        "RAR aracı bu Mac'te çalışmadı. Mac'inize uygun sürümü (Apple Silicon için ARM, Intel için x64) indirdiğinizden emin olun.": "The RAR tool did not run on this Mac. Make sure you downloaded the right build (ARM for Apple Silicon, x64 for Intel).",
        "Klasör izni": "Folder access",
        "%@, “%@” klasörüne erişmek için izninizi istiyor. Bu klasörü (ya da her seferinde sorulmaması için ana klasörünüzü) seçip “İzin Ver”e basın.": "%@ needs your permission to use the folder “%@”. Select it (or your home folder, so you are not asked again) and click “Allow”.",
        "İzin Ver": "Allow",
        "Ana klasörünüz seçili. “İzin Ver”e basarak altındaki tüm klasörlerde sormadan çalışmasına izin verebilirsiniz.": "Your home folder is selected. Click “Allow” to let the app work in all folders below it without asking.",
        "Klasörler:": "Folders:", "RAR aracı:": "RAR tool:", "Henüz izin verilmiş klasör yok (Downloads her zaman açık).": "No folders granted yet (Downloads is always available).",
        "%d klasöre izin verildi.": "Access granted to %d folder(s).", "Ana Klasöre İzin Ver…": "Allow Home Folder…",
        "Kurulu: %@": "Installed: %@", "RAR Aracını Kaldır": "Remove RAR Tool", "Kurulu değil (RAR oluşturmak için gerekir)": "Not installed (needed to create RAR)",
        "RAR Aracını Kur…": "Install RAR Tool…",
        "%@ Hakkında": "About %@", "%@'ı Gizle": "Hide %@", "%@'dan Çık": "Quit %@",
        "\n\n7-Zip © Igor Pavlov (GNU LGPL)\nRAR açma: unRAR kodu © Alexander Roshal": "\n\n7-Zip © Igor Pavlov (GNU LGPL)\nRAR extraction: unRAR code © Alexander Roshal",
        "MacRAR • Hızlı Sıkıştır": "MacRAR • Quick Compress",
        // Dosya ilişkilendirme
        "Disk görüntüleri: ISO, DMG, VHD, VMDK": "Disk images: ISO, DMG, VHD, VMDK", "Paketler: PKG, JAR, APK, DEB, RPM, MSI": "Packages: PKG, JAR, APK, DEB, RPM, MSI",
        "Önerilmez: çift tıklayınca disk bağlanmaz, arşiv gibi açılır.": "Not recommended: double-clicking will open it as an archive instead of mounting it.",
        "Önerilmez: çift tıklayınca kurulum/çalıştırma yerine arşiv olarak açılır.": "Not recommended: double-clicking will open it as an archive instead of installing or running it.",
        "yok": "none", "Hangi dosyalar %@ ile açılsın?": "Which files should open with %@?",
        "Seçtiğiniz dosya türlerine çift tıklayınca bu uygulama açılır. Daha sonra menüden “Dosya İlişkilendirmeleri…” ile değiştirebilirsiniz.": "Double-clicking the selected file types will open them in this app. You can change this later from “File Associations…” in the app menu.",
        "Seçtiğiniz dosya türlerine çift tıklayınca bu uygulama açılır.": "Double-clicking the selected file types will open them in this app.",
        "Şu an: %@": "Currently: %@", "Varsayılan Yap": "Make Default", "Uygula": "Apply", "Şimdi Değil": "Not Now",
        "Seçtiğiniz dosya türlerine çift tıklayınca bu uygulama açılır. İşareti kaldırdığınız türler önceki uygulamalarına geri verilir.":
            "Double-clicking the selected file types opens this app. Types you untick are handed back to their previous app.",
        "%d dosya türü önceki uygulamasına geri verildi.": "%d file types were handed back to their previous app.",
        "%@ artık %d dosya türü için varsayılan uygulama.": "%@ is now the default app for %d file types.", "Bazı türler ayarlanamadı": "Some types could not be set",
        "Dosya İlişkilendirmeleri…": "File Associations…", "macOS her dosya türü için ayrıca onay isteyecek.": "macOS will ask you to confirm each file type.",
        "Diğer arşivler: TAR, TGZ, BZ2, XZ, ZST, ZIPX, CAB, LZH, ARJ, CPIO…": "Other archives: TAR, TGZ, BZ2, XZ, ZST, ZIPX, CAB, LZH, ARJ, CPIO…", "Dosyalar:": "Files:",
        // Güncelleme
        "Güncellemeleri Denetle…": "Check for Updates…", "Güncelleme denetlenemedi": "Could not check for updates",
        "GitHub'a ulaşılamadı. İnternet bağlantınızı kontrol edin.": "GitHub could not be reached. Check your internet connection.",
        "Güncel sürümü kullanıyorsunuz": "You are up to date", "MacRAR %@ en son sürüm.": "MacRAR %@ is the latest version.",
        "MacRAR %@ sürümü çıktı": "MacRAR %@ is available",
        "Kullandığınız sürüm: %@. Yeni sürümü GitHub'dan indirip Uygulamalar klasörüne sürükleyerek güncelleyebilirsiniz.": "You are using version %@. Download the new version from GitHub and drag it into Applications to update.",
        "İndir": "Download", "Daha Sonra": "Later", "Bu Sürümü Atla": "Skip This Version",
        // Hızlı eylemler
        "MacRAR ile Aç": "Open with MacRAR", "MacRAR: Buraya Çıkart": "MacRAR: Extract Here", "MacRAR: Klasöre Çıkart": "MacRAR: Extract to Folder",
        "MacRAR ile Sıkıştır…": "Compress with MacRAR…",
        "MacRAR • Şuraya Çıkart…": "MacRAR • Extract To…", "MacRAR • Test Et": "MacRAR • Test",
        // Sıkıştırma penceresi
        "TAR (sıkıştırmasız)": "TAR (uncompressed)", "Arşiv Oluştur": "Create Archive", "/yol/arşiv.rar": "/path/archive.rar", "Gözat…": "Browse…",
        "Depola (sıkıştırma yok)": "Store (no compression)", "En hızlı": "Fastest", "Hızlı": "Fast", "Normal": "Normal", "İyi": "Good", "En iyi": "Best",
        "Test": "Test",
        "Boş bırakılırsa şifrelenmez": "Leave empty for no encryption", "Şifreyi tekrar girin": "Repeat the password",
        "örn. 100M, 1G, 700M  (boş = bölme)": "e.g. 100M, 1G, 700M  (empty = no split)", "%d öğe sıkıştırılacak": "%d item(s) to compress",
        "Arşiv:": "Archive:", "Biçim:": "Format:", "Sıkıştırma:": "Compression:", "Şifre:": "Password:", "Şifre (tekrar):": "Password (repeat):",
        "Parçalara böl:": "Split volumes:", "Seçenekler:": "Options:",
        "Dosya adlarını da şifrele": "Also encrypt file names", "Katı (solid) arşiv": "Solid archive", "Kurtarma kaydı ekle (%3)": "Add recovery record (3%)",
        "Kendiliğinden açılan (SFX) arşiv": "Self-extracting (SFX) archive", "Sıkıştırdıktan sonra kaynak dosyaları sil": "Delete source files after archiving",
        "Oluştur": "Create", "Arşivi Kaydet": "Save Archive", "Şifreler eşleşmiyor": "Passwords do not match", "Her iki şifre alanına aynı şifreyi girin.": "Enter the same password in both fields.",
        "En iyi sıkıştırma ve kurtarma kaydı; WinRAR 5+ ile açılır.": "Best compression and recovery record; opens with WinRAR 5+.",
        "Ücretsiz, yüksek sıkıştırma; AES-256 şifre ve ad şifreleme destekler.": "Free, high compression; supports AES-256 passwords and name encryption.",
        "En yaygın biçim; şifre AES-256 ile uygulanır (eski açıcılar desteklemeyebilir).": "Most common format; passwords use AES-256 (older extractors may not support it).",
        "Sıkıştırma yapmaz, yalnızca paketler.": "No compression, just packing.",
        "Unix/Linux için; şifre ve parçalara bölme desteklemez.": "For Unix/Linux; no password or volume support.",
    ]

    static let ru: [String: String] = [
        // Общее
        "Tamam": "OK", "İptal": "Отмена", "Çıkart": "Извлечь", "Aç": "Открыть", "Seç": "Выбрать", "Ekle": "Добавить", "Sil": "Удалить",
        "Evet": "Да", "Hayır": "Нет", "arşiv": "архив", "Bilinmeyen hata.": "Неизвестная ошибка.",
        "Çalıştırılamadı: %@": "Не удалось запустить: %@",
        // Пароль / перезапись
        "Şifre hatalı": "Неверный пароль", "Şifre gerekli": "Требуется пароль", "Şifre": "Пароль",
        "\"%@\" arşivi şifreli. Lütfen şifreyi girin.": "Архив \"%@\" зашифрован. Введите пароль.",
        "Hedefte aynı adlı öğeler var": "В папке назначения уже есть элементы с такими именами",
        "\"%@\" klasöründe şu öğeler zaten mevcut:\n%@\n\nNe yapılsın?": "В папке \"%@\" уже есть элементы:\n%@\n\nЧто сделать?",
        "Üzerine Yaz": "Перезаписать", "Yeniden Adlandır": "Переименовать",
        // Прогресс
        "Detayları Göster": "Показать подробности", "Detayları Gizle": "Скрыть подробности", "Hazırlanıyor…": "Подготовка…", "İptal ediliyor…": "Отмена…",
        "  •  kalan ~%@  •  geçen %@": "  •  осталось ~%@  •  прошло %@", "  •  geçen %@": "  •  прошло %@",
        "%%%d": "%d%%", "%d sn": "%d с", "%d dk %d sn": "%d мин %d с", "%d sa %d dk": "%d ч %d мин",
        "Çıkartılıyor: %@": "Извлечение: %@", "Test ediliyor: %@": "Проверка: %@", "Ekleniyor: %@": "Добавление: %@", "Siliniyor: %@": "Удаление: %@",
        "Sıkıştırılıyor": "Сжатие", "Paketleniyor": "Упаковка",
        // Результаты операций
        "Arşiv açılamadı": "Не удалось открыть архив", "\"%@\" desteklenen bir arşiv değil.": "\"%@\" — неподдерживаемый архив.",
        "Çıkartma başarısız": "Ошибка извлечения", "Çıkartma uyarılarla tamamlandı": "Извлечение завершено с предупреждениями",
        "Çıkartma reddedildi": "Извлечение отклонено",
        "Arşivde güvenli olmayan yollar var (../ veya mutlak yol). Bu arşiv çıkartılmadı.": "Архив содержит небезопасные пути (../ или абсолютные пути). Архив не был извлечён.",
        "Test başarılı": "Проверка пройдена", "\"%@\" arşivinde hata bulunmadı.": "Ошибок в архиве \"%@\" не найдено.", "Test başarısız": "Проверка не пройдена",
        "\"%@\" zaten var": "\"%@\" уже существует",
        "Aynı adlı mevcut arşiv şifreli. Yeni, şifresiz bir arşiv oluşturulsun mu, yoksa dosyalar şifreli arşive mi eklensin?":
            "Архив с таким именем уже существует и зашифрован. Создать новый незашифрованный архив или добавить файлы в зашифрованный?",
        "Yeni Arşiv Oluştur": "Создать новый архив", "Şifreli Arşive Ekle…": "Добавить в зашифрованный архив…", "Mevcut Arşive Ekle": "Добавить в существующий архив",
        "Yeni bir arşiv oluşturulsun mu, yoksa dosyalar mevcut arşive mi eklensin?": "Создать новый архив или добавить файлы в существующий?",
        "Bu biçimde mevcut arşive ekleme yapılamaz. Yeni bir arşiv oluşturulsun mu?": "В архив этого формата нельзя добавить файлы. Создать новый архив?",
        "Sıkıştırma başarısız": "Ошибка сжатия", "Desteklenmiyor": "Не поддерживается",
        "tar.gz / tar.xz türü arşivlere dosya eklenemez. Yeni bir arşiv oluşturun.": "В архивы tar.gz / tar.xz нельзя добавлять файлы. Создайте новый архив.",
        "tar.gz / tar.xz türü arşivlerden dosya silinemez.": "Из архивов tar.gz / tar.xz нельзя удалять файлы.",
        "Ekleme başarısız": "Ошибка добавления", "Silme başarısız": "Ошибка удаления",
        // Главное окно
        "Bir arşiv açmak için ⌘O kullanın\nveya bir arşiv dosyasını (RAR, ZIP, 7z…) bu pencereye sürükleyin.": "Нажмите ⌘O, чтобы открыть архив,\nили перетащите файл архива (RAR, ZIP, 7z…) в это окно.",
        "Ad": "Имя", "Boyut": "Размер", "Paketli": "Сжатый", "Oran": "Степень", "Değiştirilme": "Изменён",
        "Arşivden Sil": "Удалить из архива", "Arşiv açık değil": "Архив не открыт",
        "Seçili: %d öğe, %@": "Выбрано: %d элем., %@", "%d eşleşme": "совпадений: %d", "%d dosya, %@ (paketli %@)": "файлов: %d, %@ (сжато %@)",
        "şifreli başlıklar": "зашифрованные заголовки", "katı": "непрерывный", "kurtarma kaydı": "данные для восстановления", "parça": "том", "kilitli": "заблокирован",
        ", şifreli dosyalar": ", зашифрованные файлы",
        "Arşiv Aç": "Открыть архив", "Sıkıştırılacak dosya ve klasörleri seçin": "Выберите файлы и папки для сжатия",
        "Nereye çıkartılsın?": "Куда извлечь?", "Seçilenler nereye çıkartılsın?": "Куда извлечь выбранное?",
        "Arşive eklenecek dosya ve klasörleri seçin": "Выберите файлы и папки для добавления в архив",
        "%d öğe arşivden silinsin mi?": "Удалить элементы (%d) из архива?", "\n\nBu işlem geri alınamaz.": "\n\nЭто действие нельзя отменить.",
        "Dosya: %@\nArşiv boyutu: %@\nBiçim: %@\nDosya sayısı: %d\nKlasör sayısı: %d\nToplam boyut: %@\nPaketli boyut: %@\nŞifreli: %@":
            "Файл: %@\nРазмер архива: %@\nФормат: %@\nФайлов: %d\nПапок: %d\nОбщий размер: %@\nСжатый размер: %@\nЗашифрован: %@",
        "Ara": "Найти", "Arşivde ara": "Поиск в архиве",
        "Sıkıştır": "Сжать", "Çıkart…": "Извлечь…", "Buraya": "Сюда", "Klasöre": "В папку", "Bilgi": "Сведения",
        "Arşiv aç": "Открыть архив", "Yeni arşiv oluştur": "Создать новый архив", "Seçilen klasöre çıkart": "Извлечь в выбранную папку",
        "Arşivin bulunduğu klasöre çıkart": "Извлечь в папку с архивом", "Arşiv adıyla yeni klasöre çıkart": "Извлечь в новую папку с именем архива",
        "Arşivi test et": "Проверить архив", "Arşive dosya ekle": "Добавить файлы в архив", "Seçilenleri arşivden sil": "Удалить выбранное из архива", "Arşiv bilgisi": "Сведения об архиве",
        "\"%@\" \"%@\" klasörüne çıkartılsın mı?": "Извлечь \"%@\" в папку \"%@\"?", "%d öğe \"%@\" klasörüne çıkartılsın mı?": "Извлечь элементы (%d) в папку \"%@\"?",
        "Arşiv: %@\nHedef: %@\nÖğeler: %@": "Архив: %@\nНазначение: %@\nЭлементы: %@",
        // Меню
        "Finder Hızlı Eylemlerini (Yeniden) Yükle": "(Пере)установить быстрые действия Finder",
        "Diğerlerini Gizle": "Скрыть остальные", "Tümünü Göster": "Показать все",
        "Yardım": "Справка", "%@ Yardımı": "Справка %@", "Sürüm Notları": "Примечания к выпуску", "Sorun Bildir…": "Сообщить о проблеме…",
        "Dosya": "Файл", "Arşiv Aç…": "Открыть архив…", "Yeni Arşiv Oluştur…": "Новый архив…", "Buraya Çıkart": "Извлечь сюда",
        "Klasöre Çıkart": "Извлечь в папку", "Şuraya Çıkart…": "Извлечь в…", "Seçilenleri Buraya Çıkart": "Извлечь выбранное сюда",
        "Seçilenleri Şuraya Çıkart…": "Извлечь выбранное в…", "Arşivi Test Et": "Проверить архив", "Arşiv Bilgisi": "Сведения об архиве",
        "Arşive Dosya Ekle…": "Добавить файлы в архив…", "Seçilenleri Arşivden Sil": "Удалить выбранное из архива", "Kapat": "Закрыть",
        "Düzen": "Правка", "Geri Al": "Отменить", "Yinele": "Повторить", "Kes": "Вырезать", "Kopyala": "Копировать", "Yapıştır": "Вставить", "Tümünü Seç": "Выбрать все",
        "Pencere": "Окно", "Küçült": "Свернуть", "Büyüt": "Развернуть", "Tümünü Öne Getir": "Все окна — на передний план",
        "Finder hızlı eylemleri yüklendi": "Быстрые действия Finder установлены",
        "%d hızlı eylem kuruldu. Finder'da bir dosyaya sağ tıklayıp \"Hızlı Eylemler\" menüsünden kullanabilirsiniz.": "Установлено быстрых действий: %d. Щёлкните файл в Finder правой кнопкой и откройте меню «Быстрые действия».",
        "Geliştirici: Mesut Çevik\n": "Разработчик: Mesut Çevik\n",
        // Настройки
        "Ayarlar": "Настройки", "Ayarlar…": "Настройки…", "Hızlı sıkıştırma varsayılanları": "Параметры быстрого сжатия по умолчанию", "Davranış": "Поведение",
        "Çıkartma bitince öğeleri Finder'da göster": "Показывать извлечённые элементы в Finder", "Sıkıştırma bitince arşivi Finder'da göster": "Показывать новый архив в Finder",
        "Günde bir kez GitHub'dan güncelleme denetle": "Проверять обновления на GitHub раз в день", "Dil:": "Язык:", "Sistem dili": "Системный язык",
        "Dil değişikliği uygulama yeniden açılınca geçerli olur.": "Изменение языка вступит в силу после перезапуска приложения.",
        // Вид / клавиатура
        "Görünüm": "Вид", "Tümünü Genişlet": "Развернуть все", "Tümünü Daralt": "Свернуть все", "Yenile": "Обновить", "Arşivi Finder'da Göster": "Показать архив в Finder",
        "Göz At": "Быстрый просмотр", "Son Kullanılanlar": "Недавние", "Listeyi Temizle": "Очистить меню", "Yeni Arşiv…": "Новый архив…",
        "Atla": "Пропустить", "Şifreyi göster": "Показать пароль", "Ayrıntıları Kopyala": "Копировать подробности",
        // Перенос в папку «Программы» (при запуске из DMG / «Загрузок»)
        "%@ Uygulamalar klasörüne taşınsın mı?": "Переместить %@ в папку «Программы»?",
        "%@ şu anda disk görüntüsünden çalışıyor. Finder sağ tık menüsü ve dosya ilişkilendirmeleri için uygulamanın Uygulamalar klasöründe olması gerekir. Taşıdıktan sonra disk görüntüsünü çıkarabilirsiniz.":
            "%@ запущено с образа диска. Меню правой кнопки в Finder и сопоставление файлов работают, только когда приложение находится в папке «Программы». После переноса образ диска можно извлечь.",
        "%@ şu anda “%@” klasöründe. Finder sağ tık menüsü ve dosya ilişkilendirmeleri için uygulamanın Uygulamalar klasöründe olması gerekir.":
            "%@ сейчас находится в папке “%@”. Меню правой кнопки в Finder и сопоставление файлов работают, только когда приложение находится в папке «Программы».",
        "Uygulamalar Klasörüne Taşı": "Переместить в «Программы»", "Buradan Çalıştır": "Запустить отсюда", "Bir daha sorma": "Больше не спрашивать",
        "Uygulamalar klasörüne taşınamadı": "Не удалось переместить в папку «Программы»",
        // Утилита RAR / доступ к папкам
        "RAR 5 (RAR aracı gerekir)": "RAR 5 (требуется утилита RAR)",
        "RARLAB'ın RAR aracını gerektirir; Oluştur'a basınca indirme adımları gösterilir.": "Требуется утилита RAR от RARLAB; при нажатии «Создать» будут показаны шаги по установке.",
        "RAR aracı gerekli": "Требуется утилита RAR",
        "RAR biçiminde arşiv oluşturmak veya RAR arşivini değiştirmek için RARLAB'ın “RAR for macOS” aracı gerekir (ücretli, 40 gün denenebilir). Lisansı gereği uygulamayla birlikte dağıtılamıyor.\n\n1. İndirme sayfasından “RAR for macOS ARM” (Apple Silicon) veya “RAR for macOS x64” (Intel) dosyasını indirin.\n2. “İndirdiğim Dosyayı Seç…” ile o dosyayı gösterin.\n\nRAR açmak, ZIP, 7z ve TAR için bu araç gerekmez.":
            "Для создания или изменения архивов RAR нужна утилита «RAR for macOS» от RARLAB (платная, пробный период 40 дней). Её лицензия не позволяет распространять её вместе с приложением.\n\n1. На странице загрузки скачайте «RAR for macOS ARM» (Apple Silicon) или «RAR for macOS x64» (Intel).\n2. Кнопкой «Выбрать загруженный файл…» укажите этот файл.\n\nДля открытия RAR-архивов и работы с ZIP, 7z и TAR эта утилита не нужна.",
        "İndirdiğim Dosyayı Seç…": "Выбрать загруженный файл…", "İndirme Sayfasını Aç": "Открыть страницу загрузки",
        "İndirme bitince dosyayı seçin": "Выберите файл после завершения загрузки",
        "Tarayıcıda “RAR for macOS” dosyasını indirdikten sonra “Dosyayı Seç…” düğmesine basın.": "После загрузки «RAR for macOS» в браузере нажмите «Выбрать файл…».",
        "Dosyayı Seç…": "Выбрать файл…", "RAR for macOS dosyasını seçin": "Выберите загрузку RAR for macOS",
        "İndirdiğiniz rarmacos-….tar.gz dosyasını, onu açtığınız “rar” klasörünü ya da içindeki “rar” programını seçin.": "Выберите загруженный файл rarmacos-….tar.gz, распакованную папку «rar» или программу «rar» внутри неё.",
        "Kur": "Установить", "RAR aracı kuruldu": "Утилита RAR установлена", "%@ hazır. Artık RAR arşivi oluşturabilirsiniz.": "%@ готова. Теперь можно создавать архивы RAR.",
        "RAR aracı kurulamadı": "Не удалось установить утилиту RAR",
        "Dosya açılamadı. Bozuk ya da farklı bir dosya olabilir.": "Не удалось открыть файл. Возможно, он повреждён или это другой файл.",
        "Seçilen yerde “rar” programı bulunamadı. RARLAB'dan indirdiğiniz “RAR for macOS” dosyasını seçin.": "В выбранном месте программа «rar» не найдена. Выберите файл «RAR for macOS», загруженный с сайта RARLAB.",
        "RAR aracı bu Mac'te çalışmadı. Mac'inize uygun sürümü (Apple Silicon için ARM, Intel için x64) indirdiğinizden emin olun.": "Утилита RAR не запустилась на этом Mac. Убедитесь, что загружена подходящая версия (ARM для Apple Silicon, x64 для Intel).",
        "Klasör izni": "Доступ к папкам",
        "%@, “%@” klasörüne erişmek için izninizi istiyor. Bu klasörü (ya da her seferinde sorulmaması için ana klasörünüzü) seçip “İzin Ver”e basın.": "%@ запрашивает разрешение на доступ к папке “%@”. Выберите её (или домашнюю папку, чтобы больше не спрашивало) и нажмите «Разрешить».",
        "İzin Ver": "Разрешить",
        "Ana klasörünüz seçili. “İzin Ver”e basarak altındaki tüm klasörlerde sormadan çalışmasına izin verebilirsiniz.": "Выбрана домашняя папка. Нажмите «Разрешить», чтобы приложение работало во всех вложенных папках без запросов.",
        "Klasörler:": "Папки:", "RAR aracı:": "Утилита RAR:", "Henüz izin verilmiş klasör yok (Downloads her zaman açık).": "Пока нет разрешённых папок («Загрузки» доступны всегда).",
        "%d klasöre izin verildi.": "Разрешён доступ к папкам: %d.", "Ana Klasöre İzin Ver…": "Разрешить домашнюю папку…",
        "Kurulu: %@": "Установлена: %@", "RAR Aracını Kaldır": "Удалить утилиту RAR", "Kurulu değil (RAR oluşturmak için gerekir)": "Не установлена (нужна для создания RAR)",
        "RAR Aracını Kur…": "Установить утилиту RAR…",
        "%@ Hakkında": "О программе %@", "%@'ı Gizle": "Скрыть %@", "%@'dan Çık": "Завершить %@",
        "\n\n7-Zip © Igor Pavlov (GNU LGPL)\nRAR açma: unRAR kodu © Alexander Roshal": "\n\n7-Zip © Igor Pavlov (GNU LGPL)\nОткрытие RAR: код unRAR © Alexander Roshal",
        "MacRAR • Hızlı Sıkıştır": "MacRAR • Быстрое сжатие",
        // Сопоставление файлов
        "Disk görüntüleri: ISO, DMG, VHD, VMDK": "Образы дисков: ISO, DMG, VHD, VMDK", "Paketler: PKG, JAR, APK, DEB, RPM, MSI": "Пакеты: PKG, JAR, APK, DEB, RPM, MSI",
        "Önerilmez: çift tıklayınca disk bağlanmaz, arşiv gibi açılır.": "Не рекомендуется: по двойному щелчку образ не подключится, а откроется как архив.",
        "Önerilmez: çift tıklayınca kurulum/çalıştırma yerine arşiv olarak açılır.": "Не рекомендуется: по двойному щелчку пакет не установится, а откроется как архив.",
        "yok": "нет", "Hangi dosyalar %@ ile açılsın?": "Какие файлы открывать в %@?",
        "Seçtiğiniz dosya türlerine çift tıklayınca bu uygulama açılır. Daha sonra menüden “Dosya İlişkilendirmeleri…” ile değiştirebilirsiniz.": "По двойному щелчку файлы выбранных типов будут открываться в этом приложении. Позже это можно изменить в меню «Сопоставление файлов…».",
        "Seçtiğiniz dosya türlerine çift tıklayınca bu uygulama açılır.": "По двойному щелчку файлы выбранных типов будут открываться в этом приложении.",
        "Şu an: %@": "Сейчас: %@", "Varsayılan Yap": "Сделать по умолчанию", "Uygula": "Применить", "Şimdi Değil": "Не сейчас",
        "Seçtiğiniz dosya türlerine çift tıklayınca bu uygulama açılır. İşareti kaldırdığınız türler önceki uygulamalarına geri verilir.":
            "По двойному щелчку файлы выбранных типов будут открываться в этом приложении. Типы, с которых снята отметка, вернутся к прежним приложениям.",
        "%d dosya türü önceki uygulamasına geri verildi.": "Типов файлов возвращено прежним приложениям: %d.",
        "%@ artık %d dosya türü için varsayılan uygulama.": "%@ теперь приложение по умолчанию для типов файлов: %d.", "Bazı türler ayarlanamadı": "Некоторые типы настроить не удалось",
        "Dosya İlişkilendirmeleri…": "Сопоставление файлов…", "macOS her dosya türü için ayrıca onay isteyecek.": "macOS попросит подтверждение для каждого типа файлов.",
        "Diğer arşivler: TAR, TGZ, BZ2, XZ, ZST, ZIPX, CAB, LZH, ARJ, CPIO…": "Другие архивы: TAR, TGZ, BZ2, XZ, ZST, ZIPX, CAB, LZH, ARJ, CPIO…", "Dosyalar:": "Файлы:",
        // Обновления
        "Güncellemeleri Denetle…": "Проверить обновления…", "Güncelleme denetlenemedi": "Не удалось проверить обновления",
        "GitHub'a ulaşılamadı. İnternet bağlantınızı kontrol edin.": "GitHub недоступен. Проверьте подключение к интернету.",
        "Güncel sürümü kullanıyorsunuz": "У вас последняя версия", "MacRAR %@ en son sürüm.": "MacRAR %@ — последняя версия.",
        "MacRAR %@ sürümü çıktı": "Вышла версия MacRAR %@",
        "Kullandığınız sürüm: %@. Yeni sürümü GitHub'dan indirip Uygulamalar klasörüne sürükleyerek güncelleyebilirsiniz.": "У вас версия %@. Загрузите новую версию с GitHub и перетащите её в папку «Программы», чтобы обновиться.",
        "İndir": "Загрузить", "Daha Sonra": "Позже", "Bu Sürümü Atla": "Пропустить эту версию",
        // Быстрые действия
        "MacRAR ile Aç": "Открыть в MacRAR", "MacRAR: Buraya Çıkart": "MacRAR: извлечь сюда", "MacRAR: Klasöre Çıkart": "MacRAR: извлечь в папку",
        "MacRAR ile Sıkıştır…": "Сжать в MacRAR…",
        "MacRAR • Şuraya Çıkart…": "MacRAR • Извлечь в…", "MacRAR • Test Et": "MacRAR • Проверить",
        // Окно сжатия
        "TAR (sıkıştırmasız)": "TAR (без сжатия)", "Arşiv Oluştur": "Создать архив", "/yol/arşiv.rar": "/путь/архив.rar", "Gözat…": "Обзор…",
        "Depola (sıkıştırma yok)": "Без сжатия (хранить)", "En hızlı": "Скоростной", "Hızlı": "Быстрый", "Normal": "Нормальный", "İyi": "Хороший", "En iyi": "Максимальный",
        "Test": "Проверка",
        "Boş bırakılırsa şifrelenmez": "Оставьте пустым, чтобы не шифровать", "Şifreyi tekrar girin": "Повторите пароль",
        "örn. 100M, 1G, 700M  (boş = bölme)": "напр. 100M, 1G, 700M  (пусто = не делить)", "%d öğe sıkıştırılacak": "Элементов для сжатия: %d",
        "Arşiv:": "Архив:", "Biçim:": "Формат:", "Sıkıştırma:": "Сжатие:", "Şifre:": "Пароль:", "Şifre (tekrar):": "Пароль (ещё раз):",
        "Parçalara böl:": "Разбить на тома:", "Seçenekler:": "Параметры:",
        "Dosya adlarını da şifrele": "Шифровать также имена файлов", "Katı (solid) arşiv": "Непрерывный (solid) архив", "Kurtarma kaydı ekle (%3)": "Добавить данные для восстановления (3%)",
        "Kendiliğinden açılan (SFX) arşiv": "Самораспаковывающийся (SFX) архив", "Sıkıştırdıktan sonra kaynak dosyaları sil": "Удалить исходные файлы после упаковки",
        "Oluştur": "Создать", "Arşivi Kaydet": "Сохранить архив", "Şifreler eşleşmiyor": "Пароли не совпадают", "Her iki şifre alanına aynı şifreyi girin.": "Введите одинаковый пароль в оба поля.",
        "En iyi sıkıştırma ve kurtarma kaydı; WinRAR 5+ ile açılır.": "Максимальное сжатие и данные для восстановления; открывается в WinRAR 5+.",
        "Ücretsiz, yüksek sıkıştırma; AES-256 şifre ve ad şifreleme destekler.": "Бесплатный формат с высоким сжатием; поддерживает AES-256 и шифрование имён.",
        "En yaygın biçim; şifre AES-256 ile uygulanır (eski açıcılar desteklemeyebilir).": "Самый распространённый формат; пароль применяется с AES-256 (старые программы могут не поддерживать).",
        "Sıkıştırma yapmaz, yalnızca paketler.": "Не сжимает, только упаковывает.",
        "Unix/Linux için; şifre ve parçalara bölme desteklemez.": "Для Unix/Linux; без поддержки пароля и разбиения на тома.",
    ]
}

/// Düz metin çevirisi
@inline(__always) func L(_ key: String) -> String {
    switch L10n.lang {
    case "tr": return key
    case "ru": return L10n.ru[key] ?? L10n.en[key] ?? key
    default:   return L10n.en[key] ?? key
    }
}

/// Biçimli metin çevirisi (%d, %@ …)
func LF(_ key: String, _ args: CVarArg...) -> String {
    String(format: L(key), arguments: args)
}
