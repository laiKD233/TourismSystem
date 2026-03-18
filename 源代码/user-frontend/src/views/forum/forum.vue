<template>
  <div class="forum">
    <headers></headers>
    
    <!-- 搜索区域 -->
    <div class="forum-container">
      <div class="search-box">
        <div class="search-form-inline">
          <el-input 
            size="small" 
            prefix-icon="el-icon-document" 
            v-model="search.title" 
            placeholder="请输入资讯标题关键词">
          </el-input>
          <div class="search-buttons">
            <el-button size="small" type="primary" icon="el-icon-search" @click="searchPage">搜索</el-button>
            <el-button size="small" type="info" plain icon="el-icon-refresh" @click="resetSearch">重置</el-button>
          </div>
        </div>
      </div>
      
      <!-- 资讯列表区域 -->
      <div v-loading="loading" class="news-list">
        <div 
          v-for="(item, index) in tableData" 
          :key="index"
          class="news-item" 
          @click="toInfo(item.id)">
          <div class="news-index">{{ index + 1 }}</div>
          <div class="news-content">
            <h3 class="news-title">{{ item.title }}</h3>
            <div class="news-meta" v-if="item.createTime">
              <i class="el-icon-time"></i>
              <span>{{ formatDate(item.createTime) }}</span>
            </div>
          </div>
          <div class="news-action">
            <el-button type="text" size="mini">
              <i class="el-icon-right"></i>
            </el-button>
          </div>
        </div>
        
        <!-- 空数据提示 -->
        <div v-if="tableData.length === 0 && !loading" class="empty-data">
          <i class="el-icon-warning-outline"></i>
          <p>没有找到匹配的资讯，请尝试其他搜索条件</p>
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
  import {getSysForumPage} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        loading: false,
        search: {
          title: "",
          pageSize: 10,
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
        this.getSysForumPage()
      },
      resetSearch() {
        this.search.title = ""
        this.searchPage()
      },
      getSysForumPage() {
        this.loading = true
        getSysForumPage(this.search).then(res => {
          this.loading = false
          if (res.code == 1000) {
            this.tableData = res.data.records || []
            this.total = res.data.total || 0
            
            // 当搜索结果为空时显示提示
            if (this.tableData.length === 0) {
              this.$notify({
                title: '搜索结果',
                message: '没有找到匹配的资讯，请尝试其他搜索条件',
                type: 'info',
                duration: 3000
              });
            }
          } else {
            this.$message.error('获取资讯信息失败，请稍后再试')
          }
        }).catch(() => {
          this.loading = false
          this.$message.error('网络异常，请稍后再试')
        })
      },
      toInfo(id) {
        this.$router.push("/forumInfo?id=" + id)
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val
        // 滚动到页面顶部
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysForumPage()
      },
      formatDate(dateStr) {
        if (!dateStr) return '';
        const date = new Date(dateStr);
        return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`;
      }
    },
    mounted() {
      this.getSysForumPage()
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.forum {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 删除了横幅区域样式 */

/* 内容容器 */
.forum-container {
  width: 85%;
  max-width: 1000px;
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

/* 资讯列表样式 */
.news-list {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
  overflow: hidden;
  margin-bottom: 30px;
  min-height: 300px;
}

.news-item {
  display: flex;
  align-items: center;
  padding: 20px;
  border-bottom: 1px solid #f0f0f0;
  transition: all 0.3s ease;
  cursor: pointer;
}

.news-item:last-child {
  border-bottom: none;
}

.news-item:hover {
  background-color: #f9f9f9;
}

.news-index {
  width: 30px;
  height: 30px;
  background-color: #764ba2;
  color: white;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  font-weight: bold;
  margin-right: 15px;
  flex-shrink: 0;
}

.news-content {
  flex-grow: 1;
}

.news-title {
  font-size: 16px;
  color: #303133;
  margin: 0 0 8px;
  line-height: 1.4;
}

.news-meta {
  font-size: 13px;
  color: #909399;
  display: flex;
  align-items: center;
}

.news-meta i {
  margin-right: 5px;
}

.news-action {
  margin-left: 15px;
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
  background-color: #764ba2;
  color: white;
  font-weight: bold;
}

/* 响应式布局调整 */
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
  
  .news-item {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .news-index {
    margin-bottom: 10px;
  }
  
  .news-action {
    margin-left: 0;
    margin-top: 10px;
    align-self: flex-end;
  }
}
</style>