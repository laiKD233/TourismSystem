<template>
  <div class="lineOrders">
    <headerPage></headerPage>
    
    <div class="lineOrders-content">
      <!-- 订单状态过滤器 -->
      <div class="filter-container">
        <el-radio-group v-model="stateFilter" size="medium" @change="handleFilterChange">
          <el-radio-button label="">全部订单</el-radio-button>
          <el-radio-button label="0">待支付</el-radio-button>
          <el-radio-button label="1">待出行</el-radio-button>
          <el-radio-button label="2">已出行</el-radio-button>
          <el-radio-button label="3">已取消</el-radio-button>
          <el-radio-button label="4">已完成</el-radio-button>
        </el-radio-group>
      </div>
      
      <!-- 订单列表卡片 -->
      <el-card class="order-card" v-loading="loading">
        <!-- 空状态显示 -->
        <div v-if="orderList.length === 0 && !loading" class="empty-orders">
          <i class="el-icon-tickets"></i>
          <p>暂无相关订单记录</p>
          <el-button type="primary" @click="goToLineList">去探索旅游线路</el-button>
        </div>
        
        <!-- 订单列表 -->
        <div v-else class="order-list">
          <div v-for="(order, index) in orderList" :key="index" class="order-item">
            <div class="order-header">
              <div class="order-id">
                <i class="el-icon-tickets"></i>
                <span>订单号：{{ order.id }}</span>
              </div>
              <div class="order-status">
                <el-tag :type="getStateType(order.state)" effect="dark">
                  {{ getStateText(order.state) }}
                </el-tag>
              </div>
            </div>
            
            <div class="order-content">
              <div class="order-info">
                <div class="line-name">{{ order.name }}</div>
                <div class="order-details">
                  <div class="detail-item">
                    <span class="label">出行时间：</span>
                    <span class="value time-value">{{ order.travelTime }}</span>
                  </div>
                  <div class="detail-item">
                    <span class="label">出行人数：</span>
                    <span class="value">{{ order.num }}人</span>
                  </div>
                  <div class="detail-item">
                    <span class="label">单价：</span>
                    <span class="value">¥{{ order.price }}/人</span>
                  </div>
                  <div class="detail-item price-item">
                    <span class="label">总价：</span>
                    <span class="value price-value">¥{{ order.totalPrice }}</span>
                  </div>
                </div>
              </div>
              
              <div class="order-actions">
                <el-button size="medium" type="primary" plain @click="viewOrderDetail(order)">查看详情</el-button>
                <el-button 
                  v-if="order.state === 0" 
                  size="medium" 
                  type="success" 
                  @click="payOrder(order)">
                  立即支付
                </el-button>
                <el-button 
                  v-if="order.state === 0 || order.state === 1" 
                  size="medium" 
                  type="danger" 
                  plain
                  @click="cancelOrder(order.id)">
                  取消订单
                </el-button>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 分页 -->
        <div class="pagination-container">
          <el-pagination
            @size-change="handleSizeChange"
            @current-change="handleCurrentChange"
            :current-page="pageNumber"
            :page-sizes="[5, 10, 20, 50]"
            :page-size="pageSize"
            layout="total, sizes, prev, pager, next, jumper"
            :total="total"
            background>
          </el-pagination>
        </div>
      </el-card>
    </div>
    
    <!-- 订单详情对话框 -->
    <el-dialog 
      title="旅游线路订单详情" 
      :visible.sync="orderDetailVisible" 
      width="60%" 
      class="order-detail-dialog"
      :close-on-click-modal="false">
      <div v-if="Object.keys(currentOrder).length > 0" class="detail-container">
        <!-- 订单基本信息区 -->
        <div class="detail-header">
          <div class="detail-title">
            <h2>{{ currentOrder.name }}</h2>
            <el-tag :type="getStateType(currentOrder.state)" effect="dark" size="medium">
              {{ getStateText(currentOrder.state) }}
            </el-tag>
          </div>
          <div class="order-id-info">订单号：{{ currentOrder.id }}</div>
        </div>
        
        <!-- 图片轮播 -->
        <div class="detail-images" v-if="currentOrder.images">
          <el-carousel height="300px" arrow="always" indicator-position="outside">
            <el-carousel-item v-for="(item, index) in currentOrder.images.split(',')" :key="index">
              <div class="image-container">
                <img :src="item" alt="线路图片">
              </div>
            </el-carousel-item>
          </el-carousel>
        </div>
        
        <!-- 订单信息卡片 -->
        <div class="detail-info-section">
          <div class="section-title">
            <i class="el-icon-tickets"></i>
            <span>订单信息</span>
          </div>
          <el-row :gutter="20" class="info-grid">
            <el-col :span="8">
              <div class="info-item">
                <span class="info-label">出行人数</span>
                <span class="info-value">{{ currentOrder.num }}人</span>
              </div>
            </el-col>
            <el-col :span="8">
              <div class="info-item">
                <span class="info-label">单价</span>
                <span class="info-value">¥{{ currentOrder.price }}</span>
              </div>
            </el-col>
            <el-col :span="8">
              <div class="info-item highlight">
                <span class="info-label">总价</span>
                <span class="info-value price-value">¥{{ currentOrder.totalPrice }}</span>
              </div>
            </el-col>
            <el-col :span="12">
              <div class="info-item">
                <span class="info-label">出行时间</span>
                <span class="info-value">{{ currentOrder.travelTime }}</span>
              </div>
            </el-col>
            <el-col :span="12">
              <div class="info-item">
                <span class="info-label">创建时间</span>
                <span class="info-value">{{ currentOrder.createTime }}</span>
              </div>
            </el-col>
          </el-row>
        </div>
        
        <!-- 线路简介 -->
        <div class="detail-intro-section" v-if="currentOrder.introduce">
          <div class="section-title">
            <i class="el-icon-document"></i>
            <span>线路简介</span>
          </div>
          <div class="intro-content">{{ currentOrder.introduce }}</div>
        </div>
        
        <!-- 出行人信息 -->
        <div class="detail-travelers-section" v-if="currentOrder.people">
          <div class="section-title">
            <i class="el-icon-user"></i>
            <span>出行人信息</span>
          </div>
          <div class="travelers-list">
            <div 
              v-for="(person, index) in JSON.parse(currentOrder.people)" 
              :key="index"
              class="traveler-item">
              <div class="traveler-header">
                <div class="traveler-number">出行人 {{index + 1}}</div>
              </div>
              <div class="traveler-details">
                <div class="traveler-detail-item">
                  <span class="detail-label">姓名：</span>
                  <span class="detail-value">{{ person.name }}</span>
                </div>
                <div class="traveler-detail-item">
                  <span class="detail-label">电话：</span>
                  <span class="detail-value">{{ person.tel }}</span>
                </div>
                <div class="traveler-detail-item">
                  <span class="detail-label">身份证：</span>
                  <span class="detail-value">{{ person.idCard }}</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="orderDetailVisible = false" size="medium">关闭</el-button>
        <el-button 
          v-if="currentOrder.state === 0" 
          type="success" 
          size="medium"
          @click="payOrder(currentOrder)">
          立即支付
        </el-button>
        <el-button 
          v-if="currentOrder.state === 0 || currentOrder.state === 1" 
          type="danger" 
          size="medium"
          @click="cancelOrder(currentOrder.id)">
          取消订单
        </el-button>
      </div>
    </el-dialog>
    
    <!-- 支付对话框 -->
    <el-dialog 
      title="订单支付" 
      :visible.sync="paymentDialogVisible" 
      width="40%" 
      class="payment-dialog"
      :close-on-click-modal="false">
      <div class="payment-container">
        <div class="payment-header">
          <div class="line-name">{{ payingOrder.name }}</div>
          <div class="order-id">订单号：{{ payingOrder.id }}</div>
        </div>
        
        <div class="payment-info">
          <div class="payment-row">
            <span class="label">出行时间：</span>
            <span class="value">{{ payingOrder.travelTime }}</span>
          </div>
          <div class="payment-row">
            <span class="label">出行人数：</span>
            <span class="value">{{ payingOrder.num }}人</span>
          </div>
          <div class="payment-amount">
            <span class="amount-label">支付金额</span>
            <span class="amount-value">¥{{ payingOrder.totalPrice }}</span>
          </div>
        </div>
        
        <div class="payment-methods">
          <div class="method-title">
            <i class="el-icon-bank-card"></i>
            <span>选择支付方式</span>
          </div>
          <div class="method-options">
            <div 
              class="method-option" 
              :class="{ 'active': paymentMethod === 1 }"
              @click="paymentMethod = 1">
              <div class="option-icon wechat">
                <i class="el-icon-mobile-phone"></i>
              </div>
              <div class="option-name">微信支付</div>
            </div>
            <div 
              class="method-option" 
              :class="{ 'active': paymentMethod === 2 }"
              @click="paymentMethod = 2">
              <div class="option-icon alipay">
                <i class="el-icon-cold-drink"></i>
              </div>
              <div class="option-name">支付宝</div>
            </div>
            <div 
              class="method-option" 
              :class="{ 'active': paymentMethod === 3 }"
              @click="paymentMethod = 3">
              <div class="option-icon bank">
                <i class="el-icon-bank-card"></i>
              </div>
              <div class="option-name">银行卡</div>
            </div>
          </div>
        </div>
        
        <div class="payment-notice" v-if="paymentMethod">
          <el-alert
            title="模拟支付环境"
            type="info"
            description="实际环境中，这里会跳转到真实的支付界面。点击「确认支付」按钮将直接模拟支付成功。"
            show-icon
            :closable="false">
          </el-alert>
        </div>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="paymentDialogVisible = false" size="medium">取 消</el-button>
        <el-button 
          type="primary" 
          size="medium"
          @click="confirmPayment" 
          :disabled="!paymentMethod"
          :loading="paymentLoading">
          确认支付
        </el-button>
      </div>
    </el-dialog>
    
    <bottomPage></bottomPage>
  </div>
