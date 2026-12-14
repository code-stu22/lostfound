# 核心接口文档

## 1. 登录
POST /api/auth/login
参数：{"username":"admin","password":"123456"}
返回：{"code":200,"msg":"success","data":{...}}

## 2. 注册
POST /api/auth/register
参数：{"username":"user2","password":"123456","nickname":"同学"}

## 3. 分页+搜索
GET /api/items/page?page=1&size=10&keyword=一卡通
返回：{"code":200,"data":{"content":[...],"totalElements":3}}

## 4. 发布失物/招领
POST /api/items
参数：{"title":"丢失水杯","type":"LOST","category":"生活用品","location":"教学楼","description":"蓝色","contact":"138...","userId":1}

## 5. 审核/状态流转
PUT /api/items/{id}/audit
参数：{"status":"APPROVED","remark":"通过"}

## 6. 删除
DELETE /api/items/{id}