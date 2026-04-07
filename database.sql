-- ============================================
-- 个人学习记录系统 - 数据库建表脚本
-- 数据库: MySQL 8.0+
-- 字符集: utf8mb4
-- ============================================

-- 创建数据库（如果不存在）
CREATE DATABASE IF NOT EXISTS study_learning_db 
DEFAULT CHARACTER SET utf8mb4 
DEFAULT COLLATE utf8mb4_unicode_ci;

USE study_learning_db;

-- ============================================
-- 1. 学习记录表 (study_records)
-- 用途：记录每次学习的详细信息
-- ============================================
DROP TABLE IF EXISTS study_records;

CREATE TABLE study_records (
  id VARCHAR(36) PRIMARY KEY COMMENT '主键ID（UUID）',
  topic VARCHAR(200) NOT NULL COMMENT '学习主题',
  category VARCHAR(50) NOT NULL COMMENT '技术方向（前端/Vue、Java/Spring、数据库、其他）',
  date DATE NOT NULL COMMENT '学习日期',
  duration INT NOT NULL DEFAULT 0 COMMENT '学习时长（分钟）',
  content TEXT COMMENT '学习内容详细描述',
  problem TEXT COMMENT '学习中遇到的问题',
  solution TEXT COMMENT '问题的解决方法',
  tags VARCHAR(500) COMMENT '标签（JSON数组格式，如：["#Vue","#前端"]）',
  user_id VARCHAR(36) COMMENT '用户ID（预留字段，支持多用户）',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  
  -- 索引优化查询性能
  INDEX idx_date (date) COMMENT '按日期查询索引',
  INDEX idx_category (category) COMMENT '按技术方向筛选索引',
  INDEX idx_user (user_id) COMMENT '按用户查询索引',
  INDEX idx_create_time (create_time) COMMENT '按创建时间排序索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习记录表';

-- ============================================
-- 2. 学习笔记表 (study_notes)
-- 用途：存储Markdown格式的学习笔记
-- ============================================
DROP TABLE IF EXISTS study_notes;

CREATE TABLE study_notes (
  id VARCHAR(36) PRIMARY KEY COMMENT '主键ID（UUID）',
  title VARCHAR(200) NOT NULL COMMENT '笔记标题',
  category VARCHAR(50) NOT NULL COMMENT '分类（前端/Vue、Java/Spring、数据库、算法、其他）',
  content LONGTEXT NOT NULL COMMENT '笔记内容（Markdown格式）',
  user_id VARCHAR(36) COMMENT '用户ID（预留字段，支持多用户）',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  
  -- 索引优化
  INDEX idx_category (category) COMMENT '按分类筛选索引',
  INDEX idx_user (user_id) COMMENT '按用户查询索引',
  INDEX idx_update_time (update_time) COMMENT '按更新时间排序索引',
  FULLTEXT INDEX ft_search (title, content) COMMENT '全文检索索引（支持标题和内容搜索）'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习笔记表';

-- ============================================
-- 3. 学习计划表 (study_plans)
-- 用途：管理学习计划和任务
-- ============================================
DROP TABLE IF EXISTS study_plans;

CREATE TABLE study_plans (
  id VARCHAR(36) PRIMARY KEY COMMENT '主键ID（UUID）',
  title VARCHAR(200) NOT NULL COMMENT '计划标题',
  description TEXT COMMENT '计划详细描述',
  date DATE NOT NULL COMMENT '计划日期（截止日期）',
  priority VARCHAR(10) DEFAULT 'medium' COMMENT '优先级（high-高、medium-中、low-低）',
  completed TINYINT(1) DEFAULT 0 COMMENT '是否完成（0-未完成，1-已完成）',
  reminder TINYINT(1) DEFAULT 1 COMMENT '是否开启提醒（0-关闭，1-开启）',
  user_id VARCHAR(36) COMMENT '用户ID（预留字段，支持多用户）',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  
  -- 索引优化
  INDEX idx_date (date) COMMENT '按日期查询索引',
  INDEX idx_completed (completed) COMMENT '按完成状态筛选索引',
  INDEX idx_priority (priority) COMMENT '按优先级排序索引',
  INDEX idx_user (user_id) COMMENT '按用户查询索引',
  INDEX idx_reminder (reminder) COMMENT '查询需要提醒的计划'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='学习计划表';

-- ============================================
-- 4. 用户表 (users) - 预留扩展
-- 用途：支持多用户登录（当前纯前端版本暂不使用）
-- ============================================
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id VARCHAR(36) PRIMARY KEY COMMENT '用户ID（UUID）',
  username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  password VARCHAR(255) NOT NULL COMMENT '密码（加密存储）',
  email VARCHAR(100) COMMENT '邮箱',
  nickname VARCHAR(50) COMMENT '昵称',
  avatar VARCHAR(255) COMMENT '头像URL',
  motto VARCHAR(200) COMMENT '学习宣言',
  tech_stacks VARCHAR(500) COMMENT '技术栈（JSON数组）',
  status TINYINT(1) DEFAULT 1 COMMENT '账户状态（0-禁用，1-正常）',
  last_login_time DATETIME COMMENT '最后登录时间',
  create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  
  INDEX idx_username (username) COMMENT '用户名索引',
  INDEX idx_email (email) COMMENT '邮箱索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ============================================
-- 插入测试数据（可选）
-- ============================================

-- 插入示例学习记录
INSERT INTO study_records (id, topic, category, date, duration, content, problem, solution, tags) VALUES
(UUID(), 'Vue3组合式API基础', '前端/Vue', CURDATE(), 90, 
 '学习了ref、reactive、computed等核心API', 
 '理解响应式原理有困难', 
 '通过官方文档和视频教程加深理解', 
 '["#Vue", "#前端", "#组合式API"]'),

(UUID(), 'Spring Boot自动配置原理', 'Java/Spring', DATE_SUB(CURDATE(), INTERVAL 1 DAY), 120, 
 '深入分析@EnableAutoConfiguration注解工作机制', 
 '条件注解的理解不够深入', 
 '阅读源码并做笔记整理', 
 '["#SpringBoot", "#Java", "#自动配置"]'),

(UUID(), 'MySQL索引优化实战', '数据库', DATE_SUB(CURDATE(), INTERVAL 2 DAY), 60, 
 '学习B+树索引结构，掌握Explain使用方法', 
 NULL, NULL, 
 '["#MySQL", "#数据库", "#索引优化"]');

-- 插入示例学习笔记
INSERT INTO study_notes (id, title, category, content) VALUES
(UUID(), 'Vue3响应式原理详解', '前端/Vue', 
 '# Vue3 响应式原理\n\n## 核心概念\n\nVue3 使用 **Proxy** 替代了 Vue2 的 Object.defineProperty\n\n### 主要API\n\n```js\nimport { ref, reactive, computed } from ''vue''\n\nconst count = ref(0)\nconst state = reactive({ name: ''Vue'' })\n```\n\n## 优势\n\n- 可以检测到属性的添加和删除\n- 可以直接监听数组变化\n- 性能更好'),

(UUID(), 'Spring Boot常用注解总结', 'Java/Spring', 
 '# Spring Boot 常用注解\n\n## 核心注解\n\n- `@SpringBootApplication`: 启动类注解\n- `@RestController`: RESTful控制器\n- `@Autowired`: 依赖注入\n- `@Service`: 服务层\n- `@Repository`: 数据访问层\n\n## 配置相关\n\n```java\n@Configuration\n@Bean\n@Value("${app.name}")\n```');

-- 插入示例学习计划
INSERT INTO study_plans (id, title, description, date, priority, completed, reminder) VALUES
(UUID(), '完成Vue3官方教程', '系统学习Vue3所有核心特性', DATE_ADD(CURDATE(), INTERVAL 7 DAY), 'high', 0, 1),
(UUID(), 'LeetCode每日一题', '坚持刷算法题提升编程能力', CURDATE(), 'medium', 0, 1),
(UUID(), '阅读Spring源码', '深入理解Spring框架设计思想', DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'low', 0, 0);

-- ============================================
-- 查询验证
-- ============================================

-- 查看所有表
SHOW TABLES;

-- 查看表结构
DESCRIBE study_records;
DESCRIBE study_notes;
DESCRIBE study_plans;

-- 查看测试数据
SELECT * FROM study_records ORDER BY date DESC LIMIT 5;
SELECT * FROM study_notes ORDER BY update_time DESC LIMIT 5;
SELECT * FROM study_plans ORDER BY date ASC LIMIT 5;

-- ============================================
-- 常用查询示例
-- ============================================

-- 1. 查询今日学习记录
-- SELECT * FROM study_records WHERE date = CURDATE();

-- 2. 统计总学习时长（小时）
-- SELECT SUM(duration) / 60 AS total_hours FROM study_records;

-- 3. 按技术方向统计学习时长
-- SELECT category, SUM(duration) AS total_minutes 
-- FROM study_records 
-- GROUP BY category 
-- ORDER BY total_minutes DESC;

-- 4. 计算连续学习天数
-- SELECT COUNT(DISTINCT date) AS study_days FROM study_records;

-- 5. 查询未完成的计划
-- SELECT * FROM study_plans WHERE completed = 0 ORDER BY date ASC;

-- 6. 搜索笔记（全文检索）
-- SELECT * FROM study_notes 
-- WHERE MATCH(title, content) AGAINST('Vue3' IN NATURAL LANGUAGE MODE);

-- ============================================
-- 数据库维护建议
-- ============================================

-- 定期优化表（每月执行一次）
-- OPTIMIZE TABLE study_records;
-- OPTIMIZE TABLE study_notes;
-- OPTIMIZE TABLE study_plans;

-- 备份数据库
-- mysqldump -u root -p study_learning_db > backup_$(date +%Y%m%d).sql
