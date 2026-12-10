const express = require('express');

const dashboardController =
  require('../controllers/dashboard.controller');

const {
  authenticateToken
} = require('../middleware/auth.middleware');

const router = express.Router();

router.get(
  '/summary',
  authenticateToken,
  dashboardController.getDashboardSummary
);

module.exports = router;