</template>

<script>
  import headerPage from "@/components/header"
  import bottomPage from "@/components/bottom"
  import {getSysLineOrderPage, updateSysLineOrderState, cancelSysLineOrder, getAllOrders} from '@/api/api'
  import axios from 'axios'
  
  export default {
    components: {
      headerPage,
      bottomPage
    },
    data() {
      return {
        loading: true,
        orderList: [],
        pageNumber: 1,
        pageSize: 10,
        total: 0,
        orderDetailVisible: false,
        currentOrder: {},
        paymentDialogVisible: false,
        payingOrder: {},
        paymentMethod: null,
        showDebugTools: false,
        stateFilter: '',
        paymentLoading: false,
      }
    },
    methods: {
      // 获取订单列表
      getOrderList() {
        this.loading = true
        
        // 确保在请求前先加载最新的用户信息
        this.$store.dispatch('loadUserInfo')
        
        // 添加更多日志输出，帮助调试
        console.log('当前用户信息:', this.$store.state.user)
        
        // 先尝试从store中获取userId，如果不存在则从localStorage获取
        let userId = this.$store.state.user ? this.$store.state.user.id : null
        if (!userId) {
          const userInfo = JSON.parse(window.localStorage.getItem('user_info') || '{}')
          userId = userInfo.id
        }
        
        if (!userId) {
          this.$message.warning('未检测到用户信息，请重新登录')
          this.loading = false
          return
        }
        
        const params = {
          pageNumber: this.pageNumber,
          pageSize: this.pageSize,
          userId: userId
        }
        
        // 添加状态过滤
        if (this.stateFilter !== '') {
          params.state = this.stateFilter
        }
        
        // 添加日志输出，帮助调试
        console.log('请求订单列表参数:', params)
        
        getSysLineOrderPage(params).then(res => {
          this.loading = false
          console.log('订单列表响应:', res)
          
          if (res.code == 1000) {
            this.orderList = res.data.records
            this.total = res.data.total
            console.log('获取到的订单列表:', this.orderList)
          } else {
            this.$message.error(res.message || '获取订单列表失败')
            console.error('获取订单列表失败:', res.message)
          }
        }).catch((error) => {
          this.loading = false
          this.$message.error('获取订单列表失败')
          console.error('获取订单列表请求异常:', error)
        })
      },
      
      // 分页处理
      handleSizeChange(val) {
        this.pageSize = val
        this.getOrderList()
      },
      handleCurrentChange(val) {
        this.pageNumber = val
        this.getOrderList()
      },
      
      // 状态过滤变更
      handleFilterChange() {
        this.pageNumber = 1
        this.getOrderList()
      },
      
      // 状态相关
      getStateType(state) {
        switch(state) {
          case 0: return 'info';  // 待支付
          case 1: return 'success';  // 已支付待出行
          case 2: return 'warning';  // 已出行
          case 3: return 'danger';   // 已取消
          case 4: return 'primary';  // 已完成
          default: return 'info';
        }
      },
      getStateText(state) {
        switch(state) {
          case 0: return '待支付';
          case 1: return '待出行';
          case 2: return '已出行';
          case 3: return '已取消';
          case 4: return '已完成';
          default: return '未知状态';
        }
      },
      
      // 操作相关
      viewOrderDetail(order) {
        this.currentOrder = {...order}
        this.orderDetailVisible = true
      },
      
      payOrder(order) {
        this.orderDetailVisible = false // 如果从详情页打开支付，先关闭详情页
        this.payingOrder = {...order}
        this.paymentMethod = null
        this.paymentDialogVisible = true
      },
      
      // 去探索旅游线路
      goToLineList() {
        this.$router.push('/line')
      },
      
      // 支付功能
      confirmPayment() {
        if (!this.paymentMethod) {
          this.$message.warning('请选择支付方式')
          return
        }
        
        const paymentNames = {
          1: '微信支付',
          2: '支付宝',
          3: '银行卡'
        }
        
        const selectedPayment = paymentNames[this.paymentMethod]
        
        this.$confirm(`确认使用${selectedPayment}支付¥${this.payingOrder.totalPrice}?`, '确认支付', {
          confirmButtonText: '确认',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.paymentLoading = true
          this.$message({
            type: 'info',
            message: '支付处理中，请稍候...'
          })
          
          // 使用原生的axios直接请求，避免可能的请求格式问题
          const orderId = this.payingOrder.id
          console.log('支付订单ID:', orderId)
          
          // 直接构建URL，使用路径参数，确保id参数正确传递
          const url = `http://localhost:8080/lineOrder/updateSysLineOrderState?id=${orderId}&state=1`
          console.log('请求URL:', url)
          
          axios.post(url, null, {
            headers: {
              'x_access_token': window.localStorage.getItem('user_token'),
              'Content-Type': 'application/x-www-form-urlencoded'
            }
          }).then(response => {
            this.paymentLoading = false
            const res = response.data
            console.log('支付响应:', res)
            
            if (res.code == 1000) {
              this.$notify({
                title: '支付成功',
                message: `您已成功支付¥${this.payingOrder.totalPrice}，订单状态已更新为"待出行"`,
                type: 'success',
                duration: 3000
              })
              this.paymentDialogVisible = false
              this.getOrderList()
            } else {
              this.$message.error(res.message || '支付失败，请稍后重试')
              console.error('支付失败原因:', res.message)
            }
          }).catch(error => {
            this.paymentLoading = false
            console.error('支付请求异常:', error)
            this.$message.error('支付操作失败，请稍后重试')
          })
        }).catch(() => {
          // 用户取消支付
        })
      },
      
      // 取消订单
      cancelOrder(id) {
        this.$confirm('确认取消该订单吗? 取消后无法恢复', '订单取消确认', {
          confirmButtonText: '确认取消',
          cancelButtonText: '返回',
          type: 'warning'
        }).then(() => {
          this.loading = true
          this.$message({
            type: 'info',
            message: '正在处理，请稍候...'
          })
          
          console.log('取消订单ID:', id)
          
          // 直接构建URL，使用路径参数，确保id参数正确传递
          const url = `http://localhost:8080/lineOrder/cancelSysLineOrder?id=${id}`
          console.log('请求URL:', url)
          
          axios.post(url, null, {
            headers: {
              'x_access_token': window.localStorage.getItem('user_token'),
              'Content-Type': 'application/x-www-form-urlencoded'
            }
          }).then(response => {
            this.loading = false
            const res = response.data
            console.log('取消订单响应:', res)
            
            if (res.code == 1000) {
              this.$notify({
                title: '操作成功',
                message: '订单已成功取消',
                type: 'success',
                duration: 3000
              })
              this.orderDetailVisible = false // 如果从详情页取消订单，关闭详情页
              this.getOrderList()
            } else {
              this.$message.error(res.message || '取消失败，请稍后重试')
              console.error('取消失败原因:', res.message)
            }
          }).catch(error => {
            this.loading = false
            console.error('取消订单异常:', error)
            this.$message.error('取消失败，请稍后重试')
          })
        }).catch(() => {
          // 用户取消操作
        })
      },
      
      debugCheckAllOrders() {
        this.loading = true
        getAllOrders().then(res => {
          this.loading = false
          console.log('所有订单数据:', res)
          if (res.code == 1000) {
            this.$message.success(`找到${res.data.length}条订单记录`)
            // 先尝试检查是否有当前用户的订单
            const userOrders = res.data.filter(order => order.userId === this.$store.state.user.id)
            console.log('当前用户的订单:', userOrders)
            this.$message.info(`其中属于当前用户的订单有${userOrders.length}条`)
            
            // 如果有当前用户的订单，就手动显示
            if (userOrders.length > 0) {
              this.orderList = userOrders
              this.total = userOrders.length
            }
          } else {
            this.$message.error(res.message || '查询所有订单失败')
          }
        }).catch(error => {
          this.loading = false
          this.$message.error('获取所有订单失败')
          console.error('获取所有订单请求异常:', error)
        })
      }
    },
    created() {
      // 组件创建时就加载用户信息
      this.$store.dispatch('loadUserInfo')
    },
    mounted() {
      this.getOrderList()
    }
  }
