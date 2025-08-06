const express = require('express');
const app = express();

app.get('/', (req, res) => res.send('API Running'));
app.get('/health', (req, res) => res.status(200).send('OK'));

app.listen(10000, () => console.log('Server running on port 10000'));
