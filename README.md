# 全民健康医疗知识科普工具

基于 **鸿蒙 HarmonyOS (ArkTS + ArkUI)** 前端 + **Spring Boot** 后端 + **MySQL** 数据库的全栈应用。

## 📋 项目概述

### 功能模块

| 角色 | 功能 |
|------|------|
| **普通用户** | 登录注册、选择身份（智能推送）、语音搜索、浏览/查看/收藏知识、一键拨打急救电话 |
| **专业人员** | 登录注册、浏览/查看知识、发布医疗知识（需审核） |
| **管理员** | 审核专业人员注册、审核医疗知识、用户账号管理 |

### 核心特性

- 🏥 **急救电话一键拨打** - 集成鸿蒙 Call Kit
- 🎤 **语音输入搜索** - 集成鸿蒙 Speech Kit
- 🧠 **智能推送** - 根据用户身份推送相关知识
- ⭐ **知识收藏** - 收藏感兴趣的健康知识
- ✅ **审核机制** - 专业人员注册和知识发布双重审核

---

## 🏗️ 技术架构

```
┌─────────────────────────────────────┐
│   鸿蒙前端 (ArkTS + ArkUI)           │
│   HarmonyOS API 9+                  │
│   - ArkTS 语言                      │
│   - ArkUI 声明式UI                  │
│   - Speech Kit (语音识别)            │
│   - Call Kit (电话拨打)              │
└──────────────┬──────────────────────┘
               │ HTTP REST API
┌──────────────▼──────────────────────┐
│   后端服务 (Spring Boot 3.2)         │
│   - Java 17                        │
│   - MyBatis-Plus 3.5               │
│   - JWT 认证                       │
│   - BCrypt 密码加密                 │
└──────────────┬──────────────────────┘
               │ JDBC
┌──────────────▼──────────────────────┐
│   MySQL 8.0 数据库                   │
│   - 用户表、知识表、分类表            │
│   - 收藏表、急救电话表               │
└─────────────────────────────────────┘
```

---

## 🚀 快速开始

### 1. 环境准备

| 工具 | 版本要求 |
|------|----------|
| JDK | 17+ |
| Maven | 3.8+ |
| MySQL | 8.0+ |
| DevEco Studio | 4.0+ (鸿蒙开发) |
| Node.js | 16+ (鸿蒙构建) |

### 2. 数据库初始化

```bash
# 1. 登录 MySQL
mysql -u root -p

# 2. 执行建表脚本
source database/schema.sql

# 3. 导入测试数据
source database/data.sql
```

**测试账号：**

| 角色 | 用户名 | 密码 | 说明 |
|------|--------|------|------|
| 管理员 | admin | admin123 | 可审核用户和知识 |
| 专业人员 | doctor_zhang | pro123 | 已通过审核 |
| 专业人员 | expert_wang | pro123 | 待审核状态 |
| 普通用户 | user_chen | user123 | 餐饮从业者 |
| 普通用户 | user_liu | user123 | 建筑工人 |

> ⚠️ 测试数据中的密码为占位符，实际使用时需要通过注册接口生成 BCrypt 加密密码。

### 3. 后端启动

```bash
# 进入后端目录
cd backend

# 修改数据库配置 (如需要)
# 编辑 src/main/resources/application.yml
# 修改 spring.datasource.username 和 password

# 编译并运行
mvn clean package -DskipTests
java -jar target/knowledge-1.0.0.jar

# 或直接使用 Maven 运行
mvn spring-boot:run
```

后端启动后访问: `http://localhost:8080`

### 4. 鸿蒙前端运行

1. 使用 **DevEco Studio** 打开 `frontend/` 目录
2. 修改 API 地址：
   - 编辑 `entry/src/main/ets/utils/HttpUtil.ets`
   - 将 `BASE_URL` 修改为你的后端服务器地址
3. 连接模拟器或真机，点击运行

---

## 📁 项目结构

