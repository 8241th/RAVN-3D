# RAVN - Proje Kuralları ve AI Skill Talimatları

## 1. İletişim, Token Tasarrufu ve Kayıt Kuralları (KESİN UYULACAK)
- **Sıfır Sohbet:** Giriş cümlesi, açıklama, özet veya kapanış mesajı YAZMA. Sadece istenen kodu yaz ve ilgili dosyayı güncelle.
- **Tam Dosya Basma:** Küçük değişikliklerde tüm dosyayı baştan aşağı yazdırma, sadece değişen fonksiyonu/bloğu güncelle.
- **Otomatik Kayıt:** Verdiğim her görevi tamamladığında değişiklikleri doğrudan `RAVN-3D` deposuna kaydet (commit).
- **Dil:** Tüm kullanıcı arayüzü, butonlar, bildirimler ve PDF çıktıları %100 **Türkçe** olacak.

## 2. Bağdaştırıcı (MCP) ve Yüklü Skill Kullanım Kuralları
- **Supabase Bağdaştırıcısı:** Veritabanı şeması, tablo oluşturma (`profiles`, `jobs`), RLS politikaları ve veri senkronizasyonu işlemlerini doğrudan aktif Supabase bağdaştırıcısı üzerinden otomatik yürüt; kullanıcıya manuel SQL kopyalatma.
- **GitHub Bağdaştırıcısı:** Dosya okuma, düzenleme ve commit işlemlerini doğrudan `RAVN-3D` deposu üzerinden yap. Gereksiz dosya listeleme veya ilgisiz dosyaları tekrar tekrar okuma (token tasarrufu için sadece hedef dosyayı oku).
- **Yüklü Skill Uyumu:** Sistemde aktif olan Frontend/UI Design ve PWA skill'lerini kullan; ancak tüm bileşenleri aşağıdaki RAVN koyu CAD tasarım sistemine, ikonlu kart mimarisine ve mobil dokunmatik standartlarına göre üret.

## 3. Marka, Görsel Kimlik ve Sistemli UI/UX Kuralları
- **Uygulama Adı:** RAVN (Atölye İçi 3D Kanal Harf Tasarım, Slicer & Teklif PWA)
- **Mevcut Referans Dosyalar ve Görseller (Ana Dizinde):**
  - Referans Kodlar: Repodaki `Studyo3d` ve `ASES` (`referans:eski-ases.html` vb.) dosyalarındaki tüm çalışan 3D harf, slicer ve fiyatlandırma mantıklarını temel al ve RAVN çatısı altında tek bütün haline getir.
  - Header logosu: `Marka ismi+logosu.png` | PWA ikonu: `Marka rgb .png` | Yazı: `Marka ismi.png`
- **Renk Paleti:** Koyu CAD/Slicer teması. Ana arka plan `#12161d`, kart zemini `#1b222c`, iç grup kutuları `#151b23`, kenarlıklar `#2a3441`, ana vurgu `#00e5ff`, ikincil vurgu `#b400ff`.
- **İkonlu Sistemli Kart Mimarisi:** Arayüzü asla karmaşık alt alta yığma. Her modülü ve ayar grubunu anlaşılır vektör ikonları (Lucide/SVG) ile desteklenmiş temiz, sınırları belirgin kartlar (UI Cards) halinde grupla.
- **Akıllı Sayısal Giriş & Slider:** Tüm sayısal kutularda mobilde doğrudan rakam klavyesi açılması için `inputmode="decimal"` kullan ve her sayısal kutunun hemen altına dokunmatik uyumlu ince bir kaydırma çubuğu (slider) ekle.

## 4. Ekran Dengesi ve Veritabanı Mimarisi
- **Veritabanı:** `profiles` (PIN girişi, `yonetici`/`operator` rolleri) ve `jobs` (geçmiş müşteri işleri, tasarım JSON, durum) tabloları tüm cihazlarda (Telefon, Tablet, PC) anlık senkronize çalışacak.
- **Ekran & Önizleme Dengesi:**
  - 3D Önizleme sahnesi ne tüm ekranı boğacak kadar büyük ne de detayı kaybettirecek kadar küçük olmalı (Mobilde ekranın üst %50-%55'i sahne, alt %45-%50'si sekmeli kart paneli; PC'de sol ayar kartları, orta dengeli 3D sahne, sağ canlı özet).
  - **Kamera & Görünüm Kontrolleri:** Sağ altta 3D **View Cube** (Ön, Arka, Sağ, Sol, Üst, Alt ve köşelerde **Çapraz/İzometrik** bakışlar) + sahnenin hemen altında tek dokunuşluk hızlı bakış ve görünüm modları çubuğu.

## 5. Çekirdek Modüller (Sırayla Kurulacak)
1. **Faz 1 (Altyapı & Sistemli UI):** Supabase `profiles` & `jobs` tabloları, atölye PIN giriş ekranı, ikonlu kart/slider yapısına sahip RAVN arayüz iskeleti ve geçmiş işler arşivi.
2. **Faz 2 (Gelişmiş 3D Harf, Neon LED & Slicer Motoru - `Studyo3d` Entegrasyonu):** `.SVG`, `.STL`, `.3MF` yükleme; en çok kullanılan fontlar + `.ttf/.otf` yükleme; gövde tipleri (Düz, Çerçevesiz, Tırnaklı, Halo-lit); hazır Neon LED sistemi; çok renkli yan bant; Katman & Duvar görünümü, Gece/Gündüz Işık Modu, 175 cm İnsan/Cetvel referansı; Çoklu Tabla (`+ Plaka`), oto-dizme, geçme pimli bölme, gramaj/süre hesabı ve ön pleksi DXF/SVG çıkışı.
3. **Faz 3 (ASES Maliyet & Çoklu Para Birimi Teklif):** ASES maliyet motoru + **Para Birimi Seçici (`TRY ₺`, `USD $`, `EUR €`)** + Web Share API (`navigator.share` ile WhatsApp/Telegram/Mail PDF teklif ve 1:1 Montaj Şablonu paylaşımı).
4. **Faz 4 (Müşteri Vitrini & Duvar Montaj Önizleme):** Paylaşılan linkte salt-okunur 3D görünüm (Gece/Gündüz geçişli), müşterinin kendi dükkan/duvar fotoğrafını yükleyip üzerine 3D harfi yerleştirme (mockup) ve altta "Onayla / Değişiklik İste" formu.

## 6. Özel Notlarım ve Ek İstekler
- (Buraya ileride eklemek istediğiniz kısa maddeleri yazabilirsiniz)
