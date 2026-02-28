const db = require('../config/database');

exports.createPayment = async (req, res) => {
  try {
    const { booking_id, payment_method, amount } = req.body;

    // Validasi booking
    const [bookings] = await db.query(
      'SELECT * FROM bookings WHERE id = ? AND user_id = ?',
      [booking_id, req.user.id]
    );

    if (bookings.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Booking tidak ditemukan'
      });
    }

    // Insert payment
    const [result] = await db.query(
      `INSERT INTO payments (booking_id, payment_method, amount, status)
       VALUES (?, ?, ?, 'pending')`,
      [booking_id, payment_method, amount]
    );

    // Update booking status
    await db.query(
      'UPDATE bookings SET status = "confirmed" WHERE id = ?',
      [booking_id]
    );

    res.status(201).json({
      success: true,
      message: 'Pembayaran berhasil dibuat',
      data: {
        payment_id: result.insertId,
        booking_id,
        payment_method,
        amount,
        status: 'pending'
      }
    });
  } catch (error) {
    console.error('Create payment error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat membuat pembayaran'
    });
  }
};

exports.updatePaymentStatus = async (req, res) => {
  try {
    const { id } = req.params;
    const { status } = req.body;

    if (!['pending', 'paid', 'failed', 'cancelled'].includes(status)) {
      return res.status(400).json({
        success: false,
        message: 'Status pembayaran tidak valid'
      });
    }

    const [result] = await db.query(
      'UPDATE payments SET status = ? WHERE id = ?',
      [status, id]
    );

    if (result.affectedRows === 0) {
      return res.status(404).json({
        success: false,
        message: 'Pembayaran tidak ditemukan'
      });
    }

    // Update booking status jika paid
    if (status === 'paid') {
      await db.query(
        'UPDATE bookings b JOIN payments p ON b.id = p.booking_id SET b.status = "paid" WHERE p.id = ?',
        [id]
      );
    }

    res.json({
      success: true,
      message: 'Status pembayaran berhasil diupdate'
    });
  } catch (error) {
    console.error('Update payment error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengupdate pembayaran'
    });
  }
};

exports.getPaymentByBooking = async (req, res) => {
  try {
    const { bookingId } = req.params;

    const [payments] = await db.query(`
      SELECT p.*, b.user_id
      FROM payments p
      JOIN bookings b ON p.booking_id = b.id
      WHERE p.booking_id = ? AND b.user_id = ?
    `, [bookingId, req.user.id]);

    if (payments.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Pembayaran tidak ditemukan'
      });
    }

    res.json({
      success: true,
      data: payments[0]
    });
  } catch (error) {
    console.error('Get payment error:', error);
    res.status(500).json({
      success: false,
      message: 'Terjadi kesalahan saat mengambil data pembayaran'
    });
  }
};
