const db = require('../config/database');

exports.getAllDestinations = async (req, res) => {
  try {
    const { search, min_price, max_price, min_rating, page = 1, limit = 10 } = req.query;
    const offset = (page - 1) * limit;

    let query = `
      SELECT d.*, 
        COALESCE(AVG(r.rating), 0) as avg_rating,
        COUNT(DISTINCT r.id) as review_count
      FROM destinations d
      LEFT JOIN reviews r ON d.id = r.destination_id
      WHERE 1=1
    `;
    const params = [];

    if (search) {
      query += ' AND (d.name LIKE ? OR d.location LIKE ? OR d.description LIKE ?)';
      const searchParam = `%${search}%`;
      params.push(searchParam, searchParam, searchParam);
    }

    if (min_price) {
      query += ' AND d.price >= ?';
      params.push(min_price);
    }

    if (max_price) {
      query += ' AND d.price <= ?';
      params.push(max_price);
    }

    query += ' GROUP BY d.id';

    if (min_rating) {
      query += ' HAVING avg_rating >= ?';
      params.push(min_rating);
    }

    query += ' ORDER BY d.created_at DESC LIMIT ? OFFSET ?';
    params.push(parseInt(limit), parseInt(offset));

    const [destinations] = await db.query(query, params);

    // Get total count
    let countQuery = 'SELECT COUNT(DISTINCT d.id) as total FROM destinations d WHERE 1=1';
    const countParams = [];

    if (search) {
      countQuery += ' AND (d.name LIKE ? OR d.location LIKE ? OR d.description LIKE ?)';
      const searchParam = `%${search}%`;
      countParams.push(searchParam, searchParam, searchParam);
    }

    if (min_price) {
      countQuery += ' AND d.price >= ?';
      countParams.push(min_price);
    }

    if (max_price) {
      countQuery += ' AND d.price <= ?';
      countParams.push(max_price);
    }

    const [countResult] = await db.query(countQuery, countParams);
    const total = countResult[0].total;

    res.json({
      success: true,
      data: destinations,
      pagination: {
        page: parseInt(page),
        limit: parseInt(limit),
        total,
        totalPages: Math.ceil(total / limit)
      }
    });
  } catch (error) {
    console.error('Get destinations error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil data destinasi'
    });
  }
};

exports.getDestinationById = async (req, res) => {
  try {
    const { id } = req.params;

    const [destinations] = await db.query(`
      SELECT d.*, 
        COALESCE(AVG(r.rating), 0) as avg_rating,
        COUNT(DISTINCT r.id) as review_count
      FROM destinations d
      LEFT JOIN reviews r ON d.id = r.destination_id
      WHERE d.id = ?
      GROUP BY d.id
    `, [id]);

    if (destinations.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Destinasi tidak ditemukan'
      });
    }

    // Get reviews
    const [reviews] = await db.query(`
      SELECT r.*, u.name as user_name, u.photo_url as user_photo
      FROM reviews r
      JOIN users u ON r.user_id = u.id
      WHERE r.destination_id = ?
      ORDER BY r.created_at DESC
      LIMIT 10
    `, [id]);

    res.json({
      success: true,
      data: {
        ...destinations[0],
        reviews
      }
    });
  } catch (error) {
    console.error('Get destination error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil detail destinasi'
    });
  }
};
