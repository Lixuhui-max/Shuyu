# ShuYou 书友交流平台 - 部署指南

## 环境要求

- Java 17+
- MySQL 8.0+
- Node.js 18+ (仅开发环境需要)

## 快速开始

### 1. 配置数据库

创建 MySQL 数据库：

```sql
CREATE DATABASE project CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

导入数据库结构和数据：

```bash
mysql -u root -p project < database/schema.sql
mysql -u root -p project < database/data.sql
```

### 2. 修改配置

编辑 `backend/application.yml`（如果需要自定义配置）：

```yaml
server:
  port: 8080

spring:
  datasource:
    url: jdbc:mysql://localhost:3306/project?useSSL=false&serverTimezone=Asia/Shanghai
    username: root
    password: your_password
```

### 3. 启动后端服务

```bash
cd backend
java -jar shuyou-server-0.0.1-SNAPSHOT.jar
```

或者使用 Maven：

```bash
cd backend
mvn spring-boot:run
```

### 4. 启动前端服务

开发模式：
```bash
cd frontend
npm install
npm run dev
```

生产模式（已预构建）：
- 前端已预构建在 `frontend/dist` 目录
- 可通过 Nginx 或其他静态文件服务器托管

## 访问地址

- 前端首页：http://localhost:5173
- 后端API：http://localhost:8080/api
- 管理后台：http://localhost:5173/admin

## 默认账号

### 管理员账号
- 邮箱：admin@shuyou.com
- 密码：admin123456

### 普通用户
- 注册后即可使用

## 项目结构

```
deploy/
├── backend/
│   └── shuyou-server-0.0.1-SNAPSHOT.jar  # 后端可执行JAR
├── database/
│   ├── schema.sql                         # 数据库结构
│   └── data.sql                           # 示例数据
├── frontend/
│   └── dist/                              # 前端预构建文件
└── README.md                              # 部署说明
```

## 功能模块

1. **图书管理** - 图书浏览、搜索、收藏
2. **书单管理** - 创建、分享书单
3. **活动管理** - 发起活动、报名参与、审批流程
4. **用户管理** - 用户注册、登录、个人中心
5. **社交互动** - 私信、评论、点赞

## 技术栈

- **前端**: Vue 3 + TypeScript + Vite
- **后端**: Spring Boot 3 + JPA + MySQL
- **认证**: JWT
- **样式**: TailwindCSS 3

## 注意事项

1. 首次启动需要确保 MySQL 服务已运行
2. 数据库连接信息需要正确配置
3. 端口 8080 和 5173 需要保持可用
4. 生产环境建议使用反向代理（如 Nginx）
