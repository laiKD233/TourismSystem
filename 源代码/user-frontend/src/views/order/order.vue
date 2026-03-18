<template>
  <div class="order-page">
    <headers></headers>
    
    <!-- 内容区域 -->
    <div class="order-container">
      <el-tabs v-model="activeName" type="card" @tab-click="handleClick" class="order-tabs">
        <!-- 景点预约标签页 -->
        <el-tab-pane label="景点预约" name="first">
          <div class="order-list" v-loading="loading">
            <div class="order-grid" v-if="tableData.length > 0">
              <el-card 
                v-for="(item, index) in tableData" 
                :key="index" 
                class="order-card" 
                shadow="hover" 
                @click.native="toOrderInfo(index)">
                <div class="order-card-content">
                  <div class="order-image">
                    <img :src="item.images.split(',')[0]" alt="景点图片">
                    <div class="order-status" :class="getStatusClass(item.state)">
                      {{ getStatusText(item.state) }}
                    </div>
                  </div>
                  <div class="order-info">
                    <h3 class="order-title">{{ item.name }}</h3>
                    <div class="order-meta">
                      <div class="order-meta-item">
                        <i class="el-icon-date"></i> 
                        <span>{{ formatDate(item.time) }}</span>
                      </div>
                      <div class="order-meta-item">
                        <i class="el-icon-user"></i> 
                        <span>{{ item.num }}人</span>
                      </div>
                    </div>
                    <p class="order-desc">{{ item.introduce }}</p>
                    <div class="order-actions">
                      <el-button type="primary" size="small" round>
                        <i class="el-icon-view"></i> 查看详情
                      </el-button>
                      <el-button 
                        v-if="item.state != 5 && item.state != 3 && item.state != 2 && item.state != 4" 
                        type="danger" 
                        size="small" 
                        round 
                        @click.stop="showCancelConfirm(item.id, 'attraction')">
                        <i class="el-icon-close"></i> 取消预约
                      </el-button>
                    </div>
                  </div>
                </div>
              </el-card>
            </div>
            <template v-if="tableData.length > 0"></template>
            
            <!-- 空数据提示 -->
            <div v-if="tableData.length === 0 && !loading" class="empty-data">
              <i class="el-icon-tickets"></i>
              <p>您还没有景点预约记录</p>
              <el-button type="primary" @click="$router.push('/attractions')">去预约景点</el-button>
            </div>
            
            <!-- 分页控件 -->
            <div class="pagination-container" v-if="tableData.length > 0">
              <el-pagination
                background
                :page-sizes="[3, 6, 9, 12]"
                :page-size="search.pageSize"
                :current-page.sync="search.pageNumber"
                layout="total, sizes, prev, pager, next, jumper"
                @size-change="handleSizeChange"
                @current-change="handleCurrentChange"
                :total="total">
              </el-pagination>
            </div>
          </div>
        </el-tab-pane>
        
        <!-- 酒店预约标签页 -->
        <el-tab-pane label="酒店预约" name="second">
          <div class="order-list" v-loading="loading1">
            <div class="order-grid" v-if="tableData1.length > 0">
              <el-card 
                v-for="(item, index) in tableData1" 
                :key="index" 
                class="order-card" 
                shadow="hover" 
                @click.native="toOrderInfo1(index)">
                <div class="order-card-content">
                  <div class="order-image">
                    <img :src="item.images.split(',')[0]" alt="酒店图片">
                    <div class="order-status" :class="getStatusClass(item.state)">
                      {{ getStatusText(item.state) }}
                    </div>
                  </div>
                  <div class="order-info">
                    <h3 class="order-title">{{ item.name }}</h3>
                    <div class="order-meta">
                      <div class="order-meta-item">
                        <i class="el-icon-date"></i> 
                        <span>{{ formatDate(item.time) }}</span>
                      </div>
                      <div class="order-meta-item">
                        <i class="el-icon-user"></i> 
                        <span>{{ item.num }}人</span>
                      </div>
                    </div>
                    <p class="order-desc">{{ item.introduce }}</p>
                    <div class="order-actions">
                      <el-button type="primary" size="small" round>
                        <i class="el-icon-view"></i> 查看详情
                      </el-button>
                      <el-button 
                        v-if="item.state != 5 && item.state != 3 && item.state != 2 && item.state != 4" 
                        type="danger" 
                        size="small" 
                        round 
                        @click.stop="showCancelConfirm(item.id, 'hotel')">
                        <i class="el-icon-close"></i> 取消预约
                      </el-button>
                    </div>
                  </div>
                </div>
              </el-card>
            </div>
            <template v-if="tableData1.length > 0"></template>
            
            <!-- 空数据提示 -->
            <div v-if="tableData1.length === 0 && !loading1" class="empty-data">
              <i class="el-icon-house"></i>
              <p>您还没有酒店预约记录</p>
              <el-button type="primary" @click="$router.push('/hotel')">去预约酒店</el-button>
            </div>
            
            <!-- 分页控件 -->
            <div class="pagination-container" v-if="tableData1.length > 0">
              <el-pagination
                background
                :page-sizes="[3, 6, 9, 12]"
                :page-size="search1.pageSize"
                :current-page.sync="search1.pageNumber"
                layout="total, sizes, prev, pager, next, jumper"
                @size-change="handleSizeChange1"
                @current-change="handleCurrentChange1"
                :total="total1">
              </el-pagination>
            </div>
          </div>
        </el-tab-pane>
      </el-tabs>
    </div>
    
    <!-- 景点预约详情对话框 -->
    <el-dialog
      title="景点预约详情"
      :visible.sync="dialogVisible"
      width="500px"
      class="order-dialog">
      <div class="order-detail">
        <div class="order-detail-status">
          <el-tag :type="getTagType(state)">{{ getStatusText(state) }}</el-tag>
        </div>
        
        <div class="order-detail-section">
          <h4 class="section-title"><i class="el-icon-date"></i> 预约信息</h4>
          <div class="section-content">
            <div class="detail-item">
              <span class="detail-label">预约日期:</span>
              <span class="detail-value">{{ formatDate(date1) }}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">预约人数:</span>
              <span class="detail-value">{{ num }}人</span>
            </div>
          </div>
        </div>
        
        <div class="order-detail-section">
          <h4 class="section-title"><i class="el-icon-user"></i> 预约人信息</h4>
          <div class="section-content">
            <div class="visitor-info" v-for="(item, index) in people" :key="index">
              <div class="detail-item">
                <span class="detail-label">姓名:</span>
                <span class="detail-value">{{ item.name }}</span>
              </div>
              <div class="detail-item">
                <span class="detail-label">电话:</span>
                <span class="detail-value">{{ item.tel }}</span>
              </div>
              <div class="detail-item">
                <span class="detail-label">身份证:</span>
                <span class="detail-value">{{ item.idCard }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
      <span slot="footer" class="dialog-footer">
        <el-button @click="close" size="small">关 闭</el-button>
        <el-button 
          type="danger" 
          v-if="state != 5 && state != 3 && state != 2 && state != 4" 
          @click="editSysAttractionOrder" 
          size="small">取消预约</el-button>
      </span>
    </el-dialog>

    <!-- 酒店预约详情对话框 -->
    <el-dialog
      title="酒店预约详情"
      :visible.sync="dialogVisible1"
      width="500px"
      class="order-dialog">
      <div class="order-detail">
        <div class="order-detail-status">
          <el-tag :type="getTagType(state)">{{ getStatusText(state) }}</el-tag>
        </div>
        
        <div class="order-detail-section">
          <h4 class="section-title"><i class="el-icon-date"></i> 预约信息</h4>
          <div class="section-content">
            <div class="detail-item">
              <span class="detail-label">预约日期:</span>
              <span class="detail-value">{{ formatDate(date1) }}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">预约人数:</span>
              <span class="detail-value">{{ num }}人</span>
            </div>
          </div>
        </div>
        
        <div class="order-detail-section">
          <h4 class="section-title"><i class="el-icon-user"></i> 预约人信息</h4>
          <div class="section-content">
            <div class="visitor-info">
              <div class="detail-item">
                <span class="detail-label">姓名:</span>
                <span class="detail-value">{{ people1.name }}</span>
              </div>
              <div class="detail-item">
                <span class="detail-label">电话:</span>
                <span class="detail-value">{{ people1.tel }}</span>
              </div>
              <div class="detail-item">
                <span class="detail-label">身份证:</span>
                <span class="detail-value">{{ people1.idCard }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
      <span slot="footer" class="dialog-footer">
        <el-button size="small" @click="close1">关 闭</el-button>
        <el-button 
          type="danger" 
          v-if="state != 5 && state != 3 && state != 2 && state != 4" 
          @click="editSysHotelOrder" 
          size="small">取消预约</el-button>
      </span>
    </el-dialog>
    
    <bottoms></bottoms>
  </div>
</template>

<script>
  import {getSysHotelOrderPage, getSysAttractionOrderPage, editSysAttractionOrder, editSysHotelOrder} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        loading: false,
        loading1: false,
        search: {
          userId: "",
          pageSize: 3, // 修改为每页显示3条数据
          pageNumber: 1,
        },
        search1: {
          userId: "",
          pageSize: 3, // 修改为每页显示3条数据
          pageNumber: 1,
        },
        total: 0,
        tableData: [],
        total1: 0,
        tableData1: [],
        activeName: "first",
        id: "",
        state: "",
        num: "",
        date1: "",
        people: [],
        people1: {},
        dialogVisible: false,
        dialogVisible1: false
      }
    },
    components: {
      headers,
      bottoms
    },
    methods: {
      formatDate(dateStr) {
        if (!dateStr) return '';
        const date = new Date(dateStr);
        return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`;
      },
      getStatusText(state) {
        const statusMap = {
          0: '未确认',
          1: '已确认',
          2: '取消中',
          3: '已取消',
          4: '取消失败',
          5: '已使用'
        };
        return statusMap[state] || '未知状态';
      },
      getStatusClass(state) {
        const classMap = {
          0: 'status-pending',
          1: 'status-confirmed',
          2: 'status-cancelling',
          3: 'status-cancelled',
          4: 'status-failed',
          5: 'status-used'
        };
        return classMap[state] || '';
      },
      getTagType(state) {
        const typeMap = {
          0: 'info',
          1: 'success',
          2: 'warning',
          3: 'danger',
          4: 'danger',
          5: 'success'
        };
        return typeMap[state] || 'info';
      },
      showCancelConfirm(id, type) {
        this.$confirm('确定要取消此预约吗?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.id = id;
          if (type === 'attraction') {
            this.editSysAttractionOrder();
          } else {
            this.editSysHotelOrder();
          }
        }).catch(() => {
          // 取消操作
        });
      },
      editSysAttractionOrder() {
        var param = {
          id: this.id,
          state: 2,
        }
        editSysAttractionOrder(param).then(res => {
          if(res.code == 1000) {
            this.$message({
                message: '取消申请成功,请等待审核通过',
                type: 'success'
            });
            this.close()
            this.getSysAttractionOrderPage()
          } else {
            this.$message.error('操作失败，请稍后再试');
          }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        })
      },
      editSysHotelOrder() {
        var param = {
          id: this.id,
          state: 2,
        }
        editSysHotelOrder(param).then(res => {
          if(res.code == 1000) {
            this.$message({
                message: '取消申请成功,请等待审核通过',
                type: 'success'
            });
            this.close1()
            this.getSysHotelOrderPage()
          } else {
            this.$message.error('操作失败，请稍后再试');
          }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        })
      },
      toOrderInfo(index) {
        var data = this.tableData[index]
        this.id = data.id
        this.people = JSON.parse(data.people)
        this.num = data.num
        this.date1 = data.time
        this.state = data.state
        this.dialogVisible = true
      },
      toOrderInfo1(index) {
        var data = this.tableData1[index]
        this.id = data.id
        this.people1 = JSON.parse(data.people)
        this.num = data.num
        this.date1 = data.time
        this.state = data.state
        this.dialogVisible1 = true
      },
      close() {
        this.id = ""
        this.people = []
        this.num = ""
        this.date1 = ""
        this.state = ""
        this.dialogVisible = false
      },
      close1() {
        this.id = ""
        this.people1 = {}
        this.num = ""
        this.date1 = ""
        this.state = ""
        this.dialogVisible1 = false
      },
      getSysAttractionOrderPage() {
        this.loading = true;
        getSysAttractionOrderPage(this.search).then(res => {
          this.loading = false;
          if (res.code == 1000) {
            this.tableData = res.data.records || [];
            this.total = res.data.total || 0;
          } else {
            this.$message.error('获取景点预约信息失败，请稍后再试');
          }
        }).catch(() => {
          this.loading = false;
          this.$message.error('网络异常，请稍后再试');
        })
      },
      getSysHotelOrderPage() {
        this.loading1 = true;
        getSysHotelOrderPage(this.search1).then(res => {
          this.loading1 = false;
          if (res.code == 1000) {
            this.tableData1 = res.data.records || [];
            this.total1 = res.data.total || 0;
          } else {
            this.$message.error('获取酒店预约信息失败，请稍后再试');
          }
        }).catch(() => {
          this.loading1 = false;
          this.$message.error('网络异常，请稍后再试');
        })
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysAttractionOrderPage()
      }, 
      handleCurrentChange1(val) {
        this.search1.pageNumber = val
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysHotelOrderPage()
      },
      handleSizeChange(val) {
        this.search.pageSize = val;
        this.search.pageNumber = 1;
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysAttractionOrderPage();
      },
      handleSizeChange1(val) {
        this.search1.pageSize = val;
        this.search1.pageNumber = 1;
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysHotelOrderPage();
      },
      handleClick(tab, event) {
        // 切换标签页时，滚动到顶部
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
      }
    },
    mounted() {
      this.search.userId = JSON.parse(window.localStorage.getItem("user_info")).id
      this.search1.userId = JSON.parse(window.localStorage.getItem("user_info")).id
      this.getSysAttractionOrderPage()
      this.getSysHotelOrderPage()
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.order-page {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 内容容器 */
.order-container {
  width: 85%;
  max-width: 1200px;
  margin: 30px auto 0;
  padding-bottom: 40px;
}

/* 标签页样式 */
.order-tabs {
  margin-bottom: 20px;
}

/deep/ .el-tabs__header {
  margin-bottom: 20px;
}

/deep/ .el-tabs--card > .el-tabs__header .el-tabs__item.is-active {
  background-color: #42b983;
  border-bottom-color: #42b983;
  color: white;
}

/deep/ .el-tabs--card > .el-tabs__header .el-tabs__item {
  border-radius: 4px 4px 0 0;
  transition: all 0.3s;
}

/* 订单网格布局 */
.order-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 20px;
  margin-bottom: 20px;
}

/* 订单卡片样式 */
.order-card {
  border-radius: 12px;
  overflow: hidden;
  transition: all 0.3s ease;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.order-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

.order-card-content {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.order-image {
  width: 100%;
  height: 180px;
  position: relative;
  overflow: hidden;
}

.order-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.order-card:hover .order-image img {
  transform: scale(1.05);
}

.order-status {
  position: absolute;
  top: 10px;
  right: 10px;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 600;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  height: 24px;
  line-height: 1;
}

.status-pending {
  background-color: #909399;
}

.status-confirmed {
  background-color: #67c23a;
}

.status-cancelling {
  background-color: #e6a23c;
}

.status-cancelled {
  background-color: #f56c6c;
}

.status-failed {
  background-color: #f56c6c;
}

.status-used {
  background-color: #409EFF;
}

.order-info {
  padding: 16px;
  display: flex;
  flex-direction: column;
  flex-grow: 1;
}

.order-title {
  font-size: 18px;
  font-weight: 600;
  margin: 0 0 10px;
  color: #303133;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.order-desc {
  font-size: 14px;
  color: #606266;
  line-height: 1.6;
  margin-bottom: 15px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  flex-grow: 1;
}

.order-meta {
  display: flex;
  justify-content: space-between;
  margin-bottom: 12px;
  background-color: #f8f9fa;
  padding: 8px 12px;
  border-radius: 6px;
}

.order-meta-item {
  font-size: 13px;
  color: #606266;
  display: flex;
  align-items: center;
}

.order-meta-item i {
  margin-right: 5px;
  color: #42b983;
  font-size: 16px;
}

.order-actions {
  display: flex;
  justify-content: space-between;
  gap: 10px;
  margin-top: auto;
}

/* 空数据提示 */
.empty-data {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 0;
  color: #909399;
}

.empty-data i {
  font-size: 60px;
  margin-bottom: 20px;
  color: #dcdfe6;
}

.empty-data p {
  font-size: 16px;
  margin-bottom: 20px;
}

/* 分页容器 */
.pagination-container {
  display: flex;
  justify-content: center;
  margin-top: 30px;
  padding: 15px 0;
}

/* 优化分页样式 */
/deep/ .el-pagination {
  padding: 10px 15px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
}

/deep/ .el-pagination.is-background .el-pager li:not(.disabled).active {
  background-color: #42b983;
  color: white;
  font-weight: bold;
}

/* 对话框样式 */
.order-dialog /deep/ .el-dialog__header {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
  background-color: #f5f7fa;
}

.order-dialog /deep/ .el-dialog__body {
  padding: 20px;
}

.order-detail {
  padding: 10px;
}

.order-detail-status {
  margin-bottom: 20px;
  text-align: center;
}

.order-detail-status .el-tag {
  padding: 6px 16px;
  font-size: 14px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 32px;
  line-height: 1;
}

.order-detail-section {
  margin-bottom: 20px;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  overflow: hidden;
}

.section-title {
  margin: 0;
  padding: 10px 15px;
  background-color: #f5f7fa;
  border-bottom: 1px solid #ebeef5;
  font-size: 16px;
  color: #303133;
}

.section-title i {
  margin-right: 5px;
  color: #42b983;
}

.section-content {
  padding: 15px;
}

.detail-item {
  display: flex;
  margin-bottom: 10px;
}

.detail-label {
  width: 80px;
  color: #909399;
  font-size: 14px;
}

.detail-value {
  flex: 1;
  color: #303133;
  font-size: 14px;
}

.visitor-info {
  padding: 10px;
  margin-bottom: 10px;
  border: 1px dashed #ebeef5;
  border-radius: 4px;
}

.visitor-info:last-child {
  margin-bottom: 0;
}

/* 响应式布局调整 */
@media screen and (max-width: 768px) {
  .order-card-content {
    flex-direction: column;
    height: auto;
  }
  
  .order-image {
    width: 100%;
    height: 200px;
  }
  
  .order-actions {
    flex-direction: column;
  }
  
  .order-actions .el-button {
    width: 100%;
  }
  
  .order-meta {
    flex-direction: column;
  }
  
  .order-meta-item {
    margin-right: 0;
  }
}
</style>