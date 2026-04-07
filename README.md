# 📚 个人学习记录系统

一个基于 Vue 3 + Vite + Element Plus 构建的个人学习记录网站，帮助你记录和管理编程学习过程。

## ✨ 功能特性

### 1. 学习记录管理
- ✅ 新增/编辑/删除学习记录
- ✅ 记录学习主题、技术方向、学习时长、学习内容、遇到的问题、解决方法
- ✅ 支持标签分类（如 #Vue #SpringBoot）
- ✅ 按技术方向、日期、学习时长筛选和排序

### 2. 学习进度统计
- 📊 每日学习时长柱状图
- 🥧 各技术方向学习占比饼图
- 📈 每周学习趋势折线图
- 🔢 总学习时长、连续学习天数展示

### 3. 学习笔记/知识库
- 📝 支持 Markdown 格式编写笔记
- 💻 代码块语法高亮显示
- 📂 笔记分类管理
- 🔍 笔记搜索功能

### 4. 学习计划管理
- 📅 制定每日/每周学习计划
- ✅ 标记完成状态
- ⏰ 计划到期提醒
- 🎯 优先级设置

### 5. 个人主页
- 👤 展示学习总览数据
- 🚀 技术栈标签展示
- 📋 今日学习计划
- 📝 最近学习记录

## 🛠️ 技术栈

- **前端框架**: Vue 3 (Composition API)
- **构建工具**: Vite 5
- **UI 组件库**: Element Plus
- **状态管理**: Pinia
- **路由**: Vue Router 4
- **图表**: ECharts 5
- **Markdown**: Marked + Highlight.js
- **日期处理**: Day.js
- **数据存储**: localStorage (浏览器本地存储)

## 📦 项目结构

```
study-learning-web/
├── src/
│   ├── layout/              # 布局组件
│   │   └── index.vue       # 主布局（侧边栏+顶部导航）
│   ├── views/              # 页面组件
│   │   ├── Home.vue        # 个人主页
│   │   ├── Records.vue     # 学习记录
│   │   ├── Statistics.vue  # 学习统计
│   │   ├── Notes.vue       # 学习笔记
│   │   └── Plans.vue       # 学习计划
│   ├── stores/             # 状态管理
│   │   └── study.js        # 学习数据store
│   ├── router/             # 路由配置
│   │   └── index.js
│   ├── utils/              # 工具函数
│   │   └── storage.js      # localStorage工具
│   ├── App.vue             # 根组件
│   ├── main.js             # 入口文件
│   └── style.css           # 全局样式
├── index.html              # HTML模板
├── vite.config.js          # Vite配置
├── package.json            # 依赖配置
└── README.md               # 项目说明
```

## 🚀 快速开始

### 环境要求

- Node.js >= 16.x
- npm >= 8.x 或 yarn >= 1.22.x

### 安装步骤

#### 1. 安装依赖

在项目根目录下执行：

```bash
npm install
```

或使用 yarn：

```bash
yarn install
```

#### 2. 启动开发服务器

```bash
npm run dev
```

或：

```bash
yarn dev
```

启动成功后，浏览器会自动打开 `http://localhost:3000`

#### 3. 构建生产版本

```bash
npm run build
```

构建完成后，生成的文件在 `dist` 目录下。

#### 4. 预览生产版本

```bash
npm run preview
```

## 📖 使用说明

### 首次使用

1. **访问个人主页**：查看学习总览和数据统计
2. **添加学习记录**：点击"学习记录"菜单，点击右上角"新增学习记录"按钮
3. **创建学习笔记**：点击"学习笔记"菜单，添加你的技术笔记
4. **制定学习计划**：点击"学习计划"菜单，规划你的学习目标
5. **查看统计数据**：点击"学习统计"菜单，可视化查看学习进度

### 数据说明

- 所有数据存储在浏览器 localStorage 中
- 数据不会丢失（除非清除浏览器缓存）
- 不同浏览器的数据不互通

### 移动端使用

- 系统已做响应式适配，支持手机端访问
- 在小屏幕上侧边栏会自动折叠
- 建议横屏使用以获得更好的体验

## 🎨 UI 设计

