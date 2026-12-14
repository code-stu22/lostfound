# 校园失物招领系统

## 项目简介
基于 Spring Boot 4 + Java 21 + MySQL 8 + Vue 3 的前后端分离校园失物招领系统。支持用户登录、发布寻物/招领信息、管理员审核状态流转、关键字搜索与分页。

## 技术栈
- 后端：Java 21、Spring Boot 4.1.3、Spring Data JPA、MySQL 8、Maven
- 前端：Vue 3、Vite、Element Plus、Axios

## 目录结构
- backend/ 后端源码
- frontend/ 前端源码
- sql/init.sql 数据库初始化脚本
- RULES.md / prompt-log.md / api.md AI 工程过程档案

## 数据库初始化
在 Navicat 新建 `lostfound_db`（utf8mb4），运行 `sql/init.sql` 导入表和数据。

## 启动方式
1. 后端：IDEA 打开 backend，确认 `application.yaml` 数据库密码正确，运行 `BackendApplication`（8080端口）。
2. 前端：在 frontend 目录执行 `npm install`，再执行 `npm run dev`（5173端口）。

## 默认账号
- 管理员：admin / 123456
- 普通用户：user / 123456 
## ��Ŀ���˵�� 
����Ŀ�����ǰ��˷��뿪����������֧��ʧ�����췢�������״̬��ת���ҳ��ѯ�� 