</script>

<style scoped>
.lineOrders {
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

.lineOrders-content {
  width: 85%;
  max-width: 1200px;
  margin: 30px auto 40px;
  padding-bottom: 20px;
}

/* 过滤器容器 */
.filter-container {
  margin-bottom: 20px;
  background-color: #fff;
  padding: 15px 20px;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
}

/* 订单卡片 */
.order-card {
  border-radius: 8px;
  margin-bottom: 30px;
  overflow: hidden;
}

.order-card >>> .el-card__body {
  padding: 0;
}

/* 空状态 */
.empty-orders {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 80px 0;
  color: #909399;
}

.empty-orders i {
  font-size: 60px;
  color: #dcdfe6;
  margin-bottom: 20px;
}

.empty-orders p {
  font-size: 16px;
  margin-bottom: 20px;
}

/* 订单列表 */
.order-list {
  border-radius: 8px;
  overflow: hidden;
}

.order-item {
  border-bottom: 1px solid #ebeef5;
  background-color: white;
  transition: all 0.3s;
}

.order-item:last-child {
  border-bottom: none;
}

.order-item:hover {
  background-color: #f9f9f9;
}

.order-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 20px;
  background-color: #f9fafb;
  border-bottom: 1px solid #ebeef5;
}

.order-id {
  display: flex;
  align-items: center;
  color: #606266;
  font-size: 14px;
}

