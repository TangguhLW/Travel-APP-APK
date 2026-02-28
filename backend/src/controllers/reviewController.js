const db = require('../config/database');

exports.createReview = async (req, res) => {
  try {
    const { destination_id, hotel_id, booking_id, rating, comment } = req.body;

    if (!rating || rating < 1 || rating > 5) {
      return res.status(400).json({
        success: false,
        message: 'Rating harus antara 1-5'
      });
    }

    // Cek apakah sudah pernah review
    const [existing] = await db.query(
      'SELECT id FROM reviews WHERE user_id = ? AND booking_id = ?',
      [req.user.id, booking_id]
    );

    if (existing.length > 0) {
      return res.status(400).json({
        success: false,
        message: 'Anda sudah memberikan review untuk booking ini'
      });
    }

    const [result] = await db.query(
      `INSERT INTO reviews (user_id, destination_id, hotel_id, booking_id, rating, comment)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [req.user.id, destination_id || null, hotel_id || null, booking_id, rating, comment]
    );

    res.status(201).json({
      success: true,
      message: 'Review berhasil ditambahkan',
      data: {
        id: result.insertId,
        rating,
        comment
      }
    });
  } catch (error) {
    console.error('Create review error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat menambahkan review'
    });
  }
};

exports.getReviewsByDestination = async (req, res) => {
  try {
    const { destinationId } = req.params;
    const { page = 1, limit = 10 } = req.query;
    const offset = (page - 1) * limit;

    const [reviews] = await db.query(`
      SELECT r.*, u.name as user_name, u.photo_url as user_photo
      FROM reviews r
      JOIN users u ON r.user_id = u.id
      WHERE r.destination_id = ?
      ORDER BY r.created_at DESC
      LIMIT ? OFFSET ?
    `, [destinationId, parseInt(limit), parseInt(offset)]);

    res.json({
      success: true,
      data: reviews
    });
  } catch (error) {
    console.error('Get reviews error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil review'
    });
  }
};
