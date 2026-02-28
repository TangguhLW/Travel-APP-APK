const express = require('express');
const router = express.Router();
const hotelController = require('../controllers/hotelController');

router.get('/destination/:destinationId', hotelController.getHotelsByDestination);
router.get('/:id', hotelController.getHotelById);

module.exports = router;
