<template>
  <div style="padding: 20px; max-width: 1100px; margin: 0 auto;">
    <h1 style="text-align:center;">校园失物招领系统</h1>

    <!-- 登录框 -->
    <div v-if="!user" style="max-width: 400px; margin: 50px auto;">
      <el-card>
        <h3>用户登录</h3>
        <el-form :model="loginForm" label-width="80px">
          <el-form-item label="用户名">
            <el-input v-model="loginForm.username" placeholder="admin 或 user" />
          </el-form-item>
          <el-form-item label="密码">
            <el-input v-model="loginForm.password" type="password" placeholder="123456" />
          </el-form-item>
          <el-button type="primary" @click="login" style="width:100%">登录</el-button>
        </el-form>
      </el-card>
    </div>

    <!-- 登录后主界面 -->
    <div v-else>
      <el-alert :title="'欢迎你，' + user.nickname + '（' + user.role + '）'" type="success" style="margin-bottom:15px;" />
      <el-button @click="user = null" size="small" style="margin-bottom:15px;">退出登录</el-button>

      <!-- 搜索栏 -->
      <el-form :inline="true" style="margin-bottom: 15px;">
        <el-form-item label="关键字">
          <el-input v-model="keyword" placeholder="输入标题搜索" clearable />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="loadPage">搜索</el-button>
        </el-form-item>
        <el-form-item>
          <el-button type="success" @click="dialogVisible = true">发布失物/招领</el-button>
        </el-form-item>
      </el-form>

      <!-- 列表 -->
      <el-table :data="items" border stripe style="width:100%">
        <el-table-column prop="id" label="ID" width="60" />
        <el-table-column prop="title" label="标题" />
        <el-table-column prop="type" label="类型" width="90">
          <template #default="scope">
            {{ scope.row.type === 'LOST' ? '寻物' : '招领' }}
          </template>
        </el-table-column>
        <el-table-column prop="category" label="分类" width="100" />
        <el-table-column prop="location" label="地点" />
        <el-table-column prop="status" label="状态" width="100">
          <template #default="scope">
            <el-tag :type="scope.row.status === 'APPROVED' ? 'success' : (scope.row.status === 'COMPLETED' ? 'info' : 'warning')">
              {{ scope.row.status === 'PENDING' ? '待审核' : (scope.row.status === 'APPROVED' ? '已发布' : '已完成') }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="220">
          <template #default="scope">
            <el-button v-if="scope.row.status === 'PENDING'" type="primary" size="small" @click="audit(scope.row, 'APPROVED')">审核通过</el-button>
            <el-button v-if="scope.row.status === 'APPROVED'" type="success" size="small" @click="audit(scope.row, 'COMPLETED')">标记完成</el-button>
            <el-button type="danger" size="small" @click="del(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <!-- 分页 -->
      <el-pagination
        style="margin-top: 15px;"
        layout="prev, pager, next, total"
        :total="total"
        :page-size="pageSize"
        :current-page="page"
        @current-change="onPageChange"
      />
    </div>

    <!-- 发布弹窗 -->
    <el-dialog v-model="dialogVisible" title="发布信息" width="500px">
      <el-form :model="form" label-width="80px">
        <el-form-item label="标题"><el-input v-model="form.title" /></el-form-item>
        <el-form-item label="类型">
          <el-select v-model="form.type" style="width:100%">
            <el-option label="寻物 (LOST)" value="LOST" />
            <el-option label="招领 (FOUND)" value="FOUND" />
          </el-select>
        </el-form-item>
        <el-form-item label="分类"><el-input v-model="form.category" /></el-form-item>
        <el-form-item label="地点"><el-input v-model="form.location" /></el-form-item>
        <el-form-item label="描述"><el-input type="textarea" v-model="form.description" /></el-form-item>
        <el-form-item label="联系方式"><el-input v-model="form.contact" /></el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitAdd">提交</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import axios from 'axios'
import { ElMessage, ElMessageBox } from 'element-plus'

const API = 'http://localhost:8080/api'
const user = ref(null)
const items = ref([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(10)
const keyword = ref('')
const dialogVisible = ref(false)

const loginForm = ref({ username: 'admin', password: '123456' })
const form = ref({ title: '', type: 'LOST', category: '', location: '', description: '', contact: '', userId: 1 })

async function login() {
  const res = await axios.post(`${API}/auth/login`, loginForm.value)
  if (res.data.code === 200) {
    user.value = res.data.data
    ElMessage.success('登录成功')
    loadPage()
  } else {
    ElMessage.error(res.data.msg)
  }
}

async function loadPage() {
  const res = await axios.get(`${API}/items/page`, {
    params: { page: page.value, size: pageSize.value, keyword: keyword.value }
  })
  items.value = res.data.data.content || []
  total.value = res.data.data.totalElements || 0
}

function onPageChange(p) {
  page.value = p
  loadPage()
}

async function submitAdd() {
  form.value.userId = user.value.id
  const res = await axios.post(`${API}/items`, form.value)
  if (res.data.code === 200) {
    ElMessage.success('发布成功，待审核')
    dialogVisible.value = false
    loadPage()
  } else {
    ElMessage.error(res.data.msg)
  }
}

async function audit(row, status) {
  await axios.put(`${API}/items/${row.id}/audit`, { status, remark: '管理员操作' })
  ElMessage.success('状态已更新')
  loadPage()
}

async function del(id) {
  await ElMessageBox.confirm('确认删除吗？')
  await axios.delete(`${API}/items/${id}`)
  ElMessage.success('已删除')
  loadPage()
}

onMounted(() => {
  // 默认停留在登录页，不自动加载
})
</script>