const app = require('./src/app');

const PORT = process.env.PORT || 8075;

app.listen(PORT, () => {
    console.log(`PDF Backend Server running on port ${PORT}`);
});