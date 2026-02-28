-- Create Database
CREATE DATABASE IF NOT EXISTS banten_travel;
USE banten_travel;

-- Table: users
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(20),
  photo_url TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_email (email)
);

-- Table: destinations
CREATE TABLE destinations (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(200) NOT NULL,
  location VARCHAR(200) NOT NULL,
  description TEXT,
  image_url TEXT,
  price DECIMAL(10, 2) NOT NULL,
  latitude DECIMAL(10, 8),
  longitude DECIMAL(11, 8),
  facilities TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_location (location),
  INDEX idx_price (price)
);

-- Table: hotels
CREATE TABLE hotels (
  id INT PRIMARY KEY AUTO_INCREMENT,
  destination_id INT NOT NULL,
  name VARCHAR(200) NOT NULL,
  address TEXT,
  description TEXT,
  image_url TEXT,
  price_per_night DECIMAL(10, 2) NOT NULL,
  facilities TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE,
  INDEX idx_destination (destination_id),
  INDEX idx_price (price_per_night)
);

-- Table: rooms
CREATE TABLE rooms (
  id INT PRIMARY KEY AUTO_INCREMENT,
  hotel_id INT NOT NULL,
  name VARCHAR(100) NOT NULL,
  type VARCHAR(50) NOT NULL,
  capacity INT NOT NULL,
  price_per_night DECIMAL(10, 2) NOT NULL,
  description TEXT,
  image_url TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE CASCADE,
  INDEX idx_hotel (hotel_id)
);

-- Table: bookings
CREATE TABLE bookings (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  destination_id INT NOT NULL,
  hotel_id INT,
  check_in_date DATE NOT NULL,
  check_out_date DATE NOT NULL,
  guests INT NOT NULL,
  total_price DECIMAL(10, 2) NOT NULL,
  status ENUM('pending', 'confirmed', 'paid', 'cancelled') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE,
  FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE SET NULL,
  INDEX idx_user (user_id),
  INDEX idx_status (status),
  INDEX idx_dates (check_in_date, check_out_date)
);

