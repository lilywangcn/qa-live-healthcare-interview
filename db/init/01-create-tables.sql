-- 创建医生用户表
CREATE TABLE IF NOT EXISTS `doctors` (
  `id` VARCHAR(50) PRIMARY KEY COMMENT '医生ID',
  `username` VARCHAR(100) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '密码',
  `name` VARCHAR(100) NOT NULL COMMENT '医生姓名',
  `title` VARCHAR(50) NOT NULL COMMENT '职称',
  `department` VARCHAR(100) NOT NULL COMMENT '科室',
  `avatar` VARCHAR(500) COMMENT '头像URL',
  `experience` VARCHAR(100) COMMENT '临床经验',
  `specialties` JSON COMMENT '专业领域（JSON数组）',
  `is_active` TINYINT(1) DEFAULT 1 COMMENT '是否在线（1-在线，0-离线）',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  INDEX `idx_username` (`username`),
  INDEX `idx_department` (`department`),
  INDEX `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='医生用户表';
