CREATE DATABASE IF NOT EXISTS oa_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE oa_db;

DROP TABLE IF EXISTS sys_user;
DROP TABLE IF EXISTS sys_notice;
DROP TABLE IF EXISTS sys_leave;

CREATE TABLE sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    real_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    status INT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE sys_notice (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    type INT DEFAULT 1,
    status INT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE sys_leave (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    user_name VARCHAR(50),
    type INT,
    start_date DATE,
    end_date DATE,
    days INT,
    reason TEXT,
    status INT DEFAULT 0,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO sys_user (username, password, real_name, phone, email, status) VALUES
('admin', '123456', '管理员', '13800138000', 'admin@oa.com', 1),
('zhangsan', '123456', '张三', '13800138001', 'zhangsan@oa.com', 1),
('lisi', '123456', '李四', '13800138002', 'lisi@oa.com', 1);

INSERT INTO sys_notice (title, content, type, status) VALUES
('系统上线通知', 'OA系统正式上线，欢迎大家使用！', 1, 1),
('使用指南', '请查看系统使用指南，如有问题请联系管理员。', 1, 1);

INSERT INTO sys_leave (user_id, user_name, type, start_date, end_date, days, reason, status) VALUES
(2, '张三', 1, '2026-05-20', '2026-05-22', 3, '家中有事', 0),
(3, '李四', 2, '2026-05-25', '2026-05-25', 1, '看病就医', 1);