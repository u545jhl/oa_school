-- 校园OA系统数据库脚本
CREATE DATABASE IF NOT EXISTS school_oa CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE school_oa;

-- 学生表
CREATE TABLE IF NOT EXISTS student (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL UNIQUE COMMENT '学号',
    name VARCHAR(100) NOT NULL COMMENT '姓名',
    gender TINYINT(1) DEFAULT 1 COMMENT '性别 1-男 2-女',
    grade VARCHAR(50) COMMENT '年级',
    class_name VARCHAR(100) COMMENT '班级',
    major VARCHAR(100) COMMENT '专业',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    status TINYINT(1) DEFAULT 1 COMMENT '状态 1-正常 0-休学',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 教师表
CREATE TABLE IF NOT EXISTS teacher (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    teacher_id VARCHAR(50) NOT NULL UNIQUE COMMENT '工号',
    name VARCHAR(100) NOT NULL COMMENT '姓名',
    gender TINYINT(1) DEFAULT 1 COMMENT '性别 1-男 2-女',
    department VARCHAR(100) COMMENT '部门/院系',
    title VARCHAR(50) COMMENT '职称',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    status TINYINT(1) DEFAULT 1 COMMENT '状态 1-在职 0-离职',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 用户表（系统登录）
CREATE TABLE IF NOT EXISTS user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(200) NOT NULL COMMENT '密码',
    real_name VARCHAR(100) COMMENT '真实姓名',
    role TINYINT(1) DEFAULT 1 COMMENT '角色 1-管理员 2-教师 3-学生',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    status TINYINT(1) DEFAULT 1 COMMENT '状态 1-启用 0-禁用',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 公告表
CREATE TABLE IF NOT EXISTS notice (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL COMMENT '标题',
    content TEXT COMMENT '内容',
    type TINYINT(1) DEFAULT 1 COMMENT '类型 1-系统公告 2-教学通知 3-活动通知',
    status TINYINT(1) DEFAULT 1 COMMENT '状态 1-发布 0-草稿',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 请假申请表
CREATE TABLE IF NOT EXISTS `leave` (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT COMMENT '申请人ID',
    user_name VARCHAR(100) COMMENT '申请人姓名',
    type TINYINT(1) DEFAULT 1 COMMENT '类型 1-事假 2-病假 3-请假离校',
    start_date VARCHAR(50) COMMENT '开始日期',
    end_date VARCHAR(50) COMMENT '结束日期',
    days DECIMAL(5,2) COMMENT '天数',
    reason TEXT COMMENT '原因',
    status TINYINT(1) DEFAULT 0 COMMENT '状态 0-待审批 1-已通过 2-已拒绝',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 课程表
CREATE TABLE IF NOT EXISTS course (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL COMMENT '课程名称',
    teacher_id BIGINT COMMENT '授课教师ID',
    teacher_name VARCHAR(100) COMMENT '教师姓名',
    grade VARCHAR(50) COMMENT '适用年级',
    class_name VARCHAR(100) COMMENT '授课班级',
    credit DECIMAL(3,1) COMMENT '学分',
    schedule VARCHAR(200) COMMENT '上课时间',
    classroom VARCHAR(100) COMMENT '上课地点',
    status TINYINT(1) DEFAULT 1 COMMENT '状态 1-正常 0-停课',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 选课表
CREATE TABLE IF NOT EXISTS course_selection (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT COMMENT '学生ID',
    student_name VARCHAR(100) COMMENT '学生姓名',
    course_id BIGINT COMMENT '课程ID',
    course_name VARCHAR(100) COMMENT '课程名称',
    status TINYINT(1) DEFAULT 1 COMMENT '状态 1-已选 0-退选',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '选课时间'
);

-- 成绩表
CREATE TABLE IF NOT EXISTS score (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT COMMENT '学生ID',
    student_name VARCHAR(100) COMMENT '学生姓名',
    course_id BIGINT COMMENT '课程ID',
    course_name VARCHAR(100) COMMENT '课程名称',
    score DECIMAL(5,2) COMMENT '成绩',
    remark VARCHAR(200) COMMENT '备注',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '录入时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
);

-- 初始化数据
INSERT INTO user (username, password, real_name, role, status) VALUES
('admin', '123456', '管理员', 1, 1),
('teacher001', '123456', '张老师', 2, 1),
('student001', '123456', '李同学', 3, 1);

INSERT INTO notice (title, content, type, status) VALUES
('开学通知', '新学期将于9月1日正式开学，请各位同学按时返校报到。', 1, 1),
('课程表更新', '本周课程表已更新，请同学们及时查看。', 2, 1),
('运动会通知', '学校将于10月15日举办秋季运动会，欢迎报名参加。', 3, 1);

INSERT INTO student (student_id, name, gender, grade, class_name, major) VALUES
('2024001', '李明', 1, '大一', '计算机1班', '计算机科学与技术'),
('2024002', '王芳', 2, '大一', '计算机1班', '计算机科学与技术'),
('2024003', '张伟', 1, '大二', '软件工程2班', '软件工程');

INSERT INTO teacher (teacher_id, name, gender, department, title) VALUES
('T001', '张老师', 1, '计算机学院', '副教授'),
('T002', '李老师', 2, '数学学院', '教授'),
('T003', '王老师', 1, '外语学院', '讲师');

INSERT INTO course (course_name, teacher_id, teacher_name, grade, credit, schedule, classroom) VALUES
('高等数学', 2, '李老师', '大一', 4.0, '周一1-2节', '教学楼A301'),
('大学英语', 3, '王老师', '大一', 3.0, '周二3-4节', '教学楼B205'),
('数据结构', 1, '张老师', '大二', 4.0, '周三1-2节', '实验楼C101');

INSERT INTO course_selection (student_id, student_name, course_id, course_name) VALUES
(1, '李明', 1, '高等数学'),
(1, '李明', 2, '大学英语'),
(2, '王芳', 1, '高等数学');

INSERT INTO score (student_id, student_name, course_id, course_name, score) VALUES
(1, '李明', 1, '高等数学', 92.5),
(1, '李明', 2, '大学英语', 88.0),
(2, '王芳', 1, '高等数学', 95.0);

INSERT INTO `leave` (user_name, type, start_date, end_date, days, reason, status) VALUES
('李明', 1, '2024-10-01', '2024-10-03', 3.0, '回家探亲', 0),
('王芳', 2, '2024-10-05', '2024-10-06', 2.0, '身体不适', 1);

COMMIT;

SELECT '校园OA数据库初始化完成!' AS result;
