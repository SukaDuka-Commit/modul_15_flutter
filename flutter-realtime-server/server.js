const express = require('express');
const http = require('http');
const { Server } = require('socket.io');
const app = express();
const server = http.createServer(app);
const io = new Server(server, {
    cors: {
        origin: '*',
        methods: ['GET', 'POST'],
    },
});
const PORT = 3000;
const announcements = [];
io.on('connection', (socket) => {
    console.log('Client connected:', socket.id);

    // Kirim riwayat pengumuman awal
    socket.emit('announcement:history', announcements);

    // Terima event ketika ada pengumuman baru dari client
    socket.on('announcement:send', (data) => {
        console.log('New announcement from', data.senderName, ':', data.message);
        const announcement = {
            senderName: data.senderName,
            message: data.message,
            timestamp: data.timestamp,
        };
        announcements.push(announcement);

        // Broadcast ke semua client lain (kecuali pengirim)
        socket.broadcast.emit('announcement:received', announcement);

    });

    // Event ketika client terputus
    socket.on('disconnect', () => {
        console.log('Client disconnected:', socket.id);
    });
});

// Endpoint sederhana untuk cek server
app.get('/', (req, res) => {
    res.send('Realtime Announcement Server is running.');
});

// Jalankan server
server.listen(PORT, () => {
    console.log('Server listening on port', PORT);
});
