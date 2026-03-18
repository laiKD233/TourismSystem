<template>
  <div class="attractions-detail">
    <headers></headers>
    
    <!-- 景点图片轮播区域 -->
    <div class="detail-banner">
      <div class="carousel-container detail-width">
        <el-carousel height="500px" indicator-position="inside" arrow="always" class="detail-carousel">
          <el-carousel-item v-for="(item, index) in info.images ? info.images.split(',') : []" :key="index">
            <div class="carousel-image" :style="{ backgroundImage: 'url(' + item + ')' }"></div>
                    </el-carousel-item>
                </el-carousel>
        
        <div class="banner-overlay">
          <h1 class="banner-title">{{ info.name }}</h1>
        </div>
      </div>
    </div>
    
    <!-- 主要内容区域 -->
    <div class="detail-container detail-width">
      <div class="detail-main">
        <!-- 左侧景点信息 -->
        <div class="detail-info-card">
          <div class="detail-header">
            <h2 class="detail-name">{{ info.name }}</h2>
            <div class="detail-price">
              <span class="price-label">门票价格</span>
              <span class="price-value">¥{{ info.price }}</span>
            </div>
                </div>
          
          <div class="detail-meta">
            <div class="meta-item">
              <i class="el-icon-tickets"></i>
              <span>库存: {{ info.num }} 张</span>
            </div>
            <div class="meta-item">
              <i class="el-icon-user"></i>
              <span>{{ info.realName == 0 ? '非实名购票' : '需要实名购票' }}</span>
        </div>
            <div class="meta-item">
              <i class="el-icon-time"></i>
              <span>开放时间: {{ info.time }}</span>
            </div>
          </div>
          
          <div class="detail-description">
            <p>{{ info.introduce }}</p>
          </div>
          
          <div class="detail-action">
            <el-button type="primary" size="medium" icon="el-icon-tickets" @click="toOrder">立即预约</el-button>
          </div>
        </div>
        
        <!-- 右侧详细介绍 -->
        <div class="detail-content-card">
          <div class="content-section">
            <h3 class="section-title"><i class="el-icon-info"></i> 景点介绍</h3>
            <div class="section-content">
              <p>{{ info.content }}</p>
            </div>
          </div>
          
          <div class="content-section">
            <h3 class="section-title"><i class="el-icon-warning"></i> 预约须知</h3>
            <div class="section-content">
              <p>{{ info.open }}</p>
            </div>
            </div>
        </div>
    </div>
      
      <!-- 评论区域 -->
      <div class="detail-comments-card">
        <h3 class="comments-title"><i class="el-icon-chat-line-square"></i> 游客评论</h3>
        
        <!-- 评论表单 -->
        <div class="comment-form">
          <el-input 
            v-model="content" 
            type="textarea" 
            :rows="4" 
            placeholder="分享您的游览体验..." 
            resize="none">
          </el-input>
          
          <div class="form-footer">
            <div class="rating-wrapper">
              <span class="rating-label">您的评分:</span>
              <el-rate v-model="score" allow-half show-text></el-rate>
                    </div>
            <el-button type="primary" size="small" icon="el-icon-s-comment" @click="saveSysComments">发表评论</el-button>
                    </div>
                </div>
        
        <!-- 评论列表 -->
        <div class="comments-list" v-loading="commentsLoading">
          <div v-if="tableData.length === 0" class="empty-comments">
            <i class="el-icon-chat-dot-square"></i>
            <p>暂无评论，来发表第一条评论吧！</p>
          </div>
          
          <div v-else class="comment-item" v-for="(item, index) in tableData" :key="index">
            <div class="comment-user">
              <img class="user-avatar" :src="$store.state.HOST + item.avatar" alt="用户头像">
              <span class="user-name">{{ item.createBy }}</span>
              <el-rate 
                v-if="item.score" 
                :value="item.score" 
                disabled 
                show-score 
                text-color="#ff9900"
                score-template="{value}分"
                size="small">
              </el-rate>
            </div>
            <div class="comment-content">
              <p>{{ item.content }}</p>
              <div class="comment-time" v-if="item.createTime">{{ formatDate(item.createTime) }}</div>
            </div>
          </div>
          
          <!-- 分页 -->
          <div class="pagination-container" v-if="tableData.length > 0">
            <el-pagination
                background
                :page-size="search.pageSize"
              :current-page.sync="search.pageNumber"
                layout="prev, pager, next"
                @current-change="handleCurrentChange"
                :total="total">
            </el-pagination>
        </div>
    </div>
      </div>
    </div>
    
    <!-- 预约对话框 -->
    <el-dialog
      title="预约景点"
    :visible.sync="dialogVisible"
      width="500px"
      class="booking-dialog">
      <div class="booking-form">
        <div class="form-group">
          <label class="form-label">预约日期</label>
          <el-date-picker
        v-model="date1"
        type="date"
        value-format="yyyy-MM-dd"
            placeholder="选择预约日期"
            style="width: 100%">
        </el-date-picker>
        </div>
        
        <div class="form-group">
          <label class="form-label">预约人数</label>
          <el-input-number 
            v-model="num" 
            :min="1" 
            :max="10"
            size="medium"
            style="width: 100%">
          </el-input-number>
        </div>
        
        <div class="form-group">
          <label class="form-label">预约人信息</label>
          <div class="visitor-list">
            <div class="visitor-item" v-for="(item, index) in people" :key="index">
              <div class="visitor-header">
                <span class="visitor-number">游客 {{ index + 1 }}</span>
                <div class="visitor-actions">
                  <el-button 
                    v-if="index === (people.length - 1)" 
                    type="text" 
                    icon="el-icon-plus" 
                    @click="addKeyword">添加游客</el-button>
                  <el-button 
                    v-if="index !== 0" 
                    type="text" 
                    icon="el-icon-delete" 
                    @click="minusKeyword(index)">移除</el-button>
                </div>
              </div>
              
              <div class="visitor-form">
                <el-input 
                  v-model="item.name" 
                  placeholder="姓名" 
                  prefix-icon="el-icon-user">
                </el-input>
                <el-input 
                  v-model="item.tel" 
                  placeholder="电话" 
                  prefix-icon="el-icon-phone">
                </el-input>
                <el-input 
                  v-if="info.realName == 1" 
                  v-model="item.idCard" 
                  placeholder="身份证号" 
                  prefix-icon="el-icon-document">
                </el-input>
              </div>
            </div>
          </div>
        </div>
      </div>
      
    <span slot="footer" class="dialog-footer">
        <el-button @click="closeOrder">取 消</el-button>
        <el-button type="primary" @click="saveOrder">确认预约</el-button>
    </span>
    </el-dialog>
    
    <bottoms></bottoms>
  </div>
