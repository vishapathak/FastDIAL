import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react-swc'

export default defineConfig({
  plugins: [react()],
  server: {
    port: process.env.VENDOR_PORT || 5174,
    allowedHosts: true,
  },
})
