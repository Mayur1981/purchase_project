const express = require('express');

const supplierResponseController =
    require('../controllers/supplierResponse.controller');

const {
    authenticateToken
} = require('../middleware/auth.middleware');

const {
    authorizeRoles
} = require('../middleware/role.middleware');

const router = express.Router();


// =========================================================
// GET MY ASSIGNED PURCHASE ENQUIRIES
// =========================================================

router.get(
    '/admin',
    authenticateToken,
    authorizeRoles('PURCHASE_ADMIN'),
    supplierResponseController.getAllSupplierResponsesForAdmin
);




router.get(
    '/my-enquiries',
    authenticateToken,
    authorizeRoles('SUPPLIER'),
    supplierResponseController.getMyEnquiries
);


// =========================================================
// GET PURCHASE ENQUIRY DETAILS
// =========================================================

router.get(
    '/:enquiryId',
    authenticateToken,
    authorizeRoles('SUPPLIER'),
    supplierResponseController.getEnquiryDetails
);


// =========================================================
// SAVE RESPONSE DRAFT
// =========================================================

router.post(
    '/:enquiryId/draft',
    authenticateToken,
    authorizeRoles('SUPPLIER'),
    supplierResponseController.saveDraft
);


// =========================================================
// SUBMIT SUPPLIER RESPONSE
// =========================================================

router.post(
    '/:enquiryId/submit',
    authenticateToken,
    authorizeRoles('SUPPLIER'),
    supplierResponseController.submitResponse
);


// =========================================================
// EXPORT
// =========================================================

module.exports = router;