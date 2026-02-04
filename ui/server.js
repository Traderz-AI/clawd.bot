const express = require('express');
const path = require('path');
const app = express();

// Serve static React build
app.use(express.static(path.join(__dirname, 'build')));

// API placeholder for future agent orchestration endpoints
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', time: new Date() });
});

// Fallback to React app
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'build', 'index.html'));
});

const PORT = process.env.PORT || 4000;
app.listen(PORT, () => {
  console.log(`clawd.bot UI running on port ${PORT}`);
});
