# Banten Travel - Aplikasi Booking Liburan

Aplikasi mobile booking liburan berbasis Flutter untuk wilayah Banten (Anyer, Carita, Tanjung Lesung, Pantai Sawarna, Ujung Kulon, Serang, Cilegon, Tangerang) dengan backend Node.js + Express + MySQL.

## 🚀 Fitur Utama

### Frontend (Flutter)
- ✅ Clean Architecture (Feature-based, Scalable, SOLID)
- ✅ Material Design 3 dengan UI/UX Premium
- ✅ State Management: Riverpod
- ✅ Authentication lengkap (Register, Login, Logout, JWT, Auto Login)
- ✅ Destinasi wisata dengan gambar, rating, harga, fasilitas
- ✅ Booking & Hotel (pilih tanggal, jumlah tamu, total harga otomatis)
- ✅ Riwayat booking dengan status tracking
- ✅ Search & Filter (harga, rating)
- ✅ Shimmer loading & skeleton screens
- ✅ Pull-to-refresh
- ✅ Empty & error state UI
- ✅ Splash screen & Onboarding
- ✅ Bottom navigation
- ✅ Responsive semua device
- ✅ Dark mode support

### Backend (Node.js + Express)
- ✅ RESTful API
- ✅ JWT Authentication
- ✅ Password hashing dengan bcrypt
- ✅ CRUD lengkap (User, Destinasi, Hotel, Booking, Payment, Review)
- ✅ Middleware authentication
- ✅ Request validation
- ✅ Response standar
- ✅ Error handling

### Database (MySQL)
- ✅ Schema lengkap dengan relasi
- ✅ Primary key, Foreign key, Index
- ✅ Dummy data untuk testing
- ✅ 8 tabel: users, destinations, hotels, rooms, bookings, booking_details, payments, reviews, wishlists

## 📋 Prerequisites

### Backend
- Node.js (v16 atau lebih baru)
- MySQL (v8 atau lebih baru)
- npm atau yarn

### Frontend
- Flutter SDK (v3.0 atau lebih baru)
- Android Studio / VS Code
- Android SDK untuk build APK

## 🛠️ Instalasi

### 1. Setup Database

```bash
# Login ke MySQL
mysql -u root -p

# Import schema dan data
mysql -u root -p < database/schema.sql

# Atau manual:
# 1. Buka MySQL Workbench atau phpMyAdmin
# 2. Buat database baru: banten_travel
# 3. Import file database/schema.sql
```

### 2. Setup Backend

```bash
# Masuk ke folder backend
cd backend

# Install dependencies
npm install

# Edit file .env sesuai konfigurasi MySQL Anda
# DB_HOST=localhost
# DB_USER=root
# DB_PASSWORD=your_password
# DB_NAME=banten_travel

# Jalankan server
npm start

# Atau untuk development dengan auto-reload
npm run dev
```

Server akan berjalan di `http://localhost:3000`

### 3. Setup Frontend

```bash
# Masuk ke folder frontend
cd frontend

# Install dependencies
flutter pub get

# Edit file lib/core/constants/api_constants.dart
# Ganti baseUrl dengan IP komputer Anda jika testing di device fisik
# Contoh: static const String baseUrl = 'http://192.168.1.100:3000/api';

# Jalankan aplikasi
flutter run

# Atau build APK untuk production
flutter build apk --release

# APK akan tersedia di: build/app/outputs/flutter-apk/app-release.apk
```

## 📱 Testing Aplikasi

### Akun Testing
Gunakan akun berikut untuk login:

```
Email: john@example.com
Password: password123
```

Atau daftar akun baru melalui aplikasi.

### API Endpoints

#### Authentication
- POST `/api/auth/register` - Registrasi user baru
- POST `/api/auth/login` - Login user
- GET `/api/auth/profile` - Get profil user (requires auth)

#### Destinations
- GET `/api/destinations` - Get semua destinasi (support search, filter)
- GET `/api/destinations/:id` - Get detail destinasi

#### Hotels
- GET `/api/hotels/destination/:destinationId` - Get hotel by destinasi
- GET `/api/hotels/:id` - Get detail hotel

#### Bookings
- POST `/api/bookings` - Buat booking baru (requires auth)
- GET `/api/bookings` - Get booking user (requires auth)
- GET `/api/bookings/:id` - Get detail booking (requires auth)
- PUT `/api/bookings/:id/cancel` - Cancel booking (requires auth)

#### Payments
- POST `/api/payments` - Buat payment (requires auth)
- PUT `/api/payments/:id/status` - Update status payment (requires auth)
- GET `/api/payments/booking/:bookingId` - Get payment by booking (requires auth)

#### Reviews
- POST `/api/reviews` - Buat review (requires auth)
- GET `/api/reviews/destination/:destinationId` - Get reviews by destinasi

#### User
- PUT `/api/users/profile` - Update profil (requires auth)
- PUT `/api/users/password` - Ubah password (requires auth)
- POST `/api/users/wishlist` - Tambah wishlist (requires auth)
- DELETE `/api/users/wishlist/:destination_id` - Hapus wishlist (requires auth)
- GET `/api/users/wishlist` - Get wishlist (requires auth)

