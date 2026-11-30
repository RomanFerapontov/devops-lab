import { createApp } from './app.ts';

const PORT = Number(process.env.PORT) || 8001;
const HOST = process.env.HOST || '127.0.0.1';

createApp().listen(PORT, HOST,  () => {
	console.log(`Server listening on ${HOST}:${PORT}`);
});
