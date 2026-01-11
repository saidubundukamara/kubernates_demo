import express from 'express';
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => {
    res.send({
        message: "Hello from a container",
        service: 'hello-node',
        pod: process.env.POD_NAME || 'unknown',
        time: new Date().toISOString()
    });
});

app.get('/readyz', (req, res) => res.status(200).send('ready'));
app.get('/healthz', (req, res) => res.status(200).send('ok'));

app.listen(3000, () => {
    console.log(`Server listening on port ${PORT}`);
});