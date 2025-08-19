const mongoose = require('mongoose');
const pdfFileSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  originalName: { type: String, required: true },
  uploadTimestamp: { type: Date, default: Date.now },
  size: { type: Number, required: true },
  text: { type: String, required: true },
  deleted: { type: Boolean, default: false }
});
module.exports = mongoose.model('PdfFile', pdfFileSchema);