</template>

<script>
  import {getSysAttractionsById, saveSysAttractionOrder, getSysCommentsPage, saveSysComments} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        id: "",
        dialogVisible: false,
        search: {
          attractionsId: "",
          pageSize: 10,
          pageNumber: 1,
        },
        info: {},
        total: 0,
        tableData: [],
        content: "",
        score: null,
        num: 1,
        date1: "",
        userId: null,
        people: [
            {
                name: "",
                tel: "",
                idCard: ""
            }
        ],
        commentsLoading: false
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
        return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')} ${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`;
      },
      saveSysComments() {
          if (!this.content) {
            this.$message({
                message: '请输入评论内容',
                type: 'warning'
            });
          return;
        }
        
        if (this.score === null) {
          this.$message({
            message: '请给出您的评分',
            type: 'warning'
          });
          return;
          }
        
          var param = {
              content: this.content,
          score: this.score,
              attractionsId: this.id,
          userId: this.userId
          }
        
        this.$message({
          message: '评论提交中...',
          type: 'info',
          duration: 1000
        });
        
          saveSysComments(param).then(res => {
              if (res.code == 1000) {
                this.$message({
                    message: '评论成功',
                    type: 'success'
                });
            this.content = "";
            this.score = null;
            this.getSysCommentsPage();
          } else {
            this.$message.error('评论失败，请稍后再试');
              }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        });
      },
      getSysCommentsPage() {
        this.commentsLoading = true;
        this.search.attractionsId = this.id;
          getSysCommentsPage(this.search).then(res => {
          this.commentsLoading = false;
            if (res.code == 1000) {
            this.tableData = res.data.records || [];
            this.total = res.data.total || 0;
          } else {
            this.$message.error('获取评论失败，请稍后再试');
            }
        }).catch(() => {
          this.commentsLoading = false;
          this.$message.error('网络异常，请稍后再试');
        });
      },
      closeOrder() {
        this.date1 = "";
        this.num = 1;
        this.people = [
            {
                name: "",
                tel: "",
                idCard: ""
            }
        ];
        this.dialogVisible = false;
      },
      saveOrder() {
          if (!this.date1) {
            this.$message({
                message: '请选择预约时间',
                type: 'warning'
            });
          return;
          }
        
          if (this.people.length < this.num) {
            this.$message({
                message: '请完善预约人信息',
                type: 'warning'
            });
          return;
          }
        
          if (this.people.length > this.num) {
            this.$message({
                message: '预约人信息超出预约人数',
                type: 'warning'
            });
          return;
          }
        
        for(let i = 0; i < this.people.length; i++) {
          var item = this.people[i];
            if (!item.name) {
                this.$message({
                    message: '请完善预约人姓名',
                    type: 'warning'
                });
            return;
            }
          
            if (!item.tel) {
                this.$message({
                    message: '请完善预约人联系方式',
                    type: 'warning'
                });
            return;
            }
          
          if (this.info.realName == 1 && !item.idCard) {
                this.$message({
                    message: '请完善预约人证件号',
                    type: 'warning'
                });
            return;
          }
        }
        
          var param = {
            attractionsId: this.id,
            num: this.num,
            time: this.date1,
            people: JSON.stringify(this.people)
        };
        
        this.$message({
          message: '提交预约中...',
          type: 'info',
          duration: 1000
        });
        
          saveSysAttractionOrder(param).then(res => {
              if (res.code == 1000) {
                this.$message({
                    message: '预约成功，请等待确认',
                    type: 'success'
                });
            this.closeOrder();
              } else {
                this.$message({
              message: res.message || '预约失败，请稍后再试',
                    type: 'warning'
                });
              }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        });
      },
      getSysAttractionsById() {
          getSysAttractionsById({id: this.id}).then(res => {
              if (res.code == 1000) {
            this.info = res.data || {};
          } else {
            this.$message.error('获取景点信息失败，请稍后再试');
              }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        });
      },
      toOrder() {
        this.dialogVisible = true;
      },
      addKeyword() {
        if (this.people.length >= 10) {
          this.$message({
            message: '最多添加10位游客',
            type: 'warning'
          });
          return;
        }
        
        var param = {
            name: "",
            tel: "",
            idCard: ""
        };
        this.people.push(param);
      },
      minusKeyword(index) {
        this.people.splice(index, 1);
      },
      handleCurrentChange(val) {
        this.search.pageNumber = val;
        this.getSysCommentsPage();
      }
    },
    mounted() {
      this.id = this.$route.query.id;
      if (!this.id) {
        this.$message.error('景点ID不存在，即将返回景点列表');
        setTimeout(() => {
          this.$router.push('/attractions');
        }, 2000);
        return;
      }
      
      try {
        this.userId = JSON.parse(window.localStorage.getItem("user_info")).id;
      } catch (error) {
        this.$message.error('用户信息获取失败，请重新登录');
        setTimeout(() => {
          this.$router.push('/login');
        }, 2000);
        return;
      }
      
      this.getSysAttractionsById();
      this.getSysCommentsPage();
    }
 }
