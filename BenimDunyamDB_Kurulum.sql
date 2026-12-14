-- ==========================================================================================
-- PROJE ADI  : Benim Dünyam — Kişisel Planlama, Görev ve Takvim Sistemi
-- VERİTABANI : BenimDunyamDB (Microsoft SQL Server / T-SQL)
-- ==========================================================================================

IF DB_ID(N'BenimDunyamDB') IS NULL
BEGIN
    CREATE DATABASE BenimDunyamDB;
END
GO

USE BenimDunyamDB;
GO

-- 1. KULLANICILAR TABLOSU
-- Güvenli kelime ile şifre sıfırlama, 14 günlük düzenli seri, seviye/rütbe ve ilk giriş kılavuz takibi
IF OBJECT_ID(N'dbo.Kullanicilar', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Kullanicilar (
        KullaniciID        INT IDENTITY(1,1) PRIMARY KEY,
        AdSoyad            NVARCHAR(100) NOT NULL,
        Eposta             NVARCHAR(100) NOT NULL UNIQUE,
        Sifre              NVARCHAR(64)  NOT NULL,
        GuvenliKelime      NVARCHAR(100) NOT NULL,
        Seviye             INT           NOT NULL DEFAULT 1,
        DuzenliGunSerisi   INT           NOT NULL DEFAULT 0,
        SonTamamlananGun   DATE          NULL,
        IlkGirisTamamlandi BIT           NOT NULL DEFAULT 0,
        KayitTarihi        DATETIME      NOT NULL DEFAULT GETDATE()
    );
END
GO

-- 2. KATEGORİLER TABLOSU
IF OBJECT_ID(N'dbo.Kategoriler', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Kategoriler (
        KategoriID  INT IDENTITY(1,1) PRIMARY KEY,
        KategoriAdi NVARCHAR(50) NOT NULL,
        Simge       NVARCHAR(10) NOT NULL
    );

    INSERT INTO dbo.Kategoriler (KategoriAdi, Simge) VALUES
    (N'Okul', N'🎓'),
    (N'Proje', N'💻'),
    (N'İş', N'💼'),
    (N'Kişisel', N'🌿'),
    (N'Spor & Sağlık', N'🏃');
END
GO

-- 3. GÖREVLER TABLOSU
IF OBJECT_ID(N'dbo.Gorevler', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Gorevler (
        GorevID          INT IDENTITY(1,1) PRIMARY KEY,
        PlanTarihi       DATE          NOT NULL,
        BaslikMetin      NVARCHAR(300) NOT NULL,
        TamamlandiMi     BIT           NOT NULL DEFAULT 0,
        TamamlanmaTarihi DATE          NULL,
        KullaniciID      INT           NOT NULL,
        KategoriID       INT           NOT NULL,
        CONSTRAINT FK_Gorevler_Kullanicilar FOREIGN KEY (KullaniciID)
            REFERENCES dbo.Kullanicilar(KullaniciID) ON DELETE CASCADE,
        CONSTRAINT FK_Gorevler_Kategoriler FOREIGN KEY (KategoriID)
            REFERENCES dbo.Kategoriler(KategoriID)
    );

    CREATE NONCLUSTERED INDEX IX_Gorevler_KullaniciTarih
        ON dbo.Gorevler (KullaniciID, PlanTarihi)
        INCLUDE (TamamlandiMi, KategoriID);
END
GO

-- 4. ACİL HATIRLATICILAR TABLOSU
-- Gün içinde özel görüntüleme ve günün tamamlanma yüzdesine etki etmesi için TamamlandiMi alanı içerir
IF OBJECT_ID(N'dbo.Hatirlaticilar', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Hatirlaticilar (
        HatirlaticiID    INT IDENTITY(1,1) PRIMARY KEY,
        NotMetni         NVARCHAR(300) NOT NULL,
        HedefTarih       DATE          NOT NULL,
        HatirlatmaGunu   INT           NOT NULL DEFAULT 3,
        TamamlandiMi     BIT           NOT NULL DEFAULT 0,
        TamamlanmaTarihi DATE          NULL,
        OlusturmaTarihi  DATE          NOT NULL DEFAULT CAST(GETDATE() AS DATE),
        KullaniciID      INT           NOT NULL,
        CONSTRAINT FK_Hatirlaticilar_Kullanicilar FOREIGN KEY (KullaniciID)
            REFERENCES dbo.Kullanicilar(KullaniciID) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX IX_Hatirlaticilar_KullaniciHedef
        ON dbo.Hatirlaticilar (KullaniciID, HedefTarih)
        INCLUDE (TamamlandiMi, HatirlatmaGunu);
END
GO

-- 5. GÜNLÜK DÜZENLİ TAMAMLAMA SERİSİ TABLOSU (2 Haftalık / 14 Günlük Seviye Atlama Takibi)
IF OBJECT_ID(N'dbo.TamamlananGunSerisi', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TamamlananGunSerisi (
        KayitID     INT IDENTITY(1,1) PRIMARY KEY,
        KullaniciID INT  NOT NULL,
        GunTarihi   DATE NOT NULL,
        CONSTRAINT UQ_Kullanici_Gun UNIQUE (KullaniciID, GunTarihi),
        CONSTRAINT FK_Seri_Kullanicilar FOREIGN KEY (KullaniciID)
            REFERENCES dbo.Kullanicilar(KullaniciID) ON DELETE CASCADE
    );
END
GO
