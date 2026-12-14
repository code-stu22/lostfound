CREATE DATABASE IF NOT EXISTS lostfound_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lostfound_db;

DROP TABLE IF EXISTS `lost_item`;
DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL UNIQUE,
  `password` VARCHAR(100) NOT NULL,
  `nickname` VARCHAR(50),
  `role` VARCHAR(20) NOT NULL DEFAULT 'USER',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `lost_item` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(100) NOT NULL,
  `type` VARCHAR(20) NOT NULL,
  `category` VARCHAR(50),
  `location` VARCHAR(100),
  `description` TEXT,
  `contact` VARCHAR(100),
  `image_url` VARCHAR(255),
  `status` VARCHAR(20) NOT NULL DEFAULT 'PENDING',
  `audit_remark` VARCHAR(255),
  `user_id` BIGINT NOT NULL,
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `user` (`username`, `password`, `nickname`, `role`) VALUES
('admin', '123456', '管理员', 'ADMIN'),
('user', '123456', '普通同学', 'USER');

INSERT INTO `lost_item` (`title`, `type`, `category`, `location`, `description`, `contact`, `status`, `user_id`) VALUES
('丢失一张校园一卡通', 'LOST', '证件', '图书馆三楼', '蓝色卡套，姓名李同学，捡到请联系', '13800000001', 'PENDING', 2),
('捡到黑色雨伞一把', 'FOUND', '生活用品', '一食堂门口', '长柄黑伞，带自动开关', '13800000002', 'APPROVED', 1),
('丢失AirPods耳机', 'LOST', '电子产品', '操场看台', '白色耳机盒，贴了卡通贴纸', '13800000003', 'APPROVED', 2);