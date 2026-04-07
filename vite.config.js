import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import path from 'path'

// Vite配置文件
export default defineConfig({
  plugins: [vue()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src') // 配置@别名指向src目录
    }
  },
  server: {
    port: 3000, // 开发服务器端口
    host: '0.0.0.0', // 允许外部访问（支持手机访问）
    open: false // 不自动打开浏览器
  }
})
