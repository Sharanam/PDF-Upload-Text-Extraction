const PdfFile = require('../models/PdfFile');
const pdfParse = require('pdf-parse');
const fs = require('fs');

exports.uploadPdf = async (req, res) => {
  const userId = req.user.uid;
  const userUploads = await PdfFile.countDocuments({ user: userId, deleted: false });
  if (userUploads >= 5)
    return res.status(400).json({ error: 'Upload limit reached (max 5)' });

  const file = req.file;
  const dataBuffer = fs.readFileSync(file.path);
  const data = await pdfParse(dataBuffer);

  await PdfFile.create({
    user: userId,
    originalName: file.originalname,
    size: file.size,
    text: data.text
  });

  fs.unlinkSync(file.path); // Clean up

  res.status(201).json({ message: 'File uploaded and processed' });
};


exports.listPdfs = async (req, res) => {
  const userId = req.user.uid;
  const files = await PdfFile.find({ user: userId, deleted: false });
  res.json(files);
};

exports.softDeletePdf = async (req, res) => {
  const { id } = req.params;
  await PdfFile.findOneAndUpdate({ _id: id, user: req.user.uid }, { deleted: true });
  res.json({ message: 'File soft-deleted' });
};