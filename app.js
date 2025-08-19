const express = require('express');
const mongoose = require('mongoose');
require('dotenv').config();

const app = express();
app.use(express.json());

mongoose.connect(process.env.MONGO_URI);

app.use('/api/auth', require('./routes/auth'));
app.use('/api/pdfs', require('./routes/pdf'));

app.listen(3000, () => console.log('Server started and listening on port 3000'));
