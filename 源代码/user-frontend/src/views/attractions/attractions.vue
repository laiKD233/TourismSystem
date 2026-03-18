<template>
  <div class="attractions">
    <headers></headers>
    
    <!-- 搜索区域 - 修改为单行布局 -->
    <div class="attractions-container">
      <div class="search-box">
        <div class="search-form-inline">
          <el-input 
            size="small" 
            prefix-icon="el-icon-location" 
            v-model="search.name" 
            placeholder="请输入景点名称">
          </el-input>
          <div class="search-buttons">
            <el-button size="small" type="primary" icon="el-icon-search" @click="searchPage">搜索</el-button>
            <el-button size="small" type="info" plain icon="el-icon-refresh" @click="resetSearch">重置</el-button>
          </div>
        </div>
      </div>
      
      <!-- 景点卡片区域 -->
      <div v-loading="loading" class="attractions-grid">
        <el-card 
          v-for="(item, index) in tableData" 
          :key="index" 
          class="attraction-card" 
          shadow="hover" 
          @click.native="toInfo(item.id)">
          <div class="attraction-image">
            <img :src="item.images.split(',')[0]" alt="景点图片">
          </div>
          <div class="attraction-info">
            <h3 class="attraction-name">{{ item.name }}</h3>
            <p class="attraction-desc">{{ item.introduce }}</p>
            <div class="attraction-footer">
              <el-button type="primary" size="mini" round>
                <i class="el-icon-position"></i> 预约参观
              </el-button>
            </div>
          </div>
        </el-card>
        
        <!-- 空数据提示 -->
        <div v-if="tableData.length === 0 && !loading" class="empty-data">
          <i class="el-icon-warning-outline"></i>
          <p>没有找到匹配的景点，请尝试其他搜索条件</p>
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
  import {getSysAttractionsPage} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        loading: false,
        search: {
          name: "",
          state: 1,
          pageSize: 8, // 修改为每页显示8个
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
        this.getSysAttractionsPage()
      },
      resetSearch() {
        this.search.name = ""
        this.searchPage()
      },
      getSysAttractionsPage() {
        this.loading = true
        getSysAttractionsPage(this.search).then(res => {
          this.loading = false
          if (res.code == 1000) {
            this.tableData = res.data.records || []
            this.total = res.data.total || 0
            
            // 当搜索结果为空时显示提示
            if (this.tableData.length === 0) {
              this.$notify({
                title: '搜索结果',
                message: '没有找到匹配的景点，请尝试其他搜索条件',
                type: 'info',
                duration: 3000
              });
            }
          } else {
            this.$message.error('获取景点信息失败，请稍后再试')
          }
        }).catch(() => {
          this.loading = false
          this.$message.error('网络异常，请稍后再试')
        })
      },
      toInfo(id) {
        this.$router.push("/attractionsInfo?id=" + id)
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val
        // 滚动到页面顶部
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysAttractionsPage()
      },
      // 检查URL参数中是否有关键词
      checkSearchKeyword() {
        const keyword = this.$route.query.keyword;
        if (keyword) {
          this.search.name = keyword;
          this.searchPage();
        }
      }
    },
    mounted() {
      // 检查是否有搜索关键词
      this.checkSearchKeyword();
      if (!this.$route.query.keyword) {
        // 如果没有关键词，则加载所有景点
        this.getSysAttractionsPage();
      }
    },
    // 监听路由变化，以便处理返回时的搜索条件
    watch: {
      '$route.query.keyword': {
        handler(newKeyword) {
          if (newKeyword) {
            this.search.name = newKeyword;
            this.searchPage();
          }
        },
        immediate: true
      }
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.attractions {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 删除了横幅区域样式 */

/* 内容容器 */
.attractions-container {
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

.search-form-inline .el-input {
  width: 300px;
}

.search-buttons {
  display: flex;
  gap: 10px;
}

/* 景点卡片网格 - 调整为4列布局 */
.attractions-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 30px;
  min-height: 300px;
}

/* 响应式布局调整 */
@media screen and (max-width: 1400px) {
  .attractions-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media screen and (max-width: 1100px) {
  .attractions-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media screen and (max-width: 768px) {
  .search-form-inline {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .search-form-inline .el-input {
    width: 100%;
    margin-bottom: 10px;
  }
  
  .search-buttons {
    width: 100%;
    justify-content: flex-end;
  }
  
  .attractions-grid {
    grid-template-columns: 1fr;
  }
}

.attraction-card {
  transition: all 0.3s ease;
  cursor: pointer;
  height: 100%;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  border-radius: 8px;
  border: none;
}

.attraction-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
}

.attraction-image {
  height: 180px;
  overflow: hidden;
  border-radius: 8px 8px 0 0;
}

.attraction-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.attraction-card:hover .attraction-image img {
  transform: scale(1.05);
}

.attraction-info {
  padding: 15px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
}

.attraction-name {
  font-size: 18px;
  margin: 0 0 10px;
  color: #303133;
  font-weight: 600;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.attraction-desc {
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

.attraction-footer {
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
  background-color: #409EFF;
  color: white;
  font-weight: bold;
}
</style>