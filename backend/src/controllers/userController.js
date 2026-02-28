const bcrypt = require('bcryptjs');
const db = require('../config/database');

exports.updateProfile = async (req, res) => {
  try {
    const { name, phone, photo_url } = req.body;
    const updates = [];
    const params = [];

    if (name) {
      updates.push('name = ?');
      params.push(name);
    }

    if (phone) {
      updates.push('phone = ?');
      params.push(phone);
    }

    if (photo_url) {
      updates.push('photo_url = ?');
      params.push(photo_url);
    }

    if (updates.length === 0) {
      return res.status(400).json({
        success: false,
        message: 'Tidak ada data yang diupdate'
      });
    }

    params.push(req.user.id);

    await db.query(
      `UPDATE users SET ${updates.join(', ')} WHERE id = ?`,
      params
    );

    const [users] = await db.query(
      'SELECT id, name, email, phone, photo_url FROM users WHERE id = ?',
      [req.user.id]
    );

    res.json({
      success: true,
      message: 'Profil berhasil diupdate',
      data: users[0]
    });
  } catch (error) {
    console.error('Update profile error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengupdate profil'
    });
  }
};

exports.changePassword = async (req, res) => {
  try {
    const { old_password, new_password } = req.body;

    if (!old_password || !new_password) {
      return res.status(400).json({
        success: false,
        message: 'Password lama dan baru wajib diisi'
      });
    }

    // Get current password
    const [users] = await db.query(
      'SELECT password FROM users WHERE id = ?',
      [req.user.id]
    );

    const isValid = await bcrypt.compare(old_password, users[0].password);

    if (!isValid) {
      return res.status(400).json({
        success: false,
        message: 'Password lama tidak sesuai'
      });
    }

    const hashedPassword = await bcrypt.hash(new_password, 10);

    await db.query(
      'UPDATE users SET password = ? WHERE id = ?',
      [hashedPassword, req.user.id]
    );

    res.json({
      success: true,
      message: 'Password berhasil diubah'
    });
  } catch (error) {
    console.error('Change password error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengubah password'
    });
  }
};

exports.addToWishlist = async (req, res) => {
  try {
    const { destination_id } = req.body;

    // Cek sudah ada atau belum
    const [existing] = await db.query(
      'SELECT id FROM wishlists WHERE user_id = ? AND destination_id = ?',
      [req.user.id, destination_id]
    );

    if (existing.length > 0) {
      return res.status(400).json({
        success: false,
        message: 'Destinasi sudah ada di wishlist'
      });
    }

    await db.query(
      'INSERT INTO wishlists (user_id, destination_id) VALUES (?, ?)',
      [req.user.id, destination_id]
    );

    res.status(201).json({
      success: true,
      message: 'Berhasil ditambahkan ke wishlist'
    });
  } catch (error) {
    console.error('Add wishlist error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat menambahkan wishlist'
    });
  }
};

exports.removeFromWishlist = async (req, res) => {
  try {
    const { destination_id } = req.params;

    await db.query(
      'DELETE FROM wishlists WHERE user_id = ? AND destination_id = ?',
      [req.user.id, destination_id]
    );

    res.json({
      success: true,
      message: 'Berhasil dihapus dari wishlist'
    });
  } catch (error) {
    console.error('Remove wishlist error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat menghapus wishlist'
    });
  }
};

exports.getWishlist = async (req, res) => {
  try {
    const [wishlist] = await db.query(`
      SELECT w.*, d.name, d.location, d.image_url, d.price,
        COALESCE(AVG(r.rating), 0) as avg_rating
      FROM wishlists w
      JOIN destinations d ON w.destination_id = d.id
      LEFT JOIN reviews r ON d.id = r.destination_id
      WHERE w.user_id = ?
      GROUP BY w.id, d.id
      ORDER BY w.created_at DESC
    `, [req.user.id]);

    res.json({
      success: true,
      data: wishlist
    });
  } catch (error) {
    console.error('Get wishlist error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil wishlist'
    });
  }
};
