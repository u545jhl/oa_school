-- 若已用 school_oa.sql 初始化，请假表名为 `leave`，无需执行本脚本。
-- 若数据库缺少请假表，可执行以下语句（与 school_oa.sql 一致）：
USE school_oa;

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

INSERT INTO `leave` (user_name, type, start_date, end_date, days, reason, status)
SELECT '李明', 1, '2024-10-01', '2024-10-03', 3.0, '回家探亲', 0
WHERE NOT EXISTS (SELECT 1 FROM `leave` LIMIT 1);
