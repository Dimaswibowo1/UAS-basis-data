-- membuat database
CREATE DATABASE sistem_booking_ruang_podcast;

-- Pembuatan table user
CREATE TABLE user (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    email VARCHAR(100),
    no_hp VARCHAR(15),
    password VARCHAR(100),
    tipe_user VARCHAR(20)
);

-- Pembuatan table studio
CREATE TABLE studio (
    studio_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_studio VARCHAR(100),
    lokasi VARCHAR(100),
    kapasitas INT,
    harga_per_jam INT
);

-- Pembuatan table booking
CREATE TABLE booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    studio_id INT,
    tanggal_booking DATE,
    tanggal_pakai DATE,
    jam_mulai TIME,
    jam_selesai TIME,
    total_bayar INT,
    status_booking VARCHAR(20),
    metode_pembayaran VARCHAR(30),
    jumlah_bayar INT,
    tanggal_bayar DATE,
    status_pembayaran VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES user(user_id),
    FOREIGN KEY (studio_id) REFERENCES studio(studio_id)
);

-- insert data user
INSERT INTO user (nama, email, no_hp, password, tipe_user)
VALUES
('Dimas', 'dimas@mail.com', '08123456789', '12345', 'customer');

-- insert data studio
INSERT INTO studio (nama_studio, lokasi, kapasitas, harga_per_jam)
VALUES
('Studio Alpha', 'Jakarta', 4, 150000);

-- insert data booking
INSERT INTO booking
(user_id, studio_id, tanggal_booking, tanggal_pakai, jam_mulai, jam_selesai,
 total_bayar, status_booking, metode_pembayaran, jumlah_bayar, tanggal_bayar, status_pembayaran)
VALUES
(1, 1, '2025-12-01', '2025-12-09', '10:00:00', '12:00:00',
 300000, 'pending', 'QRIS', 300000, '2025-12-01', 'pending');

-- update data
UPDATE booking
SET status_pembayaran = 'lunas'
WHERE booking_id = 1;

-- delete data
DELETE FROM booking
WHERE booking_id = 1;


-- Quaery JOIN
SELECT 
    b.booking_id,
    u.nama AS nama_user,
    s.nama_studio,
    b.tanggal_pakai,
    b.jam_mulai,
    b.jam_selesai,
    b.status_booking
FROM booking b
JOIN user u ON b.user_id = u.user_id
JOIN studio s ON b.studio_id = s.studio_id
WHERE b.studio_id = 1
AND b.tanggal_pakai = '2025-12-09';

-- Quaery JOIN
SELECT 
    b.booking_id,
    u.nama AS nama_user,
    s.nama_studio,
    b.tanggal_pakai,
    b.jam_mulai,
    b.jam_selesai,
    b.status_booking,
    b.status_pembayaran
FROM booking b
JOIN user u ON b.user_id = u.user_id
JOIN studio s ON b.studio_id = s.studio_id;


-- Subquery
SELECT nama
FROM user
WHERE user_id IN (
    SELECT user_id FROM booking
);

-- Penggunaan Fungsi Agregat
SELECT SUM(total_bayar) AS total_pendapatan
FROM booking
WHERE status_pembayaran = 'lunas';

-- View
CREATE VIEW view_booking_lengkap AS
SELECT u.nama, s.nama_studio, b.tanggal_pakai, b.jam_mulai,
       b.jam_selesai, b.total_bayar, b.status_booking
FROM booking b
JOIN user u ON b.user_id = u.user_id
JOIN studio s ON b.studio_id = s.studio_id;

-- Trigger
DELIMITER $$

CREATE TRIGGER trg_before_payment_update
BEFORE UPDATE ON booking
FOR EACH ROW
BEGIN
    IF NEW.status_pembayaran = 'lunas'
       AND OLD.status_pembayaran <> 'lunas' THEN
        SET NEW.status_booking = 'confirmed';
    END IF;
END$$

DELIMITER ;

-- Group By dan Having
SELECT s.nama_studio, COUNT(b.booking_id) AS jumlah_booking
FROM booking b
JOIN studio s ON b.studio_id = s.studio_id
GROUP BY s.nama_studio
HAVING COUNT(b.booking_id) > 0;


-- Transaction Control (COMMIT & ROLLBACK)
START TRANSACTION;

UPDATE booking
SET status_booking = 'dibatalkan'
WHERE booking_id = 2;

ROLLBACK;


-- STORED PROCEDURE (MySQL)
DELIMITER $$

CREATE PROCEDURE getBookingByUser(IN p_user_id INT)
BEGIN
    SELECT b.booking_id, s.nama_studio, b.tanggal_pakai, b.status_booking
    FROM booking b
    JOIN studio s ON b.studio_id = s.studio_id
    WHERE b.user_id = p_user_id;
END$$

DELIMITER ;

-- Hak Akses
CREATE USER 'Dimas'@'localhost' IDENTIFIED BY 'Dimas123';
GRANT SELECT, INSERT ON sistem_booking_ruang_podcast.*
TO 'Dimas'@'localhost';


