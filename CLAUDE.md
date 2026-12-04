# RAVN - Proje Kuralları ve AI Skill Talimatları

## 1. İletişim, Token Tasarrufu ve Kayıt Kuralları (KESİN UYULACAK)
- **Sıfır Sohbet:** Giriş cümlesi, açıklama, özet veya kapanış mesajı YAZMA. Sadece istenen kodu yaz ve ilgili dosyayı güncelle.
- **Tam Dosya Basma:** Küçük değişikliklerde tüm dosyayı baştan aşağı yazdırma, sadece değişen fonksiyonu/bloğu güncelle.
- **Otomatik Kayıt:** Verdiğim her görevi tamamladığında değişiklikleri doğrudan `RAVN-3D` deposuna kaydet (commit).
- **Dil:** Tüm kullanıcı arayüzü, butonlar, bildirimler ve PDF çıktıları %100 **Türkçe** olacak.

## 2. Marka ve Görsel Kimlik
- **Uygulama Adı:** RAVN (Atölye İçi 3D Kanal Harf Tasarım, Slicer & Teklif PWA)
- **Mevcut Görseller (Ana Dizinde):** 
  - Header logosu: `Marka ismi+logosu.png`
  - PWA / Uygulama ikonu: `Marka rgb .png`
  - Sadece yazı: `Marka ismi.png`
- **Referans Dosya:** Repodaki `referans:eski-ases.html` dosyasındaki fiyatlandırma, maliyet kalemleri ve 3D/slicer mantığını temel al.
- **Renk Paleti:** Koyu CAD/Slicer teması. Ana arka plan `#12161d`, paneller `#1b222c`, kenarlıklar `#2a3441`, ana vurgu `#00e5ff` (neon turkuaz), ikincil vurgu `#b400ff`.

## 3. Teknik Mimari ve Veritabanı (Supabase)
- **Veritabanı:** Proje Supabase bağdaştırıcısına bağlıdır. Kullanıcı girişleri, atölye personeli rolleri (`yonetici`, `operator`) ve geçmiş müşteri işleri (`jobs` tablosu) Supabase üzerinde tutulacak ve tüm cihazlarda (Telefon, Tablet, PC) anlık senkronize çalışacak.
- **Arayüz (Responsive):** 
  - PC/Tablet (Yatay): Sol panel (Harf/Gövde ayarları), Orta (Tam boy 3D Three.js sahnesi + sağ altta View Cube + 175 cm İnsan/Cetvel referansı), Sağ panel (Canlı gramaj, süre ve maliyet).
  - Telefon (Dikey): Tam ekran 3D sahne + altta sabit 4 sekme (`Tasarım`, `Tabla`, `Teklif`, `İşlerim`) ve yukarı kaydırılabilir çekmece (bottom-sheet).

## 4. Çekirdek Modüller (Sırayla Kurulacak)
1. **Faz 1:** Supabase `profiles` & `jobs` tabloları, atölye PIN giriş ekranı ve RAVN ana arayüz iskeleti.
2. **Faz 2:** 3D Sahne (View Cube + 175 cm İnsan/Cetvel referansı) ve Çoklu Tabla (OrcaSlicer tarzı plaka dizimi, bölme, gramaj ve süre hesabı).
3. **Faz 3:** ASES Maliyet Hesaplayıcı + Web Share API (`navigator.share` ile WhatsApp/Telegram/Mail PDF paylaşımı).
4. **Faz 4:** Müşteri Vitrini (Duvar fotoğrafı üzerine 3D önizleme + Onayla/Değişiklik İste formu).
