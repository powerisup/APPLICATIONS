const express = require('express');
const { Pool } = require('pg');
const redis = require('redis');

const app = express();
app.use(express.json());

// Database connections
const pgPool = new Pool({
  connectionString: process.env.POSTGRES_URL
});

const redisClient = redis.createClient({
  url: process.env.REDIS_URL
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.status(200).send('OK');
});

// Subscribe endpoint
app.post('/api/subscribe', async (req, res) => {
  const { email, name } = req.body;
  
  // Basic validation
  if (!email || !name) {
    return res.status(400).json({ error: 'Email and name are required' });
  }

  try {
    // Save to PostgreSQL
    await pgPool.query(
      'INSERT INTO subscribers(email, name) VALUES($1, $2)',
      [email, name]
    );
    
    // Generate verification token
    const token = Math.random().toString(36).substring(2);
    await redisClient.setEx(`verify:${token}`, 86400, email);
    
    return res.json({ success: true, token });
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: 'Internal server error' });
  }
});

// Verification endpoint
app.get('/api/verify/:token', async (req, res) => {
  const email = await redisClient.get(`verify:${req.params.token}`);
  
  if (!email) {
    return res.status(404).send('Invalid token');
  }
  
  try {
    await pgPool.query(
      'UPDATE subscribers SET is_verified=true WHERE email=$1',
      [email]
    );
    await redisClient.del(`verify:${req.params.token}`);
    return res.send('Email verified successfully!');
  } catch (err) {
    console.error(err);
    return res.status(500).send('Verification failed');
  }
});

// Start server
const PORT = process.env.PORT || 10000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
