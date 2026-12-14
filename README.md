<div align="center">

<img src="Gorseller/benim_dunyam_logo.png" alt="Benim Dünyam Logosu" width="96" />

# Benim Dünyam
### Kişisel Planlama, Akıllı Takvim ve Oyunlaştırılmış Gelişim Sistemi

**Tokat Gaziosmanpaşa Üniversitesi • Niksar Meslek Yüksekokulu**  
**Geliştirici:** Onur Doğan &nbsp;|&nbsp; **Platform:** Windows Masaüstü (`Setup.exe`) • Özel GDI+ Arayüz • Microsoft SQL Server

</div>

---

## Proje Hakkında

**Benim Dünyam**, günlük görev ve zaman yönetimini karmaşık ekranlardan kurtarıp keyifli bir kişisel gelişim yolculuğuna dönüştüren masaüstü planlama yazılımıdır.

Aylık takvim ekranında yalnızca **günün sade özeti** ve her iki temada da net parlayan **üç renkli durum ışığı** yer alır; büyük **`Güne Tıkla →`** butonuyla o güne özel ferah planlama sayfasına geçilerek görevler ve gün içi acil hatırlatıcılar kesilmeden yönetilir. Kullanıcı görevlerini günü gününe **%100** tamamladıkça **14 günlük düzen serisi** ilerler, kutlama bildirimleriyle **seviye** ve **rütbe** yükselir.

## Öne Çıkan Özellikler

- **Benzersiz Kimlik ve Güvenli Kelime Mimarisi:** Ad Soyad, E-Posta, Parola ve kişiye özel **Güvenli Kelime** ile saniyeler içinde kayıt; parola unutulduğunda dış servise ihtiyaç duymadan anında parola yenileme.
- **6 Adımlı İnteraktif İlk Giriş Kılavuzu:** Mobil bankacılık uygulamalarındaki gibi ilk girişte her paneli spot ışığıyla tek tek aydınlatarak tanıtan, sağ üstteki **`? Kılavuz`** butonuyla her an tekrar açılabilen akıllı tur.
- **Üç Parlak Durum Işığı ve Yeşil Doluluk Tonları:** Açık ve koyu temada yüksek kontrastla parlayan **Yakut (%0–49 Başlangıç)**, **Turkuaz (%50–99 İlerliyor)** ve **Parlak Yeşil (%100 Tamamlandı)** durum ışıkları.
- **Güne Özel Ferah Planlama Sayfası (%0 → %50 → %100 Canlı Halka):** Görev oluşturma, düzenleme, silme ve yanındaki daireye basıldığı anda üzerini çizerek hem günlük hem aylık başarı halkasını canlı yükseltme.
- **Oyunlaştırılmış Seviye ve Rütbe Sistemi:** **1. Seviye Çaylak** başlangıcı; 14 gün düzenli tamamlama ile **+1 Seviye** ve her 10 seviyede samimi kutlama kartıyla yeni rütbe (**Çaylak → Ritim Avcısı → Düzen Ustası → Zaman Kaptanı → Odak Efendisi → Kendi Dünyasının Mimarı**).
- **Gün İçi Acil Hatırlatıcılar ve Tarih Geçmişi:** Kaç gün önceden uyaracağı seçilen yakut-mercan acil hatırlatıcılar; üst uyarı şeridi, tarih geçmişi filtreleri (**Tamamla** / **Güne Git**) ve hedef günün tamamlanma yüzdesine doğrudan katkı.
- **10 Simgeli Kategori Yönetimi ve Anlık Takvim Filtreleme:** Kişisel kategoriler oluşturma ve takvim üzerinden seçilen kategoriye göre tüm günleri/kartları tek tıkla süzme.
- **Çift Tema (`Açık Fildişi` & `Gece Zümrüt`) ve Güvenli Çıkış Onayı:** Tek tıkla gündüz/gece teması geçişi ve yanlışlıkla kapanmayı önleyen **Evet / Hayır** çıkış doğrulaması.

---

## Tek Tıkla Kurulum (`Setup.exe`)

Uygulamayı çalıştırmak için herhangi bir geliştirme ortamına veya Visual Studio kurulumuna ihtiyaç yoktur:

1. Depodaki **[`Setup.exe`](Setup.exe)** kurulum sihirbazını bilgisayarınıza indirin ve çift tıklayarak çalıştırın.
2. **Benim Dünyam Kurulum Sihirbazı** otomatik olarak:
   - Masaüstü ve Başlat Menüsü kısayollarını oluşturur,
   - Yerel Microsoft SQL Server (`SQLEXPRESS` / `LocalDB` / `MSSQLSERVER`) üzerinde **`BenimDunyamDB`** veritabanını ve tablolarını otomatik yapılandırır (dilerseniz [`BenimDunyamDB_Kurulum.sql`](BenimDunyamDB_Kurulum.sql) betiğini SSMS üzerinden manuel olarak da çalıştırabilirsiniz),
   - Kurulum sonunda uygulamayı doğrudan başlatır.