</script>

<style scoped>
/* 主容器样式 */
.attractions-detail {
  width: 100%;
  min-height: 100vh;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
}

/* 共享宽度类 */
.detail-width {
  width: 85%;
  max-width: 1200px;
  margin: 0 auto;
}

/* 轮播图区域 */
.detail-banner {
  position: relative;
  margin-top: 30px;
  margin-bottom: 30px;
  display: flex;
  justify-content: center;
}

.carousel-container {
  position: relative;
  width: 100%;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
}

.detail-carousel {
  width: 100%;
}

.carousel-image {
  width: 100%;
  height: 100%;
  background-size: cover;
  background-position: center;
}

.banner-overlay {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  padding: 30px;
  background: linear-gradient(to top, rgba(0, 0, 0, 0.7), transparent);
  color: white;
}

.banner-title {
  font-size: 36px;
  margin: 0;
  text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
}

/* 修改轮播图底部样式 */
/deep/ .el-carousel__container {
  height: 100%;
}

/deep/ .el-carousel__indicators {
  z-index: 10;
}

/deep/ .el-carousel__item {
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 内容容器 */
.detail-container {
  padding-bottom: 40px;
}

.detail-main {
  display: grid;
  grid-template-columns: 1fr 1.5fr;
  gap: 20px;
  margin-bottom: 30px;
}

/* 响应式布局 */
@media screen and (max-width: 992px) {
  .detail-main {
    grid-template-columns: 1fr;
  }
}

/* 卡片样式 */
.detail-info-card,
.detail-content-card,
.detail-comments-card {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

/* 景点信息区域 */
.detail-header {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.detail-name {
  font-size: 24px;
  margin: 0 0 15px;
  color: #303133;
}

.detail-price {
  display: flex;
  align-items: baseline;
}

.price-label {
  font-size: 14px;
  color: #909399;
  margin-right: 8px;
}

.price-value {
  font-size: 24px;
  font-weight: bold;
  color: #f56c6c;
}

.detail-meta {
  padding: 15px 20px;
  border-bottom: 1px solid #ebeef5;
  display: flex;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  margin-right: 20px;
  margin-bottom: 10px;
  font-size: 14px;
  color: #606266;
}

.meta-item i {
  margin-right: 5px;
  color: #409EFF;
}

.detail-description {
  padding: 20px;
  font-size: 14px;
  line-height: 1.6;
  color: #606266;
  border-bottom: 1px solid #ebeef5;
}

.detail-action {
  padding: 20px;
  text-align: center;
}

/* 详细介绍区域 */
.content-section {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.content-section:last-child {
  border-bottom: none;
}

.section-title {
  font-size: 18px;
  margin: 0 0 15px;
  color: #303133;
  display: flex;
  align-items: center;
}

.section-title i {
  margin-right: 8px;
  color: #409EFF;
}

.section-content {
  font-size: 14px;
  line-height: 1.8;
  color: #606266;
}

/* 评论区域 */
.detail-comments-card {
  padding: 20px;
}

.comments-title {
  font-size: 18px;
  margin: 0 0 20px;
  color: #303133;
  display: flex;
  align-items: center;
}

.comments-title i {
  margin-right: 8px;
  color: #409EFF;
}

.comment-form {
  margin-bottom: 30px;
  padding-bottom: 20px;
  border-bottom: 1px dashed #ebeef5;
}

.form-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 15px;
}

.rating-wrapper {
  display: flex;
  align-items: center;
}

.rating-label {
  margin-right: 10px;
  font-size: 14px;
  color: #606266;
}

.comments-list {
  min-height: 200px;
}

.empty-comments {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 0;
  color: #909399;
}

.empty-comments i {
  font-size: 48px;
  margin-bottom: 15px;
}

.comment-item {
  padding: 15px 0;
  border-bottom: 1px solid #ebeef5;
}

.comment-item:last-child {
  border-bottom: none;
}

.comment-user {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  object-fit: cover;
  margin-right: 10px;
}

.user-name {
  font-weight: 500;
  margin-right: 15px;
  color: #303133;
}

.comment-content {
  padding-left: 50px;
}

.comment-content p {
  margin: 0 0 8px;
  font-size: 14px;
  line-height: 1.6;
  color: #606266;
}

.comment-time {
  font-size: 12px;
  color: #909399;
}

.pagination-container {
  margin-top: 20px;
  display: flex;
  justify-content: center;
}

/* 预约对话框样式 */
.booking-dialog /deep/ .el-dialog__body {
  padding: 20px 30px;
}

.booking-form {
  max-height: 60vh;
  overflow-y: auto;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: #303133;
}

.visitor-list {
  border: 1px solid #ebeef5;
  border-radius: 4px;
}

.visitor-item {
  padding: 15px;
  border-bottom: 1px solid #ebeef5;
}

.visitor-item:last-child {
  border-bottom: none;
}

.visitor-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.visitor-number {
  font-weight: 500;
  color: #303133;
}

.visitor-form {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 15px;
}

.visitor-form .el-input:last-child {
  grid-column: span 2;
}

@media screen and (max-width: 576px) {
  .visitor-form {
    grid-template-columns: 1fr;
  }
  
  .visitor-form .el-input:last-child {
    grid-column: span 1;
  }
  
  .form-footer {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .rating-wrapper {
    margin-bottom: 15px;
  }
}
</style>