## 🏗️ Struktur Project

```
banten-travel/
├── backend/
│   ├── src/
│   │   ├── config/
│   │   │   └── database.js
│   │   ├── controllers/
│   │   │   ├── authController.js
│   │   │   ├── bookingController.js
│   │   │   ├── destinationController.js
│   │   │   ├── hotelController.js
│   │   │   ├── paymentController.js
│   │   │   ├── reviewController.js
│   │   │   └── userController.js
│   │   ├── middleware/
│   │   │   └── auth.js
│   │   └── routes/
│   │       ├── authRoutes.js
│   │       ├── bookingRoutes.js
│   │       ├── destinationRoutes.js
│   │       ├── hotelRoutes.js
│   │       ├── paymentRoutes.js
│   │       ├── reviewRoutes.js
│   │       └── userRoutes.js
│   ├── .env
│   ├── package.json
│   └── server.js
├── frontend/
│   ├── lib/
│   │   ├── core/
│   │   │   ├── constants/
│   │   │   │   └── api_constants.dart
│   │   │   ├── models/
│   │   │   │   ├── booking_model.dart
│   │   │   │   ├── destination_model.dart
│   │   │   │   ├── hotel_model.dart
│   │   │   │   ├── review_model.dart
│   │   │   │   └── user_model.dart
│   │   │   ├── network/
│   │   │   │   └── dio_client.dart
│   │   │   ├── router/
│   │   │   │   └── app_router.dart
│   │   │   └── theme/
│   │   │       └── app_theme.dart
│   │   ├── features/
│   │   │   ├── auth/
│   │   │   │   ├── providers/
│   │   │   │   ├── screens/
│   │   │   │   └── services/
│   │   │   ├── booking/
│   │   │   │   ├── providers/
│   │   │   │   ├── screens/
│   │   │   │   └── services/
│   │   │   ├── destination/
│   │   │   │   ├── providers/
│   │   │   │   ├── screens/
│   │   │   │   └── services/
│   │   │   ├── home/
│   │   │   │   └── screens/
│   │   │   ├── onboarding/
│   │   │   │   └── screens/
│   │   │   └── profile/
│   │   │       └── screens/
│   │   └── main.dart
│   └── pubspec.yaml
└── database/
    └── schema.sql
```

## 🔧 Konfigurasi

### Backend (.env)
```env
PORT=3000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=banten_travel
JWT_SECRET=banten_travel_secret_key_2024_production_ready
JWT_EXPIRES_IN=7d
```

### Frontend (api_constants.dart)
```dart
// Untuk emulator Android
static const String baseUrl = 'http://10.0.2.2:3000/api';

// Untuk device fisik (ganti dengan IP komputer Anda)
static const String baseUrl = 'http://192.168.1.100:3000/api';

// Untuk iOS simulator
static const String baseUrl = 'http://localhost:3000/api';
```

## 📦 Build APK Production

```bash
cd frontend

# Build APK release
flutter build apk --release

# Build APK split per ABI (ukuran lebih kecil)
flutter build apk --split-per-abi

# APK akan tersedia di:
# build/app/outputs/flutter-apk/app-release.apk
```

## 🐛 Troubleshooting

### Backend tidak bisa connect ke database
- Pastikan MySQL sudah running
- Cek kredensial di file .env
- Pastikan database `banten_travel` sudah dibuat

### Flutter tidak bisa connect ke backend
- Pastikan backend sudah running di port 3000
- Cek baseUrl di api_constants.dart
- Untuk device fisik, gunakan IP komputer (bukan localhost)
- Pastikan firewall tidak memblokir port 3000

### Error saat flutter pub get
- Pastikan Flutter SDK sudah terinstall
- Jalankan `flutter doctor` untuk cek setup
- Coba hapus pubspec.lock dan jalankan lagi

## 📝 Catatan Penting

1. **Password Default**: Semua user dummy menggunakan password `password123`
2. **JWT Token**: Token berlaku selama 7 hari
3. **Image URLs**: Menggunakan Unsplash untuk demo, ganti dengan URL sendiri untuk production
4. **Payment**: Sistem payment masih simulasi/dummy
5. **Google Maps**: Perlu API key untuk fitur maps (belum diimplementasi)

## 🚀 Deployment

### Backend
- Deploy ke Heroku, Railway, atau VPS
- Setup environment variables
- Gunakan PM2 untuk process management

### Database
- Gunakan MySQL hosting (AWS RDS, DigitalOcean, dll)
- Backup database secara berkala

### Frontend
- Upload APK ke Google Play Store
- Atau distribusi via Firebase App Distribution

## 📄 License

MIT License - Bebas digunakan untuk keperluan komersial maupun non-komersial.

## 👨‍💻 Developer

Dibuat dengan ❤️ untuk memudahkan booking liburan di Banten.

---

**Selamat mencoba! Jika ada pertanyaan atau issue, silakan buat issue di repository ini.**
