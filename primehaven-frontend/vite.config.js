import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    host: true,
    proxy: {
      '/user': { target: 'http://localhost:6001', changeOrigin: true },
      '/auth': { target: 'http://localhost:6001', changeOrigin: true },
      '/admin': { target: 'http://localhost:6001', changeOrigin: true },
      '/properties': { target: 'http://localhost:6001', changeOrigin: true },
      '/property': { target: 'http://localhost:6001', changeOrigin: true },
      '/visits': { target: 'http://localhost:6001', changeOrigin: true },
      '/visit': { target: 'http://localhost:6001', changeOrigin: true },
      '/inquiries': { target: 'http://localhost:6001', changeOrigin: true },
      '/inquiry': { target: 'http://localhost:6001', changeOrigin: true },
    },
  },
  build: {
    chunkSizeWarningLimit: 800,
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom', 'react-router-dom'],
          charts: ['recharts'],
          leaflet: ['leaflet', 'react-leaflet'],
          motion: ['framer-motion'],
          icons: ['lucide-react'],
        },
      },
    },
  },
});
