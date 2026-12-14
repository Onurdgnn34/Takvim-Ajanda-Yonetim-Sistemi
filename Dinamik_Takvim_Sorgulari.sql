-- ==========================================================================================
-- PROJE ADI  : Benim Dünyam — Kişisel Planlama ve Oyunlaştırılmış Gelişim Sistemi
-- DOSYA      : Dinamik_Takvim_Sorgulari.sql
-- AÇIKLAMA   : Aylık takvim durum ışıkları (%0-%49 Yakut, %50-%99 Turkuaz, %100 Parlak Yeşil),
--              kategori bazlı anlık filtreleme, aktif acil hatırlatıcılar ve 14 günlük
--              seviye/rütbe serisi hesaplamalarını yürüten T-SQL sorguları ve indeksler.
-- ==========================================================================================

USE BenimDunyamDB;
GO

-- 1. PERFORMANS İNDEKSLERİ
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Gorevler_KullaniciTarih')
BEGIN
    CREATE NONCLUSTERED INDEX IX_Gorevler_KullaniciTarih
        ON dbo.Gorevler (KullaniciID, PlanTarihi)
        INCLUDE (TamamlandiMi, KategoriID);
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Hatirlaticilar_KullaniciHedef')
BEGIN
    CREATE NONCLUSTERED INDEX IX_Hatirlaticilar_KullaniciHedef
        ON dbo.Hatirlaticilar (KullaniciID, HedefTarih)
        INCLUDE (TamamlandiMi, HatirlatmaGunu);
END
GO

-- 2. AYLIK TAKVİM DİNAMİK TAMAMLANMA YÜZDESİ VE DURUM IŞIĞI SORGUSU
-- Günün hem normal görevlerini hem de o güne özel acil hatırlatıcılarını birlikte hesaplar.
DECLARE @KullaniciID INT = 1;
DECLARE @Yil INT = 2026;
DECLARE @Ay INT = 12;
DECLARE @KategoriID INT = NULL; -- Tüm kategoriler için NULL, filtrelemek için ilgili KategoriID

;WITH GunlukBirlesikKayitlar AS (
    SELECT
        g.PlanTarihi AS GunTarihi,
        CAST(g.TamamlandiMi AS INT) AS Tamamlandi,
        1 AS GorevMi,
        0 AS HatirlaticiMi
    FROM dbo.Gorevler g
    WHERE g.KullaniciID = @KullaniciID
      AND YEAR(g.PlanTarihi) = @Yil
      AND MONTH(g.PlanTarihi) = @Ay
      AND (@KategoriID IS NULL OR g.KategoriID = @KategoriID)

    UNION ALL

    SELECT
        h.HedefTarih AS GunTarihi,
        CAST(h.TamamlandiMi AS INT) AS Tamamlandi,
        0 AS GorevMi,
        1 AS HatirlaticiMi
    FROM dbo.Hatirlaticilar h
    WHERE h.KullaniciID = @KullaniciID
      AND YEAR(h.HedefTarih) = @Yil
      AND MONTH(h.HedefTarih) = @Ay
      AND @KategoriID IS NULL
)
SELECT
    GunTarihi,
    COUNT(*) AS ToplamKayitSayisi,
    SUM(Tamamlandi) AS TamamlananKayitSayisi,
    SUM(GorevMi) AS GorevSayisi,
    SUM(HatirlaticiMi) AS OzelAcilHatirlaticiSayisi,
    CAST(ROUND((SUM(Tamamlandi) * 100.0) / NULLIF(COUNT(*), 0), 0) AS INT) AS TamamlanmaYuzdesi,
    CASE
        WHEN SUM(Tamamlandi) = COUNT(*) THEN N'Parlak Yeşil (%100 Tamamlandı)'
        WHEN (SUM(Tamamlandi) * 100.0) / COUNT(*) >= 50.0 THEN N'Turkuaz (%50–99 İlerliyor)'
        ELSE N'Yakut (%0–49 Başlangıç)'
    END AS DurumIsigiRengi
FROM GunlukBirlesikKayitlar
GROUP BY GunTarihi
ORDER BY GunTarihi;
GO

-- 3. ÜST YAKUT ŞERİT: AKTİF UYARI SÜRESİNDEKİ ACİL HATIRLATICILAR
SELECT
    HatirlaticiID,
    NotMetni,
    HedefTarih,
    HatirlatmaGunu,
    DATEDIFF(DAY, CAST(GETDATE() AS DATE), HedefTarih) AS KalanGun
FROM dbo.Hatirlaticilar
WHERE KullaniciID = 1
  AND TamamlandiMi = 0
  AND DATEDIFF(DAY, CAST(GETDATE() AS DATE), HedefTarih) BETWEEN 0 AND HatirlatmaGunu
ORDER BY HedefTarih ASC;
GO

-- 4. SEVİYE VE RÜTBE DURUMU SORGUSU (Her 14 Günde +1 Seviye, Her 10 Seviyede Yeni Rütbe)
SELECT
    AdSoyad,
    Seviye,
    DuzenliGunSerisi,
    (14 - DuzenliGunSerisi) AS SonrakiSeviyeIcinKalanGun,
    CASE
        WHEN Seviye < 10 THEN N'Çaylak'
        WHEN Seviye < 20 THEN N'Ritim Avcısı'
        WHEN Seviye < 30 THEN N'Düzen Ustası'
        WHEN Seviye < 40 THEN N'Zaman Kaptanı'
        WHEN Seviye < 50 THEN N'Odak Efendisi'
        ELSE N'Kendi Dünyasının Mimarı'
    END AS GuncelRutbe
FROM dbo.Kullanicilar
WHERE KullaniciID = 1;
GO