.order-id i {
  margin-right: 8px;
  color: #1bbc9b;
}

.order-content {
  padding: 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.order-info {
  flex: 1;
}

.line-name {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 15px;
}

.order-details {
  display: flex;
  flex-wrap: wrap;
  gap: 15px;
}

.detail-item {
  min-width: 150px;
}

.detail-item .label {
  color: #909399;
  font-size: 14px;
  margin-right: 5px;
}

.detail-item .value {
  color: #606266;
  font-size: 14px;
}

.time-value {
  color: #1bbc9b;
  font-weight: 500;
}

.price-item {
  margin-left: auto;
}

.price-value {
  color: #f56c6c;
  font-weight: 600;
  font-size: 16px;
}

.order-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-left: 20px;
}

/* 分页 */
.pagination-container {
  margin-top: 20px;
  padding: 20px;
  text-align: right;
  background-color: white;
  border-top: 1px solid #ebeef5;
}

/* 订单详情对话框 */
.order-detail-dialog >>> .el-dialog {
  border-radius: 8px;
  overflow: hidden;
}

.order-detail-dialog >>> .el-dialog__header {
  background-color: #f5f7fa;
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.order-detail-dialog >>> .el-dialog__body {
  padding: 0;
}

.detail-container {
  overflow: hidden;
}

.detail-header {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.detail-title {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.detail-title h2 {
  margin: 0;
  font-size: 20px;
  color: #303133;
}

.order-id-info {
  color: #909399;
  font-size: 14px;
}

.detail-images {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.image-container {
  width: 100%;
  height: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
  overflow: hidden;
  border-radius: 8px;
}

.image-container img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.detail-info-section, 
.detail-intro-section, 
.detail-travelers-section {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.section-title {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.section-title i {
  margin-right: 8px;
  color: #1bbc9b;
}

.info-grid {
  margin-bottom: 0;
}

.info-item {
  background-color: #f9fafb;
  padding: 15px;
  border-radius: 6px;
  margin-bottom: 15px;
  height: 100%;
}

.info-label {
  display: block;
  color: #909399;
  font-size: 13px;
  margin-bottom: 5px;
}

.info-value {
  color: #303133;
  font-size: 15px;
  font-weight: 500;
}

.highlight .info-value {
  color: #f56c6c;
  font-size: 18px;
  font-weight: 600;
}

.intro-content {
  line-height: 1.8;
  color: #606266;
  background-color: #f9fafb;
  padding: 15px;
  border-radius: 6px;
}

.travelers-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.traveler-item {
  background-color: #f9fafb;
  border-radius: 6px;
  overflow: hidden;
}

.traveler-header {
  background-color: #ecf5ff;
  padding: 10px 15px;
  border-bottom: 1px solid #ebeef5;
}

.traveler-number {
  font-size: 14px;
  font-weight: 600;
  color: #409eff;
}

.traveler-details {
  padding: 15px;
  display: flex;
  flex-wrap: wrap;
  gap: 15px;
}

.traveler-detail-item {
  flex: 1 0 30%;
}

.detail-label {
  color: #909399;
  margin-right: 5px;
}

.detail-value {
  color: #303133;
  font-weight: 500;
}

/* 支付对话框 */
.payment-dialog >>> .el-dialog {
  border-radius: 8px;
  overflow: hidden;
}

.payment-dialog >>> .el-dialog__header {
  background-color: #f5f7fa;
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.payment-dialog >>> .el-dialog__body {
  padding: 0;
}

.payment-container {
  padding: 0;
}

.payment-header {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.payment-header .line-name {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 10px;
}

.payment-header .order-id {
  color: #909399;
  font-size: 14px;
}

.payment-info {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.payment-row {
  margin-bottom: 10px;
}

.payment-row .label {
  color: #909399;
  margin-right: 5px;
}

.payment-row .value {
  color: #303133;
}

.payment-amount {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #fff7e6;
  padding: 15px;
  border-radius: 6px;
  margin-top: 15px;
}

.amount-label {
  color: #e6a23c;
  font-size: 16px;
  font-weight: 500;
}

.amount-value {
  color: #f56c6c;
  font-size: 24px;
  font-weight: 600;
}

.payment-methods {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.method-title {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.method-title i {
  margin-right: 8px;
  color: #1bbc9b;
}

.method-options {
  display: flex;
  gap: 15px;
}

.method-option {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 15px;
  border: 2px solid #ebeef5;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
}

.method-option:hover {
  border-color: #c0c4cc;
}

.method-option.active {
  border-color: #1bbc9b;
  background-color: #f0f9eb;
}

.option-icon {
  font-size: 24px;
  margin-bottom: 8px;
  width: 50px;
  height: 50px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  color: white;
}

.option-icon.wechat {
  background-color: #07c160;
}

.option-icon.alipay {
  background-color: #1677ff;
}

.option-icon.bank {
  background-color: #fa6400;
}

.option-name {
  font-size: 14px;
  color: #606266;
}

.method-option.active .option-name {
  color: #1bbc9b;
  font-weight: 600;
}

.payment-notice {
  padding: 20px;
}

/* 响应式适配 */
@media (max-width: 768px) {
  .lineOrders-content {
    width: 95%;
  }
  
  .order-content {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .order-actions {
    margin-left: 0;
    margin-top: 15px;
    width: 100%;
    justify-content: flex-end;
  }
  
  .detail-item {
    min-width: auto;
    flex: 1 0 100%;
  }
  
  .method-options {
    flex-direction: column;
  }
  
  .order-detail-dialog >>> .el-dialog,
  .payment-dialog >>> .el-dialog {
    width: 95% !important;
    margin-top: 20px !important;
  }
}
</style> 