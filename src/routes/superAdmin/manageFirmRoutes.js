const express = require('express');
const router = express.Router();

const { authenticateToken } = require('../../middleware/authMiddleware');

const {
    addFirmController,
    updateFirmController,
    getFirmByIdController,
    deleteFirmController,
    updateFirmAccessStatusController,
    updateFirmSuspendStatusController,
    addNotificationController,
    getAllNotificationsController,
    markNotificationAsReadController
} = require('../../controller/superAdmin/manageFirmController');

// ➕ Add a new firm
router.post('/add-firm', authenticateToken, addFirmController);

// 🔁 Update an existing firm
router.put('/update-firm', authenticateToken, updateFirmController);

// 🔍 Get a firm by ID
router.get('/get-allfirm', authenticateToken, getFirmByIdController);

// 🗑️ Delete a firm by ID
router.delete('/delete-firm/:id', authenticateToken, deleteFirmController);

// 🔒 Update firm access status (granted/denied)
router.put('/update-access-status', authenticateToken, updateFirmAccessStatusController);

// ⏸️ Update suspend status route
router.put('/update-suspend-status', authenticateToken, updateFirmSuspendStatusController);

// ➕ Add notification
router.post('/add-notification', authenticateToken, addNotificationController);

// 📥 Get all notifications
router.get('/get-notifications', authenticateToken, getAllNotificationsController);

// ✅ Mark as read
router.put('/mark-as-read', authenticateToken, markNotificationAsReadController);



module.exports = router;
