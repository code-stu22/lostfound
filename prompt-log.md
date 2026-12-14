# Vibe Coding 提示词与排错记录

## 阶段1：项目初始化
提示词：创建 Spring Boot 4 + Java 21 + Maven 后端项目，配置 MySQL 8 和 JPA。
结果：生成 backend 骨架、pom.xml、application.yaml。

## 阶段2：核心业务代码
提示词：按 controller/service/repository/entity/dto/config 分层实现失物招领系统，包含登录注册、失物发布、审核状态流转、分页搜索。
结果：完成 User、LostItem 实体及核心 RESTful 接口。

## 阶段3：前端页面
提示词：使用 Vue3 + Vite + Element Plus + Axios 实现登录页、列表页、发布弹窗、审核操作、分页。
结果：前后端联调成功，页面正常展示。

## 问题排查记录
1. JPA 启动报错 Unable to determine Dialect：在 application.yaml 显式配置 database-platform。
2. JDBC 报 UnsupportedEncodingException: utf8mb4：将 URL 参数改为 characterEncoding=UTF-8。
3. Git 无法运行：安装 Git 并在 IDEA 中指定 D 盘 git.exe 路径。