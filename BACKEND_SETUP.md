# 🚀 前后端联调启动指南

## 已完成的工作

✅ **后端**：Spring Boot + MyBatis + MySQL
✅ **前端**：Vue 3 + Vite + Element Plus  
✅ **API接口**：RESTful风格，支持跨域
✅ **数据联通**：前端通过API调用后端，后端操作MySQL数据库

---

## 📋 启动步骤（重要！按顺序执行）

### 第一步：确认MySQL数据库已准备

1. 确保MySQL服务正在运行
2. 确认已执行 `database.sql` 创建数据库和表
3. 检查 `application.yml` 中的数据库配置是否正确：
   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://localhost:3306/study_learning_db
       username: root  # 改成你的用户名
       password: root  # 改成你的密码
   ```

### 第二步：启动后端（Spring Boot）

在IDEA或命令行中运行：

```bash
# 方式1：使用Maven命令
mvn spring-boot:run

# 方式2：在IDEA中直接运行 Main.java
```

**成功标志**：
```
========================================
  个人学习记录系统后端启动成功！
  访问地址: http://localhost:8080
========================================
```

**测试后端API**：
浏览器访问：http://localhost:8080/api/records
应该能看到JSON格式的学习记录数据

### 第三步：启动前端（Vue 3）

在新的终端窗口中运行：

```bash
npm run dev
```

**成功标志**：
```
VITE v5.4.21  ready in xxx ms
➜  Local:   http://localhost:3000/
```

浏览器会自动打开：http://localhost:3000

---

## 🔍 验证数据联通

### 方法1：查看页面数据

1. 打开 http://localhost:3000
2. 点击"学习记录"菜单
3. 如果能看到数据库中的数据，说明联通成功！

### 方法2：查看浏览器控制台

1. 打开浏览器开发者工具（F12）
2. 切换到 Network（网络）标签
3. 刷新页面
4. 应该能看到对 `http://localhost:8080/api/*` 的请求
5. 状态码应该是 200

### 方法3：测试新增数据

1. 在前端页面新增一条学习记录
2. 点击保存
3. 去MySQL数据库查询：
   ```sql
   SELECT * FROM study_records ORDER BY create_time DESC LIMIT 1;
   ```
4. 如果能看到刚才新增的记录，说明双向联通成功！

---

## 📡 API接口清单

### 学习记录
- `GET /api/records` - 获取所有记录
- `GET /api/records/{id}` - 获取单条记录
- `POST /api/records` - 新增记录
- `PUT /api/records/{id}` - 更新记录
- `DELETE /api/records/{id}` - 删除记录
- `GET /api/records/stats` - 获取统计数据

### 学习笔记
- `GET /api/notes` - 获取所有笔记
- `GET /api/notes/{id}` - 获取单个笔记
- `POST /api/notes` - 新增笔记
- `PUT /api/notes/{id}` - 更新笔记
- `DELETE /api/notes/{id}` - 删除笔记
- `GET /api/notes/search?keyword=xxx` - 搜索笔记

### 学习计划
- `GET /api/plans` - 获取所有计划
- `GET /api/plans/today` - 获取今日计划
- `GET /api/plans/{id}` - 获取单个计划
- `POST /api/plans` - 新增计划
- `PUT /api/plans/{id}` - 更新计划
- `DELETE /api/plans/{id}` - 删除计划

---

## ⚠️ 常见问题

### Q1: 前端请求失败，报错 CORS error

**原因**：跨域问题  
**解决**：已在Controller添加 `@CrossOrigin(origins = "*")`，确保后端正常启动

### Q2: 后端启动失败，报错 Connection refused

**原因**：MySQL未启动或配置错误  
**解决**：
1. 检查MySQL服务是否运行
2. 检查 `application.yml` 中的用户名密码是否正确
3. 确认数据库 `study_learning_db` 已创建

### Q3: 前端页面显示空白，没有数据

**原因**：后端未启动或API地址错误  
**解决**：
1. 确认后端已启动（访问 http://localhost:8080/api/records 测试）
2. 检查 `src/api/index.js` 中的 `BASE_URL` 是否为 `http://localhost:8080/api`
3. 查看浏览器控制台的错误信息

### Q4: 新增数据后页面没有更新

**原因**：前端store的 `loadAllData()` 未正确调用  
**解决**：已在每个增删改方法中调用 `loadAllData()` 重新加载数据

### Q5: 端口被占用

**解决**：
- 后端端口：修改 `application.yml` 中的 `server.port`
- 前端端口：修改 `vite.config.js` 中的 `server.port`

---

## 🎯 架构说明

### 数据流向

```
用户操作 → Vue组件 → Pinia Store → API工具类 → fetch请求
                                              ↓
Spring Boot Controller → Service → Mapper → MySQL
                                              ↓
                                          返回JSON
                                              ↓
Vue组件接收 ← Store更新 ← API响应 ← 前端渲染
```

### 技术栈对应

| 层级 | 技术 | 说明 |
|------|------|------|
| 前端UI | Vue 3 + Element Plus | 页面展示和交互 |
| 状态管理 | Pinia | 管理全局数据 |
| HTTP请求 | Fetch API | 发送HTTP请求 |
| 后端框架 | Spring Boot 3 | RESTful API |
| 持久层 | MyBatis | 数据库操作 |
| 数据库 | MySQL 8 | 数据存储 |

---

## 🔧 开发建议

### 后端开发
1. SQL日志已开启，可在控制台查看执行的SQL
2. 使用Postman或Apifox测试API接口
3. 实体类使用Lombok简化代码

### 前端开发
1. 所有API调用统一在 `src/api/index.js` 中管理
2. 数据存储在Pinia Store中，组件通过store访问
3. 使用Vue Devtools调试状态

### 调试技巧
1. 后端：查看控制台SQL日志
2. 前端：查看浏览器Network标签
3. 数据库：直接使用MySQL客户端查询验证

---

## 📝 下一步优化建议

1. **添加全局错误处理**：统一处理API请求失败
2. **添加Loading状态**：请求时显示加载动画
3. **优化性能**：添加数据缓存，避免频繁请求
4. **添加Token认证**：实现用户登录功能
5. **部署上线**：打包前端，部署到Nginx；后端部署到服务器

---

## ✅ 检查清单

启动前确认：
- [ ] MySQL服务正在运行
- [ ] 数据库和表已创建
- [ ] application.yml配置正确
- [ ] 后端启动成功（8080端口）
- [ ] 前端启动成功（3000端口）
- [ ] 浏览器能访问 http://localhost:3000
- [ ] 页面能显示数据库中的数据
- [ ] 新增/编辑/删除功能正常

---

**🎉 现在你的前后端已经完全联通，可以开始使用了！**
