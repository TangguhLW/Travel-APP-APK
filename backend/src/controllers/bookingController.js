const db = require('../config/database');

exports.createBooking = async (req, res) => {
  const connection = await db.getConnection();
  
  try {
    await connection.beginTransaction();

    const { 
      destination_id, 
      hotel_id, 
      room_id, 
      check_in_date, 
      check_out_date, 
      guests,
      total_price 
    } = req.body;

    // Validasi
    if (!destination_id || !check_in_date || !check_out_date || !guests) {
      await connection.rollback();
      return res.status(400).json({
        success: false,
        message: 'Data booking tidak lengkap'
      });
    }

    // Insert booking
    const [bookingResult] = await connection.query(
      `INSERT INTO bookings (user_id, destination_id, hotel_id, check_in_date, check_out_date, guests, total_price, status)
       VALUES (?, ?, ?, ?, ?, ?, ?, 'pending')`,
      [req.user.id, destination_id, hotel_id || null, check_in_date, check_out_date, guests, total_price]
    );

    const bookingId = bookingResult.insertId;

    // Insert booking details jika ada room
    if (room_id) {
      const [room] = await connection.query('SELECT * FROM rooms WHERE id = ?', [room_id]);
      
      if (room.length > 0) {
        const nights = Math.ceil((new Date(check_out_date) - new Date(check_in_date)) / (1000 * 60 * 60 * 24));
        const roomPrice = room[0].price_per_night * nights;

        await connection.query(
          `INSERT INTO booking_details (booking_id, room_id, quantity, price_per_night, nights, subtotal)
           VALUES (?, ?, 1, ?, ?, ?)`,
          [bookingId, room_id, room[0].price_per_night, nights, roomPrice]
        );
      }
    }

    await connection.commit();

    // Get booking detail
    const [booking] = await connection.query(`
      SELECT b.*, d.name as destination_name, h.name as hotel_name
      FROM bookings b
      LEFT JOIN destinations d ON b.destination_id = d.id
      LEFT JOIN hotels h ON b.hotel_id = h.id
      WHERE b.id = ?
    `, [bookingId]);

    res.status(201).json({
      success: true,
      message: 'Booking berhasil dibuat',
      data: booking[0]
    });
  } catch (error) {
    await connection.rollback();
    console.error('Create booking error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat membuat booking'
    });
  } finally {
    connection.release();
  }
};

exports.getUserBookings = async (req, res) => {
  try {
    const { status, page = 1, limit = 10 } = req.query;
    const offset = (page - 1) * limit;

    let query = `
      SELECT b.*, 
        d.name as destination_name, 
        d.image_url as destination_image,
        h.name as hotel_name,
        p.status as payment_status,
        p.payment_method
      FROM bookings b
      LEFT JOIN destinations d ON b.destination_id = d.id
      LEFT JOIN hotels h ON b.hotel_id = h.id
      LEFT JOIN payments p ON b.id = p.booking_id
      WHERE b.user_id = ?
    `;
    const params = [req.user.id];

    if (status) {
      query += ' AND b.status = ?';
      params.push(status);
    }

    query += ' ORDER BY b.created_at DESC LIMIT ? OFFSET ?';
    params.push(parseInt(limit), parseInt(offset));

    const [bookings] = await db.query(query, params);

    res.json({
      success: true,
      data: bookings
    });
  } catch (error) {
    console.error('Get bookings error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil data booking'
    });
  }
};

exports.getBookingById = async (req, res) => {
  try {
    const { id } = req.params;

    const [bookings] = await db.query(`
      SELECT b.*, 
        d.name as destination_name, 
        d.image_url as destination_image,
        d.location as destination_location,
        h.name as hotel_name,
        h.address as hotel_address,
        p.status as payment_status,
        p.payment_method,
        p.amount as payment_amount
      FROM bookings b
      LEFT JOIN destinations d ON b.destination_id = d.id
      LEFT JOIN hotels h ON b.hotel_id = h.id
      LEFT JOIN payments p ON b.id = p.booking_id
      WHERE b.id = ? AND b.user_id = ?
    `, [id, req.user.id]);

    if (bookings.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Booking tidak ditemukan'
      });
    }

    // Get booking details
    const [details] = await db.query(`
      SELECT bd.*, r.name as room_name, r.type as room_type
      FROM booking_details bd
      LEFT JOIN rooms r ON bd.room_id = r.id
      WHERE bd.booking_id = ?
    `, [id]);

    res.json({
      success: true,
      data: {
        ...bookings[0],
        details
      }
    });
  } catch (error) {
    console.error('Get booking error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil detail booking'
    });
  }
};

exports.cancelBooking = async (req, res) => {
  try {
    const { id } = req.params;

    const [result] = await db.query(
      'UPDATE bookings SET status = "cancelled" WHERE id = ? AND user_id = ? AND status = "pending"',
      [id, req.user.id]
    );

    if (result.affectedRows === 0) {
      return res.status(400).json({
        success: false,
        message: 'Booking tidak dapat dibatalkan'
      });
    }

    res.json({
      success: true,
      message: 'Booking berhasil dibatalkan'
    });
  } catch (error) {
    console.error('Cancel booking error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat membatalkan booking'
    });
  }
};