- **主色调**: 蓝色系 (#1890ff, #409EFF)
- **风格**: 简洁清爽的程序员风格
- **图标**: Element Plus Icons
- **响应式**: 支持电脑、平板、手机

## 🔄 后续可扩展功能

### 短期优化
1. ✨ 添加数据导出功能（导出为 JSON/Excel）
2. ✨ 添加数据导入功能（从备份恢复）
3. ✨ 添加深色模式切换
4. ✨ 添加更多图表类型（热力图、雷达图等）
5. ✨ 优化移动端体验

### 中期扩展
1. 🔐 用户登录注册功能
2. ☁️ 后端 API 对接（Spring Boot + MySQL）
3. 💾 云端数据同步
4. 📱 开发移动端 APP（UniApp/React Native）
5. 🔔 推送通知功能

### 长期规划
1. 👥 社区分享功能
2. 🏆 学习排行榜
3. 📊 AI 学习建议
4. 🎓 在线课程集成
5. 🌐 多语言支持

## 📝 数据库设计（未来后端版本）

如果需要升级为后端版本，以下是推荐的数据库表设计：

### 学习记录表 (study_records)
```sql
CREATE TABLE study_records (
  id VARCHAR(36) PRIMARY KEY,
  topic VARCHAR(200) NOT NULL COMMENT '学习主题',
  category VARCHAR(50) NOT NULL COMMENT '技术方向',
  date DATE NOT NULL COMMENT '学习日期',
  duration INT NOT NULL COMMENT '学习时长(分钟)',
  content TEXT COMMENT '学习内容',
  problem TEXT COMMENT '遇到的问题',
  solution TEXT COMMENT '解决方法',
  tags VARCHAR(500) COMMENT '标签(JSON数组)',
  user_id VARCHAR(36) COMMENT '用户ID',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_date (date),
  INDEX idx_category (category),
  INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习记录表';
```

### 学习笔记表 (study_notes)
```sql
CREATE TABLE study_notes (
  id VARCHAR(36) PRIMARY KEY,
  title VARCHAR(200) NOT NULL COMMENT '笔记标题',
  category VARCHAR(50) NOT NULL COMMENT '分类',
  content LONGTEXT NOT NULL COMMENT '笔记内容(Markdown)',
  user_id VARCHAR(36) COMMENT '用户ID',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_category (category),
  INDEX idx_user (user_id),
  FULLTEXT INDEX ft_search (title, content) COMMENT '全文检索索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习笔记表';
```

### 学习计划表 (study_plans)
```sql
CREATE TABLE study_plans (
  id VARCHAR(36) PRIMARY KEY,
  title VARCHAR(200) NOT NULL COMMENT '计划标题',
  description TEXT COMMENT '计划描述',
  date DATE NOT NULL COMMENT '计划日期',
  priority VARCHAR(10) DEFAULT 'medium' COMMENT '优先级(high/medium/low)',
  completed BOOLEAN DEFAULT FALSE COMMENT '是否完成',
  reminder BOOLEAN DEFAULT TRUE COMMENT '是否提醒',
  user_id VARCHAR(36) COMMENT '用户ID',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_date (date),
  INDEX idx_completed (completed),
  INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习计划表';
```

## 🐛 常见问题

### Q1: 数据会丢失吗？
A: 数据存储在浏览器 localStorage 中，只要不清除浏览器缓存，数据不会丢失。建议定期导出数据备份。

### Q2: 可以在多个设备间同步数据吗？
A: 当前纯前端版本不支持。如需多设备同步，需要升级为后端版本并部署服务器。

### Q3: 如何修改端口号？
A: 修改 `vite.config.js` 中的 `server.port` 配置。

### Q4: 支持哪些浏览器？
A: 支持 Chrome、Firefox、Safari、Edge 等现代浏览器。不支持 IE。

## 📄 License

MIT License

## 🙏 致谢

感谢以下开源项目：
- [Vue 3](https://vuejs.org/)
- [Element Plus](https://element-plus.org/)
- [ECharts](https://echarts.apache.org/)
- [Vite](https://vitejs.dev/)

---

**祝你学习愉快！🎉**

如有问题或建议，欢迎反馈！