3. Açılan giriş ekranında **Yeni Hesap Oluştur** sekmesinden güvenli kelimenizi belirleyerek **1. Seviye Çaylak** olarak kendi dünyanızı başlatın.

---

## Uygulama Ekran Görüntüleri

### 1. Gece Zümrüt (%100 Başarı Vitrini) ve Açık Fildişi Çift Tema Görünümü
| Gece Zümrüt Koyu Tema (%100 Yeşil Halka & 3 Durum Işığı) | Açık Fildişi Gündüz Teması (%100 Yeşil Halka) |
| :---: | :---: |
| <img src="Gorseller/04_gece_zumrut_100_takvim.png" width="460" /> | <img src="Gorseller/05_acik_fildisi_100_takvim.png" width="460" /> |

### 2. Görev Tiki Öncesi ve Sonrası Canlı Yüzde Artışı (%0 → %50 → %100)
| Tike Basmadan Önce (`%0 Günlük` • Bekliyor) | Çoklu Görevde İlerleme (`%50 Turkuaz`) | Tike Bastıktan Sonra (`%100 Yeşil` • Tamamlandı) |
| :---: | :---: | :---: |
| <img src="Gorseller/06_gorev_tiki_oncesi_0.png" width="300" /> | <img src="Gorseller/07_gorev_ara_ilerleme_50.png" width="300" /> | <img src="Gorseller/08_gorev_tiki_sonrasi_100.png" width="300" /> |

### 3. Güvenli Giriş/Kayıt, 6 Adımlı Kılavuz, Kategori Filtreleme ve Acil Hatırlatıcılar
| Güvenli Kelime ile Kayıt | 6 Adımlı İlk Giriş Kılavuzu |
| :---: | :---: |
| <img src="Gorseller/02_kayit_guvenli_kelime.png" width="460" /> | <img src="Gorseller/03_ilk_giris_kilavuzu.png" width="460" /> |
| **Takvim Üzerinden Anlık Kategori Filtreleme** | **Acil Hatırlatıcılar ve Tarih Geçmişi (`Tamamla` & `Güne Git`)** |
| <img src="Gorseller/09_kategori_filtreleme.png" width="460" /> | <img src="Gorseller/10_acil_hatirlaticilar_gecmisi.png" width="460" /> |

---

## Oyunlaştırılmış Seviye ve Rütbe Basamakları

| Seviye Aralığı | Rütbe Unvanı | Kazanım Kuralı |
| :--- | :--- | :--- |
| **Seviye 1 – 9** | **Çaylak** | Hesap açılışındaki başlangıç rütbesi |
| **Seviye 10 – 19** | **Ritim Avcısı** | Her 14 tam günde +1 Seviye • 10. Seviye terfi kutlaması |
| **Seviye 20 – 29** | **Düzen Ustası** | 20. Seviye istikrar ve planlama terfisi |
| **Seviye 30 – 39** | **Zaman Kaptanı** | 30. Seviye zaman yönetimi ustalığı |
| **Seviye 40 – 49** | **Odak Efendisi** | 40. Seviye yüksek disiplin serisi |
| **Seviye 50+** | **Kendi Dünyasının Mimarı** | 50. Seviye zirve rütbe ve kalıcı yaşam düzeni |

---

## Sistem Mimarisi ve Veritabanı Diyagramları

- **Veritabanı Kurulum Betiği:** [`BenimDunyamDB_Kurulum.sql`](BenimDunyamDB_Kurulum.sql)
- **Dinamik Takvim ve İndeks Sorguları:** [`Dinamik_Takvim_Sorgulari.sql`](Dinamik_Takvim_Sorgulari.sql)

### İlişkisel Veritabanı Şeması (`BenimDunyamDB`)
<img src="VeriTabani_Semasi.png" alt="Veritabanı Şeması" width="860" />

### Varlık-İlişki (ER) Diyagramı
<img src="ER_diyagrami.png" alt="ER Diyagramı" width="860" />

### Sistem İşleyiş ve Seviye/Rütbe Akış Diyagramı
<img src="akis_diyagrami.png" alt="Akış Diyagramı" width="860" />

### UML Kullanım Senaryosu (Use-Case) Diyagramı
<img src="use_case_diyagrami.png" alt="Use Case Diyagramı" width="860" />

### Veritabanı Otomatik Kurulum Mimarisi
<img src="Veritabani_kurulum.png" alt="Veritabanı Kurulum Mimarisi" width="860" />

---

<div align="center">
  <img src="Gorseller/tokat_gop_niksar_myo_logo.png" alt="Tokat Gaziosmanpaşa Üniversitesi Niksar MYO" width="320" />
  <br/>
  <sub>© 2026 Onur Doğan — Tokat Gaziosmanpaşa Üniversitesi Niksar Meslek Yüksekokulu</sub>
</div>
