<template>
  <div class="favor">
    <headers></headers>
    
    <!-- 收藏内容区域 -->
    <div class="favor-container">
      <!-- 收藏列表 -->
      <div v-loading="loading" class="favor-list">
        <template v-if="tableData.length > 0">
          <el-card 
            v-for="(item, index) in tableData" 
            :key="index" 
            class="favor-card" 
            shadow="hover" 
            @click.native="toInfo(item.lineId)">
            <div class="favor-card-content">
              <div class="favor-image">
                <img :src="item.images.split(',')[0]" alt="线路图片">
                <div class="favor-tag">已收藏</div>
              </div>
              <div class="favor-info">
                <h3 class="favor-title">{{ item.name }}</h3>
                <p class="favor-desc">{{ item.introduce }}</p>
                <div class="favor-footer">
                  <el-button type="primary" size="small" round>
                    <i class="el-icon-view"></i> 查看详情
                  </el-button>
                  <el-button type="danger" size="small" round plain @click.stop="cancelFavor(item)">
                    <i class="el-icon-star-off"></i> 取消收藏
                  </el-button>
                </div>
                </div>
            </div>
          </el-card>
        </template>
        
        <!-- 空数据提示 -->
        <div v-if="tableData.length === 0 && !loading" class="empty-data">
          <i class="el-icon-star-off"></i>
          <p>您还没有收藏任何旅游线路</p>
          <el-button type="primary" @click="$router.push('/line')">去浏览线路</el-button>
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
  import {getSysFavorPage, removeSysFavor} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        loading: false,
        search: {
          userId: "",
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
      getSysFavorPage() {
        this.loading = true
        getSysFavorPage(this.search).then(res => {
          this.loading = false
          if (res.code == 1000) {
            this.tableData = res.data.records || []
            this.total = res.data.total || 0
          } else {
            this.$message.error('获取收藏信息失败，请稍后再试')
          }
        }).catch(() => {
          this.loading = false
          this.$message.error('网络异常，请稍后再试')
        })
      },
      toInfo(id) {
        this.$router.push("/lineInfo?id=" + id)
      },
      cancelFavor(item) {
        this.$confirm('确定要取消收藏该旅游线路吗?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          // 调用取消收藏API
          removeSysFavor({id: item.id}).then(res => {
            if (res.code == 1000) {
              this.$message.success('取消收藏成功')
              this.getSysFavorPage()
            } else {
              this.$message.error('取消收藏失败，请稍后再试')
            }
          }).catch(() => {
            this.$message.error('网络异常，请稍后再试')
          })
        }).catch(() => {
          // 取消操作，不做任何处理
        })
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val
        // 滚动到页面顶部
        window.scrollTo({
          top: 0,
          behavior: 'smooth'
        });
        this.getSysFavorPage()
      }, 
    },
    mounted() {
      this.search.userId = JSON.parse(window.localStorage.getItem("user_info")).id
      this.getSysFavorPage()
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.favor {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 内容容器 */
.favor-container {
  width: 85%;
  max-width: 1200px;
  margin: 30px auto 0;
  padding-bottom: 40px;
}

/* 收藏列表样式 */
.favor-list {
  margin-bottom: 30px;
  min-height: 300px;
}

.favor-card {
  margin-bottom: 20px;
  border-radius: 8px;
  overflow: hidden;
  transition: all 0.3s ease;
}

.favor-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.favor-card-content {
  display: flex;
  height: 220px;
}

.favor-image {
  width: 300px;
  position: relative;
  overflow: hidden;
  flex-shrink: 0;
}

.favor-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.favor-card:hover .favor-image img {
  transform: scale(1.05);
}

.favor-tag {
  position: absolute;
  top: 10px;
  right: 10px;
  background-color: #ff9a9e;
  color: white;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 600;
}

.favor-info {
  padding: 20px;
  display: flex;
  flex-direction: column;
  flex-grow: 1;
}

.favor-title {
  font-size: 18px;
  font-weight: 600;
  margin: 0 0 10px;
  color: #303133;
}

.favor-desc {
  font-size: 14px;
  color: #606266;
  line-height: 1.6;
  margin-bottom: 20px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 4;
  -webkit-box-orient: vertical;
  flex-grow: 1;
}

.favor-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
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
  background-color: #ff9a9e;
  color: white;
  font-weight: bold;
}

/* 响应式布局调整 */
@media screen and (max-width: 768px) {
  .favor-card-content {
    flex-direction: column;
    height: auto;
  }
  
  .favor-image {
    width: 100%;
    height: 200px;
  }
  
  .favor-footer {
    flex-direction: column;
  }
  
  .favor-footer .el-button {
    width: 100%;
  }
}
</style>