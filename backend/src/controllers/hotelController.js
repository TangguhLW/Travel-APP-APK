const db = require('../config/database');

exports.getHotelsByDestination = async (req, res) => {
  try {
    const { destinationId } = req.params;
    const { min_price, max_price, page = 1, limit = 10 } = req.query;
    const offset = (page - 1) * limit;

    let query = `
      SELECT h.*, 
        COALESCE(AVG(r.rating), 0) as avg_rating,
        COUNT(DISTINCT r.id) as review_count
      FROM hotels h
      LEFT JOIN reviews r ON h.id = r.hotel_id
      WHERE h.destination_id = ?
    `;
    const params = [destinationId];

    if (min_price) {
      query += ' AND h.price_per_night >= ?';
      params.push(min_price);
    }

    if (max_price) {
      query += ' AND h.price_per_night <= ?';
      params.push(max_price);
    }

    query += ' GROUP BY h.id ORDER BY h.created_at DESC LIMIT ? OFFSET ?';
    params.push(parseInt(limit), parseInt(offset));

    const [hotels] = await db.query(query, params);

    res.json({
      success: true,
      data: hotels
    });
  } catch (error) {
    console.error('Get hotels error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil data hotel'
    });
  }
};

exports.getHotelById = async (req, res) => {
  try {
    const { id } = req.params;

    const [hotels] = await db.query(`
      SELECT h.*, 
        COALESCE(AVG(r.rating), 0) as avg_rating,
        COUNT(DISTINCT r.id) as review_count
      FROM hotels h
      LEFT JOIN reviews r ON h.id = r.hotel_id
      WHERE h.id = ?
      GROUP BY h.id
    `, [id]);

    if (hotels.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Hotel tidak ditemukan'
      });
    }

    // Get rooms
    const [rooms] = await db.query(
      'SELECT * FROM rooms WHERE hotel_id = ? ORDER BY price_per_night ASC',
      [id]
    );

    res.json({
      success: true,
      data: {
        ...hotels[0],
        rooms
      }
    });
  } catch (error) {
    console.error('Get hotel error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil detail hotel'
    });
  }
};
