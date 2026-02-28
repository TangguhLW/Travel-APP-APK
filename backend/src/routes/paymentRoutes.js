const express = require('express');
const router = express.Router();
const paymentController = require('../controllers/paymentController');
const authMiddleware = require('../middleware/auth');

router.use(authMiddleware);

router.post('/', paymentController.createPayment);
router.put('/:id/status', paymentController.updatePaymentStatus);
router.get('/booking/:bookingId', paymentController.getPaymentByBooking);

module.exports = router;
