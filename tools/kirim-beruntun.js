  // ALAT UJI (bukan perangkat): "pengirim virtual" yang mengirim N pengumuman dalam satu detik yang sama.
  const { io } = require('socket.io-client');
  const url = process.argv[2] || 'http://192.168.100.7:3000';
  const prefix = process.argv[3] || 'uji';
  const n = Number(process.argv[4] || 3);
  const socket = io(url, { transports: ['websocket'] });
  socket.on('connect', async () => {
    const now = Date.now();
    await new Promise((r) => setTimeout(r, 1000 - (now % 1000) + 50));
    for (let i = 1; i <= n; i++) {
      socket.emit('announcement:send', {
        senderName: 'SkripUji',
        message: prefix + '-' + i,
        timestamp: new Date().toISOString(),
      });
    }
    setTimeout(() => { socket.close(); process.exit(0); }, 1500);
  });
  socket.on('connect_error', (e) => { console.error('connect_error', e.message); process.exit(1); });
