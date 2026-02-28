const express = require('express');
const router = express.Router();
const userController = require('../controllers/userController');
const authMiddleware = require('../middleware/auth');

router.use(authMiddleware);

router.put('/profile', userController.updateProfile);
router.put('/password', userController.changePassword);
router.post('/wishlist', userController.addToWishlist);
router.delete('/wishlist/:destination_id', userController.removeFromWishlist);
router.get('/wishlist', userController.getWishlist);

module.exports = router;