```
health-knowledge-app/
├── database/                      # 数据库脚本
│   ├── schema.sql                # 建表语句
│   └── data.sql                  # 测试数据
│
├── backend/                       # Spring Boot 后端
│   ├── pom.xml                   # Maven 配置
│   └── src/main/
│       ├── java/com/health/knowledge/
│       │   ├── HealthKnowledgeApplication.java  # 启动类
│       │   ├── config/           # 配置类
│       │   │   ├── CorsConfig.java
│       │   │   ├── JwtInterceptor.java
│       │   │   ├── MybatisPlusConfig.java
│       │   │   ├── SecurityConfig.java
│       │   │   └── WebMvcConfig.java
│       │   ├── controller/       # 控制器
│       │   │   ├── AdminController.java
│       │   │   ├── AuthController.java
│       │   │   ├── CategoryController.java
│       │   │   ├── EmergencyPhoneController.java
│       │   │   ├── FavoriteController.java
│       │   │   └── KnowledgeController.java
│       │   ├── dto/              # 数据传输对象
│       │   ├── entity/           # 实体类
│       │   ├── repository/       # Mapper 接口
│       │   ├── service/          # 服务层
│       │   └── util/             # 工具类
│       └── resources/
│           └── application.yml   # 配置文件
│
└── frontend/                      # 鸿蒙前端
    ├── AppScope/
    │   └── app.json5             # 应用配置
    └── entry/src/main/
        ├── module.json5          # 模块配置
        ├── resources/            # 资源文件
        └── ets/                  # ArkTS 源码
            ├── models/           # 数据模型
            ├── services/         # API 服务
            ├── utils/            # 工具类
            └── pages/            # 页面
                ├── Index.ets     # 启动页
                ├── Login.ets     # 登录页
                ├── Register.ets  # 注册页
                ├── Home.ets      # 首页（知识列表）
                ├── Detail.ets    # 知识详情
                ├── Favorites.ets # 我的收藏
                ├── Publish.ets   # 发布知识
                ├── AdminAudit.ets# 管理员审核
                ├── Emergency.ets # 急救电话
                └── MyKnowledge.ets # 我的知识
```

---

## 📡 API 接口文档

### 认证接口

| 方法 | 路径 | 说明 | 认证 |
|------|------|------|------|
| POST | `/api/auth/login` | 用户登录 | ❌ |
| POST | `/api/auth/register` | 用户注册 | ❌ |
| GET | `/api/auth/info` | 获取当前用户信息 | ✅ |

### 知识接口

| 方法 | 路径 | 说明 | 认证 |
|------|------|------|------|
| GET | `/api/knowledge/published` | 分页查询已发布知识 | ❌ |
| GET | `/api/knowledge/published/{id}` | 获取知识详情 | ❌ |
| POST | `/api/knowledge/publish` | 发布知识 | ✅ 专业人员 |
| PUT | `/api/knowledge/update` | 修改知识 | ✅ 专业人员 |
| PUT | `/api/knowledge/audit/{id}` | 审核知识 | ✅ 管理员 |
| GET | `/api/knowledge/pending` | 待审核知识列表 | ✅ 管理员 |
| GET | `/api/knowledge/mine` | 我的知识列表 | ✅ 专业人员 |

### 分类接口

| 方法 | 路径 | 说明 | 认证 |
|------|------|------|------|
| GET | `/api/categories` | 获取所有分类 | ❌ |

### 收藏接口

| 方法 | 路径 | 说明 | 认证 |
|------|------|------|------|
| POST | `/api/favorites/{knowledgeId}` | 添加收藏 | ✅ |
| DELETE | `/api/favorites/{knowledgeId}` | 取消收藏 | ✅ |
| GET | `/api/favorites` | 我的收藏列表 | ✅ |
| GET | `/api/favorites/check/{knowledgeId}` | 检查是否已收藏 | ✅ |

### 急救电话接口

| 方法 | 路径 | 说明 | 认证 |
|------|------|------|------|
| GET | `/api/emergency/phones` | 获取急救电话列表 | ❌ |

### 管理员接口

| 方法 | 路径 | 说明 | 认证 |
|------|------|------|------|
| GET | `/api/admin/users/pending` | 待审核用户列表 | ✅ 管理员 |
| PUT | `/api/admin/users/audit` | 审核用户 | ✅ 管理员 |
| GET | `/api/admin/users` | 所有用户列表 | ✅ 管理员 |
| PUT | `/api/admin/users/{id}/status` | 禁用/启用用户 | ✅ 管理员 |

---

## 🔧 配置说明

### 后端配置 (application.yml)

```yaml
# 数据库配置
spring.datasource.url: jdbc:mysql://localhost:3306/health_knowledge
spring.datasource.username: root
spring.datasource.password: root

# JWT 密钥（生产环境请修改）
jwt.secret: your-secret-key-here
jwt.expiration: 86400000  # 24小时
```

### 前端配置 (HttpUtil.ets)

```typescript
// 模拟器访问本机
const BASE_URL = 'http://10.0.2.2:8080';

// 真机调试时替换为实际 IP
// const BASE_URL = 'http://192.168.x.x:8080';
```

---

## 📝 开发说明

### 数据库设计要点

1. **用户表 (users)** - 支持三种角色，专业人员需要审核
2. **知识表 (knowledge)** - 支持分类、审核状态、浏览量统计
3. **收藏表 (favorites)** - 用户-知识多对多关系，有唯一约束
4. **急救电话表 (emergency_phones)** - 支持一键拨号功能

### 安全设计

- 密码使用 BCrypt 加密存储
- JWT Token 认证，24小时过期
- 接口权限控制：公开接口 vs 需认证接口
- CORS 跨域配置

---

## 📄 License

MIT License
