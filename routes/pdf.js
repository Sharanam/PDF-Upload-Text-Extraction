const express = require('express');
const router = express.Router();
const auth = require('../middleware/auth');
const { uploadPdf, listPdfs, softDeletePdf } = require('../controllers/pdfController');
const multer = require('multer');
const upload = multer({ dest: 'uploads/' });

router.post('/upload', auth, upload.single('pdf'), uploadPdf);
router.get('/', auth, listPdfs);
router.delete('/:id', auth, softDeletePdf);
module.exports = router;