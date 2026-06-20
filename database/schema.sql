-- ============================================
-- 全民健康医疗知识科普工具 - 数据库建表脚本
-- ============================================

CREATE DATABASE IF NOT EXISTS health_knowledge
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE health_knowledge;

-- 1. 用户表
DROP TABLE IF EXISTS favorites;
DROP TABLE IF EXISTS knowledge;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id          BIGINT       PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
  username    VARCHAR(50)  NOT NULL UNIQUE            COMMENT '用户名',
  password    VARCHAR(255) NOT NULL                   COMMENT '密码（BCrypt加密）',
  nickname    VARCHAR(100) DEFAULT ''                 COMMENT '昵称',
  avatar      VARCHAR(500) DEFAULT ''                 COMMENT '头像URL',
  role        TINYINT      DEFAULT 0                  COMMENT '角色: 0-普通用户 1-专业人员 2-管理员',
  identity    VARCHAR(100) DEFAULT ''                 COMMENT '用户选择的身份，如餐饮从业者、建筑工人等',
  status      TINYINT      DEFAULT 1                  COMMENT '状态: 0-待审核 1-已通过 2-已拒绝',
  phone       VARCHAR(20)  DEFAULT ''                 COMMENT '手机号',
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP  COMMENT '创建时间',
  updated_at  DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_role (role),
  INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 2. 医疗知识分类表
CREATE TABLE categories (
  id          BIGINT       PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
  name        VARCHAR(100) NOT NULL                   COMMENT '分类名称',
  icon        VARCHAR(500) DEFAULT ''                 COMMENT '分类图标',
  sort_order  INT          DEFAULT 0                  COMMENT '排序权重',
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP  COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='医疗知识分类表';

-- 3. 医疗知识表
CREATE TABLE knowledge (
  id            BIGINT       PRIMARY KEY AUTO_INCREMENT COMMENT '知识ID',
  title         VARCHAR(200) NOT NULL                   COMMENT '标题',
  summary       VARCHAR(500) DEFAULT ''                 COMMENT '摘要',
  content       TEXT         NOT NULL                   COMMENT '正文内容（富文本/Markdown）',
  cover_image   VARCHAR(500) DEFAULT ''                 COMMENT '封面图URL',
  category_id   BIGINT       NOT NULL                   COMMENT '分类ID',
  publisher_id  BIGINT       NOT NULL                   COMMENT '发布者ID（专业人员）',
  status        TINYINT      DEFAULT 0                  COMMENT '状态: 0-待审核 1-已发布 2-已下架',
  view_count    INT          DEFAULT 0                  COMMENT '浏览次数',
  created_at    DATETIME     DEFAULT CURRENT_TIMESTAMP  COMMENT '创建时间',
  updated_at    DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX idx_category (category_id),
  INDEX idx_publisher (publisher_id),
  INDEX idx_status (status),
  FOREIGN KEY (category_id)  REFERENCES categories(id),
  FOREIGN KEY (publisher_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='医疗知识表';

-- 4. 收藏表
CREATE TABLE favorites (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '收藏ID',
  user_id      BIGINT NOT NULL                   COMMENT '用户ID',
  knowledge_id BIGINT NOT NULL                   COMMENT '知识ID',
  created_at   DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  UNIQUE KEY uk_user_knowledge (user_id, knowledge_id),
  INDEX idx_user (user_id),
  FOREIGN KEY (user_id)      REFERENCES users(id),
  FOREIGN KEY (knowledge_id) REFERENCES knowledge(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='收藏表';

-- 5. 急救电话表（支撑一键拨号功能）
CREATE TABLE emergency_phones (
  id          BIGINT       PRIMARY KEY AUTO_INCREMENT COMMENT 'ID',
  name        VARCHAR(100) NOT NULL                   COMMENT '名称，如"急救中心"',
  phone       VARCHAR(20)  NOT NULL                   COMMENT '电话号码',
  icon        VARCHAR(500) DEFAULT ''                 COMMENT '图标',
  sort_order  INT          DEFAULT 0                  COMMENT '排序',
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP  COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='急救电话表';
