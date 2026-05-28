const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
require('dotenv').config();
const { Pool } = require('pg');

// Initialize Express app
const app = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Database connection
const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});

// Test database connection
pool.query('SELECT NOW()', (err, res) => {
  if (err) {
    console.error('❌ Database connection failed:', err);
  } else {
    console.log('✅ Database connected:', res.rows[0]);
  }
});

// ============================================
// ROUTES (To be implemented)
// ============================================

// Health check endpoint
app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', message: 'AppLebrate backend is running!' });
});

// Authentication routes (Week 2)
// app.use('/api/auth', require('./routes/auth'));

// User routes (Week 2-3)
// app.use('/api/users', require('./routes/users'));

// Video routes (Week 4)
// app.use('/api/videos', require('./routes/videos'));

// Routine routes (Week 5)
// app.use('/api/routines', require('./routes/routines'));

// Streak routes (Week 6)
// app.use('/api/streaks', require('./routes/streaks'));

// Chat/AI routes (Week 7)
// app.use('/api/chat', require('./routes/chat'));

// Subscription routes (Week 8)
// app.use('/api/subscriptions', require('./routes/subscriptions'));

// ============================================
// ERROR HANDLING
// ============================================

app.use((err, req, res, next) => {
  console.error('❌ Error:', err);
  res.status(500).json({ 
    error: 'Internal server error',
    message: process.env.NODE_ENV === 'development' ? err.message : undefined
  });
});

// ============================================
// START SERVER
// ============================================

app.listen(PORT, () => {
  console.log(`🚀 AppLebrate Backend running on http://localhost:${PORT}`);
  console.log(`📝 Health check: http://localhost:${PORT}/api/health`);
});

module.exports = { app, pool };
