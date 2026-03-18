<template>
  <div class="hotel">
    <headers></headers>
    
    <!-- 搜索区域 - 修改为单行布局 -->
    <div class="hotel-container">
      <div class="search-box">
        <div class="search-form-inline">
          <el-select 
            size="small" 
            v-model="search.attractions" 
            placeholder="请选择景点"
            prefix-icon="el-icon-location">
            <el-option 
              v-for="(item,index) in attractions" 
              :key="index"
            :label="item.name"
            :value="item.name">
            </el-option>
        </el-select>
          <el-input 
            size="small" 
            prefix-icon="el-icon-house" 
            v-model="search.name" 
            placeholder="请输入酒店名称">
          </el-input>
          <div class="search-buttons">
            <el-button size="small" type="primary" icon="el-icon-search" @click="searchPage">搜索</el-button>
            <el-button size="small" type="info" plain icon="el-icon-refresh" @click="resetSearch">重置</el-button>
          </div>
        </div>
      </div>
      
      <!-- 酒店卡片区域 -->
      <div v-loading="loading" class="hotel-grid">
        <el-card 
          v-for="(item, index) in tableData" 
          :key="index" 
          class="hotel-card" 
          shadow="hover" 
          @click.native="toInfo(item.id)">
          <div class="hotel-image">
            <img :src="item.images.split(',')[0]" alt="酒店图片">
          </div>
          <div class="hotel-info">
            <h3 class="hotel-name">{{ item.name }}</h3>
            <p class="hotel-desc">{{ item.introduce }}</p>
            <div class="hotel-footer">
              <el-button type="primary" size="mini" round>
                <i class="el-icon-s-order"></i> 立即预订
              </el-button>
            </div>
          </div>
        </el-card>
        
        <!-- 空数据提示 -->
        <div v-if="tableData.length === 0 && !loading" class="empty-data">
          <i class="el-icon-warning-outline"></i>
          <p>没有找到匹配的酒店，请尝试其他搜索条件</p>
        </div>
      </div>
      
      <!-- 分页控件 -->
      <div class="pagination-container">
      <el-pagination
        background
        :page-size="search.pageSize"
          :current-page.sync="search.pageNumber"
          layout="total, prev, pager, next, jumper"
        @current-change="handleCurrentChange"
        :total="total">
      </el-pagination>
    </div>
    </div>
    
    <bottoms></bottoms>
  </div>
</template>

<script>
  import {getSysHotelPage,getSysAttractionsList} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        loading: false,
        search: {
          name: "",
          state: "1",
          attractions: "",
          pageSize: 8, // 修改为每页显示8个
          pageNumber: 1,
        },
        total: 0,
        tableData: [],
        attractions: [],
      }
    },
    components: {
      headers,
      bottoms
    },
    methods: {
      getSysAttractionsList() {
        getSysAttractionsList().then(res => {
          if (res.code == 1000) {
            this.attractions = res.data
          }
        })
      },
      searchPage() {
        this.search.pageNumber = 1
        this.getSysHotelPage()
      },
      resetSearch() {
        this.search.name = ""
        this.search.attractions = ""
        this.searchPage()
      },
      getSysHotelPage() {
        this.loading = true
        getSysHotelPage(this.search).then(res => {
          this.loading = false
          if (res.code == 1000) {
            this.tableData = res.data.records || []
            this.total = res.data.total || 0
            
            // 当搜索结果为空时显示提示
            if (this.tableData.length === 0) {
              this.$notify({
                title: '搜索结果',
                message: '没有找到匹配的酒店，请尝试其他搜索条件',
                type: 'info',
                duration: 3000
              });
            }
          } else {
            this.$message.error('获取酒店信息失败，请稍后再试')
          }
        }).catch(() => {
          this.loading = false
          this.$message.error('网络异常，请稍后再试')
        })
      },
      toInfo(id) {
        this.$router.push("/hotelInfo?id=" + id)
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val
        // 滚动到页面顶部
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysHotelPage()
      }, 
    },
    mounted() {
      this.getSysAttractionsList()
      this.getSysHotelPage()
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.hotel {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 删除了横幅区域样式 */

/* 内容容器 */
.hotel-container {
  width: 85%;
  max-width: 1400px;
  margin: 0 auto;
  padding-bottom: 40px;
  margin-top: 30px; /* 增加与导航栏的间距 */
}

/* 搜索框样式 - 修改为单行布局 */
.search-box {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
  padding: 20px;
  margin-bottom: 30px;
}

.search-form-inline {
  display: flex;
  align-items: center;
  gap: 15px;
}

.search-form-inline .el-select {
  width: 180px;
}

.search-form-inline .el-input {
  width: 250px;
}

.search-buttons {
  display: flex;
  gap: 10px;
}

/* 酒店卡片网格 - 调整为4列布局 */
.hotel-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 30px;
  min-height: 300px;
}

/* 响应式布局调整 */
@media screen and (max-width: 1400px) {
  .hotel-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media screen and (max-width: 1100px) {
  .hotel-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media screen and (max-width: 768px) {
  .search-form-inline {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .search-form-inline .el-select,
  .search-form-inline .el-input {
    width: 100%;
    margin-bottom: 10px;
  }
  
  .search-buttons {
    width: 100%;
    justify-content: flex-end;
  }
  
  .hotel-grid {
    grid-template-columns: 1fr;
  }
}

.hotel-card {
  transition: all 0.3s ease;
  cursor: pointer;
  height: 100%;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  border-radius: 8px;
  border: none;
}

.hotel-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
}

.hotel-image {
  position: relative;
  height: 180px;
  overflow: hidden;
  border-radius: 8px 8px 0 0;
}

.hotel-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.hotel-card:hover .hotel-image img {
  transform: scale(1.05);
}



.hotel-info {
  padding: 15px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
}

.hotel-name {
  font-size: 18px;
  margin: 0 0 10px;
  color: #303133;
  font-weight: 600;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.hotel-desc {
  font-size: 14px;
  color: #606266;
  line-height: 1.5;
  margin-bottom: 15px;
  flex-grow: 1;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
}

.hotel-footer {
  display: flex;
  justify-content: flex-end;
}

/* 空数据提示 */
.empty-data {
  grid-column: 1 / -1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 0;
  color: #909399;
}

.empty-data i {
  font-size: 48px;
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
  background-color: #4b6cb7;
  color: white;
  font-weight: bold;
}
</style>