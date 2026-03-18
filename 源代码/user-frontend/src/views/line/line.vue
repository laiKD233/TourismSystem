<template>
  <div class="line">
    <headers></headers>
    
    <div class="line-container">
      <!-- 搜索区域 -->
      <div class="search-box">
        <div class="search-title">
          <i class="el-icon-search"></i> 查找旅游线路
        </div>
        <div class="search-form">
          <el-input 
            size="small" 
            prefix-icon="el-icon-map-location" 
            v-model="search.name" 
            placeholder="请输入旅游线路名称">
          </el-input>
          <el-input 
            size="small" 
            prefix-icon="el-icon-location" 
            v-model="search.geography" 
            placeholder="请输入目的地">
          </el-input>
          <el-input 
            size="small" 
            prefix-icon="el-icon-sunny" 
            v-model="search.temperature" 
            placeholder="请输入温度">
          </el-input>
          <el-button size="small" type="primary" icon="el-icon-search" @click="searchPage">搜索</el-button>
          <el-button size="small" type="info" plain icon="el-icon-refresh" @click="resetSearch">重置</el-button>
        </div>
      </div>
      
      <!-- 线路卡片区域 -->
      <div v-loading="loading" class="line-grid">
        <el-card 
          v-for="(item, index) in tableData" 
          :key="index" 
          class="line-card" 
          shadow="hover" 
          @click.native="toInfo(item.id)">
          <div class="line-image">
            <img :src="item.images.split(',')[0]" alt="旅游线路图片">
            <div class="line-price">¥{{ item.price }}</div>
          </div>
          <div class="line-info">
            <h3 class="line-name">{{ item.name }}</h3>
            <div class="line-tags">
              <el-tag size="mini" type="success">{{ item.geography }}</el-tag>
              <el-tag size="mini" type="info">{{ item.temperature }}℃</el-tag>
              <el-tag size="mini" type="warning" v-if="item.duration">{{ item.duration }}</el-tag>
            </div>
            <p class="line-desc">{{ item.introduce }}</p>
            <div class="line-more">
              <el-button type="primary" size="mini" plain>查看详情</el-button>
            </div>
          </div>
        </el-card>
        
        <!-- 空数据提示 -->
        <div v-if="tableData.length === 0 && !loading" class="empty-data">
          <i class="el-icon-warning-outline"></i>
          <p>没有找到匹配的旅游线路，请尝试其他搜索条件</p>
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
  import {getSysLinePage} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        loading: false,
        search: {
          name: "",
          geography: "",
          temperature: "",
          pageSize: 8,
          pageNumber: 1,
        },
        total: 0,
        tableData: [],
      }
    },
    components: {
      headers,
      bottoms
    },
    methods: {
      searchPage() {
        this.search.pageNumber = 1
        this.getSysLinePage()
      },
      resetSearch() {
        this.search.name = ""
        this.search.geography = ""
        this.search.temperature = ""
        this.searchPage()
      },
      getSysLinePage() {
        this.loading = true
        getSysLinePage(this.search).then(res => {
          this.loading = false
          if (res.code == 1000) {
            this.tableData = res.data.records || []
            this.total = res.data.total || 0
            
            // 当搜索结果为空时显示提示
            if (this.tableData.length === 0) {
              this.$notify({
                title: '搜索结果',
                message: '没有找到匹配的旅游线路，请尝试其他搜索条件',
                type: 'info',
                duration: 3000
              });
            }
          } else {
            this.$message.error('获取旅游线路失败，请稍后再试')
          }
        }).catch(() => {
          this.loading = false
          this.$message.error('网络异常，请稍后再试')
        })
      },
      toInfo(id) {
        this.$router.push("/lineInfo?id=" + id)
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val
        // 滚动到页面顶部
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysLinePage()
      }, 
    },
    created() {
     
    },
    mounted() {
      this.getSysLinePage()
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.line {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 删除了横幅区域样式 */

/* 内容容器 */
.line-container {
  width: 85%;
  max-width: 1400px;
  margin: 0 auto;
  padding-bottom: 40px;
  margin-top: 30px; /* 增加与导航栏的间距 */
}

/* 搜索框样式 */
.search-box {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
  padding: 20px;
  margin-bottom: 30px;
}

.search-title {
  font-size: 18px;
  color: #303133;
  margin-bottom: 20px;
  border-left: 4px solid #409EFF;
  padding-left: 10px;
  font-weight: 600;
}

.search-form {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
  gap: 15px;
  align-items: center;
}

/* 线路卡片网格 */
.line-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 30px;
  min-height: 300px;
}

/* 响应式布局调整 */
@media screen and (max-width: 1200px) {
  .line-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media screen and (max-width: 900px) {
  .line-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media screen and (max-width: 576px) {
  .line-grid {
    grid-template-columns: 1fr;
  }
  
  .search-form {
    grid-template-columns: 1fr;
  }
}

.line-card {
  transition: all 0.3s ease;
  cursor: pointer;
  height: 100%;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  border-radius: 8px;
  border: none;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.line-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
}

.line-image {
  position: relative;
  height: 180px;
  overflow: hidden;
  border-radius: 4px 4px 0 0;
}

.line-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.line-card:hover .line-image img {
  transform: scale(1.05);
}

.line-price {
  position: absolute;
  bottom: 10px;
  right: 10px;
  background: linear-gradient(to right, #f56c6c, #fc9153);
  color: white;
  padding: 5px 12px;
  border-radius: 20px;
  font-weight: bold;
  box-shadow: 0 2px 8px rgba(245, 108, 108, 0.4);
}

.line-info {
  padding: 15px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
  background-color: white;
  border-radius: 0 0 8px 8px;
}

.line-name {
  font-size: 16px;
  margin: 0 0 10px;
  color: #303133;
  font-weight: 600;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.line-tags {
  margin-bottom: 10px;
  display: flex;
  flex-wrap: wrap;
}

.line-tags .el-tag {
  margin-right: 5px;
  margin-bottom: 5px;
  border-radius: 12px;
  padding: 0 8px;
}

.line-desc {
  font-size: 14px;
  color: #606266;
  line-height: 1.5;
  margin-bottom: 15px;
  flex-grow: 1;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.line-more {
  text-align: right;
  margin-top: 5px;
}

.line-more .el-button {
  border-radius: 20px;
  padding: 6px 15px;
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
  background-color: #409EFF;
  color: white;
  font-weight: bold;
}
</style>