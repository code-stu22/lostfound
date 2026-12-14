# AI 辅助开发规范 (Vibe Coding Rules)

## 技术栈
- 后端：Java 21 + Spring Boot 4 + Maven 3.9+ + MySQL 8 (utf8mb4)
- 前端：Vue 3 + Vite + Element Plus + Axios
- 架构：严格前后端分离，RESTful JSON 接口

## 分层规范
- 根目录区分 backend/、frontend/、sql/
- 后端按 controller / service / repository / entity / dto / config 分层

## 数据库与编码规范
- 使用 utf8mb4 字符集
- 统一 Result<T> 返回结构
- 跨域通过 CorsConfig 处理