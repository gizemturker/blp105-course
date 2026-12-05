-- Ödev 2, Bölüm 1: Filo soruları
-- Ad Soyad: arda akdemir
-- Veritabanı: robot_fleet
-- Her sorgunun altına sonucu açıklayan tek cümlelik yorum yaz.

-- Soru 1: Her robotun adı, operatör adı ve operatör telefonu (INNER JOIN)
SELECT r.robot_adi, o.operator_adi, o.telefon
-- Yorum:-- FROM robotlar r
INNER JOIN operatorler o ON r.operator_id = o.id;
-- Yorum: Sadece bir operatöre atanmış robotlar listelendi.



-- Soru 2: Aynı liste, bütün robotlar görünsün (LEFT JOIN). 1. sorguyla karşılaştır, kim kayboldu?
SELECT r.robot_adi, o.operator_adi, o.telefon
-- Yorum: FROM robotlar r
LEFT JOIN operatorler o ON r.operator_id = o.id; 
Operatörü olmayan robotlar da listeye eklendi ve 1. sorguda düşen kayıtlar görünür hale geldi.


-- Soru 3: Hiç görev almamış robotların adı ve modeli
SELECT r.name, r.model
FROM robots r
LEFT JOIN missions m ON r.id = m.robot_id
WHERE m.robot_id IS NULL;
-- Yorum: Görev tablosunda kaydı bulunmayan robotlar LEFT JOIN ve IS NULL ile listelendi.



-- Soru 4a: JOIN ile hesaplanan toplam batarya (görevi olan robotlar)
SELECT SUM(r.battery) AS toplam_batarya
FROM robots r
JOIN missions m ON r.id = m.robot_id;
-- Soru 4b: JOIN kullanmadan doğru toplam
SELECT SUM(r.battery) AS dogru_toplam
FROM robots r
WHERE r.id IN (SELECT DISTINCT m.robot_id FROM missions m);
-- Yorum (iki sonuç ve fark):
 JOIN birden fazla görevi olan robotu tekrarlayıp toplamı şişirebilirken, alt sorgu her robotun bataryasını tek bir kez toplar.

-- Soru 5: Robot başına görev sayısı; count(*) ve count(m.id) yan yana
SELECT r.name, COUNT(*) AS satir_sayisi, COUNT(m.id) AS gorev_sayisi
FROM robots r
LEFT JOIN missions m ON r.id = m.robot_id
GROUP BY r.id, r.name;
-- Yorum (hangi robotlarda ikisi farklı?):
 Görevi olmayan robotlarda iki değer aynı (1 ve 0) olur; ikisinin farklılaşması eşleşen/eşleşmeyen satır sayımına bağlıdır.