-- Table: booking_details
CREATE TABLE booking_details (
  id INT PRIMARY KEY AUTO_INCREMENT,
  booking_id INT NOT NULL,
  room_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  price_per_night DECIMAL(10, 2) NOT NULL,
  nights INT NOT NULL,
  subtotal DECIMAL(10, 2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX idx_booking (booking_id)
);

-- Table: payments
CREATE TABLE payments (
  id INT PRIMARY KEY AUTO_INCREMENT,
  booking_id INT NOT NULL,
  payment_method VARCHAR(50) NOT NULL,
  amount DECIMAL(10, 2) NOT NULL,
  status ENUM('pending', 'paid', 'failed', 'cancelled') DEFAULT 'pending',
  transaction_id VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
  INDEX idx_booking (booking_id),
  INDEX idx_status (status)
);

-- Table: reviews
CREATE TABLE reviews (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  destination_id INT,
  hotel_id INT,
  booking_id INT NOT NULL,
  rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
  comment TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE,
  FOREIGN KEY (hotel_id) REFERENCES hotels(id) ON DELETE CASCADE,
  FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
  INDEX idx_destination (destination_id),
  INDEX idx_hotel (hotel_id),
  INDEX idx_rating (rating)
);

-- Table: wishlists
CREATE TABLE wishlists (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  destination_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE,
  UNIQUE KEY unique_wishlist (user_id, destination_id),
  INDEX idx_user (user_id)
);

-- Insert Dummy Data

-- Users (password: password123)
INSERT INTO users (name, email, password, phone) VALUES
('Admin User', 'admin@bantentravel.com', '$2a$10$rZ5qYQYQYQYQYQYQYQYQYuKj7vN5xN5xN5xN5xN5xN5xN5xN5xN5x', '081234567890'),
('Tangguh', 'Tangguh@example.com', '$2a$10$rZ5qYQYQYQYQYQYQYQYQYuKj7vN5xN5xN5xN5xN5xN5xN5xN5xN5x', '081234567891'),
('Farel', 'Farel@example.com', '$2a$10$rZ5qYQYQYQYQYQYQYQYQYuKj7vN5xN5xN5xN5xN5xN5xN5xN5xN5x', '081234567892');

-- Destinations
INSERT INTO destinations (name, location, description, image_url, price, latitude, longitude, facilities) VALUES
('Pantai Anyer', 'Anyer, Serang, Banten', 'Pantai Anyer adalah destinasi wisata pantai yang terkenal di Banten dengan pemandangan sunset yang indah dan berbagai aktivitas air. Cocok untuk liburan keluarga dan pasangan.', 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=800', 250000, -6.0333, 105.9833, 'Parkir Luas, Toilet, Mushola, Warung Makan, Spot Foto'),
('Pantai Carita', 'Carita, Pandeglang, Banten', 'Pantai Carita menawarkan keindahan alam yang memukau dengan pasir putih dan air laut yang jernih. Tempat ideal untuk snorkeling dan diving dengan pemandangan Gunung Krakatau.', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800', 200000, -6.2833, 105.7167, 'Parkir, Toilet, Mushola, Restoran, Penyewaan Alat Snorkeling'),
('Tanjung Lesung', 'Panimbang, Pandeglang, Banten', 'Tanjung Lesung adalah resort pantai eksklusif dengan fasilitas lengkap dan pemandangan laut yang menakjubkan. Destinasi premium untuk liburan mewah.', 'https://images.unsplash.com/photo-1506953823976-52e1fdc0149a?w=800', 500000, -6.5667, 105.6667, 'Resort, Spa, Restoran, Water Sports, Golf Course'),
('Pantai Sawarna', 'Sawarna, Lebak, Banten', 'Pantai Sawarna adalah hidden gem di Banten dengan keindahan alam yang masih alami. Terkenal dengan ombaknya yang cocok untuk surfing dan gua-gua eksotis.', 'https://images.unsplash.com/photo-1473496169904-658ba7c44d8a?w=800', 150000, -7.0167, 106.4833, 'Parkir, Toilet, Warung, Camping Ground, Spot Surfing'),
('Ujung Kulon', 'Ujung Kulon, Pandeglang, Banten', 'Taman Nasional Ujung Kulon adalah situs warisan dunia UNESCO dengan keanekaragaman hayati yang luar biasa. Habitat badak Jawa dan destinasi ekowisata terbaik.', 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=800', 750000, -6.7667, 105.3333, 'Trekking, Wildlife Watching, Camping, Pemandu Wisata'),
('Kota Tua Serang', 'Serang, Banten', 'Kota Tua Serang menawarkan wisata sejarah dan budaya dengan bangunan-bangunan bersejarah dari era Kesultanan Banten. Cocok untuk wisata edukasi.', 'https://images.unsplash.com/photo-1533929736458-ca588d08c8be?w=800', 50000, -6.1167, 106.1500, 'Museum, Masjid Agung, Keraton, Parkir, Toilet'),
('Cilegon Heritage', 'Cilegon, Banten', 'Wisata heritage di Cilegon dengan berbagai situs bersejarah dan industri. Menawarkan pengalaman unik mengenal sejarah industri Banten.', 'https://images.unsplash.com/photo-1464207687429-7505649dae38?w=800', 100000, -6.0167, 106.0167, 'Museum, Parkir, Toilet, Cafe'),
('Tangerang Old Town', 'Tangerang, Banten', 'Kota Tua Tangerang dengan bangunan-bangunan kolonial yang masih terawat. Destinasi wisata sejarah dan kuliner yang menarik.', 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=800', 75000, -6.1783, 106.6319, 'Klenteng, Museum, Kuliner, Parkir, Toilet');

-- Hotels
INSERT INTO hotels (destination_id, name, address, description, image_url, price_per_night, facilities) VALUES
(1, 'Anyer Beach Hotel', 'Jl. Raya Karang Bolong, Anyer', 'Hotel tepi pantai dengan pemandangan laut yang indah dan fasilitas lengkap untuk liburan keluarga.', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800', 850000, 'WiFi, AC, TV, Kolam Renang, Restoran, Spa'),
(1, 'Marbella Hotel Anyer', 'Jl. Raya Anyer, Serang', 'Hotel mewah dengan private beach dan berbagai fasilitas rekreasi untuk pengalaman menginap yang tak terlupakan.', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=800', 1200000, 'Private Beach, Pool, Spa, Restaurant, Bar, Water Sports'),
(2, 'Carita Beach Resort', 'Jl. Raya Carita, Pandeglang', 'Resort pantai dengan suasana tropis dan akses langsung ke pantai. Ideal untuk liburan santai.', 'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800', 750000, 'Beach Access, Pool, Restaurant, WiFi, AC'),
(3, 'Tanjung Lesung Beach Hotel', 'Tanjung Lesung Resort, Pandeglang', 'Hotel resort eksklusif dengan fasilitas premium dan pemandangan laut yang spektakuler.', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=800', 1500000, 'Private Beach, Golf, Spa, Fine Dining, Water Sports'),
(4, 'Sawarna Beach Bungalow', 'Pantai Sawarna, Lebak', 'Bungalow sederhana dengan suasana alami dan akses langsung ke pantai. Cocok untuk backpacker.', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800', 350000, 'Fan, Shared Bathroom, Beach Access, Warung'),
(5, 'Ujung Kulon Eco Lodge', 'Taman Nasional Ujung Kulon', 'Penginapan ramah lingkungan di tengah alam liar. Pengalaman menginap yang unik dan edukatif.', 'https://images.unsplash.com/photo-1587061949409-02df41d5e562?w=800', 900000, 'Eco-Friendly, Guided Tours, Meals Included, Nature Activities'),
(6, 'Serang Heritage Hotel', 'Jl. Maulana Hasanudin, Serang', 'Hotel dengan desain heritage yang elegan di pusat kota Serang. Dekat dengan berbagai situs bersejarah.', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=800', 500000, 'WiFi, AC, TV, Restaurant, Meeting Room'),
(8, 'Tangerang Boutique Hotel', 'Jl. Kisamaun, Tangerang', 'Hotel boutique dengan desain modern di kawasan kota tua. Lokasi strategis untuk wisata kuliner.', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=800', 600000, 'WiFi, AC, TV, Cafe, Rooftop Bar');

-- Rooms
INSERT INTO rooms (hotel_id, name, type, capacity, price_per_night, description, image_url) VALUES
(1, 'Deluxe Ocean View', 'Deluxe', 2, 850000, 'Kamar deluxe dengan pemandangan laut langsung', 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800'),
(1, 'Family Suite', 'Suite', 4, 1500000, 'Suite luas untuk keluarga dengan 2 kamar tidur', 'https://images.unsplash.com/photo-1591088398332-8a7791972843?w=800'),
(2, 'Premium Sea View', 'Premium', 2, 1200000, 'Kamar premium dengan balkon menghadap laut', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800'),
(2, 'Honeymoon Suite', 'Suite', 2, 2000000, 'Suite romantis untuk pasangan dengan jacuzzi', 'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800'),
(3, 'Standard Room', 'Standard', 2, 750000, 'Kamar standard dengan fasilitas lengkap', 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800'),
(4, 'Villa Ocean Front', 'Villa', 4, 1500000, 'Villa eksklusif di tepi pantai', 'https://images.unsplash.com/photo-1602002418082-a4443e081dd1?w=800'),
(5, 'Beach Bungalow', 'Bungalow', 2, 350000, 'Bungalow sederhana dengan pemandangan pantai', 'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=800'),
(6, 'Jungle Lodge', 'Lodge', 3, 900000, 'Lodge di tengah hutan dengan suasana alami', 'https://images.unsplash.com/photo-1596394516093-501ba68a0ba6?w=800');

-- Sample Bookings
INSERT INTO bookings (user_id, destination_id, hotel_id, check_in_date, check_out_date, guests, total_price, status) VALUES
(2, 1, 1, '2024-03-15', '2024-03-17', 2, 1700000, 'paid'),
(2, 2, 3, '2024-04-01', '2024-04-03', 4, 1500000, 'confirmed'),
(3, 3, 4, '2024-03-20', '2024-03-22', 2, 3000000, 'pending');

-- Sample Reviews
INSERT INTO reviews (user_id, destination_id, hotel_id, booking_id, rating, comment) VALUES
(2, 1, 1, 1, 5, 'Pengalaman menginap yang luar biasa! Pemandangan pantai sangat indah dan pelayanan hotel sangat memuaskan.'),
(3, 2, 3, 2, 4, 'Hotel yang bagus dengan lokasi strategis. Hanya saja breakfast bisa lebih variatif.');

-- Sample Payments
INSERT INTO payments (booking_id, payment_method, amount, status, transaction_id) VALUES
(1, 'E-Wallet', 1700000, 'paid', 'TRX001234567890'),
(2, 'Bank Transfer', 1500000, 'paid', 'TRX001234567891'),
(3, 'E-Wallet', 3000000, 'pending', 'TRX001234567892');
