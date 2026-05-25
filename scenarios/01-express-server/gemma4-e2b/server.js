const express = require('express');
const app = express();
const port = 3000;

// Middleware to parse incoming JSON payloads
app.use(express.json());

// Basic route handler for the root URL (GET request)
app.get('/', (req, res) => {
  res.send('Welcome to the Basic Express Server!');
});

// Route handler for a specific API endpoint (GET request)
app.get('/api/greeting', (req, res) => {
  res.json({ message: 'Hello from the Express API!' });
});

// Route handler for a POST request (example of handling data)
app.post('/api/data', (req, res) => {
  const data = req.body;
  console.log('Received data:', data);
  res.status(201).json({ received: data, status: 'success' });
});

// Start the server and listen for requests
app.listen(port, () => {
  console.log(`Express server listening at http://localhost:${port}`);
});
