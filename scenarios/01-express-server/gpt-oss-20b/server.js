const express = require('express');
const app = express();
const PORT = 3000;

// Middleware: parse JSON bodies
app.use(express.json());

// Route: GET /hello
app.get('/hello', (req, res) => {
  res.send('Hello, world!');
});

// Route: POST /echo
app.post('/echo', (req, res) => {
  // Echo back the JSON body that was sent
  res.json({ youSent: req.body });
});

// Start the server
app.listen(PORT, () => {
  console.log(`Server listening on http://localhost:${PORT}`);
});
