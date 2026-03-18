<template>
  <div class="food-detail">
    <headers></headers>
    <div class="detail-container" v-loading="loading">
      <!-- 返回按钮 -->
      <div class="back-section">
        <div class="back-button" @click="goBack">
          <i class="el-icon-arrow-left"></i>
          <span>返回餐厅列表</span>
        </div>
      </div>

      <div class="restaurant-detail" v-if="restaurant">
        <!-- 餐厅头部信息 -->
        <div class="restaurant-header">
          <div class="restaurant-title">
            <h1>{{ restaurant.name }}</h1>
            <div class="restaurant-rating">
              <i v-for="n in restaurant.priceLevel" :key="n" class="el-icon-star-on price-star"></i>
              <span class="price-text">{{ getPriceLevel(restaurant.priceLevel) }}</span>
            </div>
          </div>
          
          <!-- 信息卡片 - 更紧凑的布局 -->
          <div class="compact-info-list">
            <div class="info-row">
              <div class="info-item">
                <i class="el-icon-location-information"></i>
                <span class="info-label">地址：</span>
                <span class="info-value">{{ restaurant.region }} - {{ restaurant.address }}</span>
              </div>
              <div class="info-item">
                <i class="el-icon-food"></i>
                <span class="info-label">菜系：</span>
                <span class="info-value">{{ restaurant.cuisineType }}</span>
              </div>
            </div>
            <div class="info-row">
              <div class="info-item">
                <i class="el-icon-phone"></i>
                <span class="info-label">联系电话：</span>
                <span class="info-value">{{ restaurant.phone }}</span>
              </div>
              <div class="info-item">
                <i class="el-icon-time"></i>
                <span class="info-label">营业时间：</span>
                <span class="info-value">{{ restaurant.businessHours }}</span>
              </div>
            </div>
          </div>
        </div>

        <!-- 餐厅轮播图 -->
        <div class="restaurant-carousel-section">
          <div class="restaurant-carousel" v-if="restaurant.images">
            <el-carousel :interval="4000" type="card" height="360px">
              <el-carousel-item v-for="(item, index) in imageList" :key="index">
                <div class="carousel-item-container">
                  <img :src="item" class="carousel-image">
                </div>
              </el-carousel-item>
            </el-carousel>
          </div>
        </div>

        <!-- 餐厅介绍 -->
        <div class="content-section">
          <div class="section-box">
            <div class="section-title">
              <i class="el-icon-document"></i>
              <h2>餐厅介绍</h2>
            </div>
            <div class="introduce-content">
              <p v-if="restaurant.introduce">{{ restaurant.introduce }}</p>
              <div v-else class="no-content">
                <i class="el-icon-info"></i>
                <p>暂无餐厅介绍</p>
              </div>
            </div>
          </div>
        </div>

        <!-- 特色菜品 -->
        <div class="content-section">
          <div class="section-box">
            <div class="section-title">
              <i class="el-icon-trophy"></i>
              <h2>特色菜品</h2>
            </div>
            
            <div class="empty-data" v-if="specialDishes.length === 0">
              <i class="el-icon-dish"></i>
              <p>暂无特色菜品</p>
            </div>
            
            <el-row :gutter="30" v-else class="dishes-grid">
              <el-col :xs="24" :sm="12" :md="8" :lg="6" v-for="(dish, index) in specialDishes" :key="index">
                <div class="dish-card">
                  <div class="dish-img">
                    <img :src="getFirstImage(dish.images)" alt="菜品图片" class="image">
                    <div class="special-badge">特色菜</div>
                  </div>
                  <div class="dish-info">
                    <div class="dish-title">{{ dish.name }}</div>
                    <div class="dish-meta">
                      <span class="dish-type">{{ dish.dishType }}</span>
                      <span class="dish-price">¥{{ dish.price }}</span>
                    </div>
                    <div class="dish-desc">{{ truncateText(dish.description, 50) }}</div>
                  </div>
                </div>
              </el-col>
            </el-row>
          </div>
        </div>

        <!-- 全部菜品 -->
        <div class="content-section">
          <div class="section-box">
            <div class="section-title">
              <i class="el-icon-menu"></i>
              <h2>全部菜品</h2>
            </div>
            
            <div class="empty-data" v-if="dishes.length === 0">
              <i class="el-icon-dish"></i>
              <p>暂无菜品信息</p>
            </div>
            
            <el-table 
              v-else 
              :data="dishes" 
              style="width: 100%"
              :header-cell-style="{background:'#f6f7fb',color:'#333'}"
              border
              stripe>
              <el-table-column prop="name" label="菜品名称"></el-table-column>
              <el-table-column prop="dishType" label="菜品类型"></el-table-column>
              <el-table-column prop="price" label="价格" width="120">
                <template slot-scope="scope">
                  <span class="price-value">¥{{ scope.row.price }}</span>
                </template>
              </el-table-column>
              <el-table-column prop="isSpecial" label="是否特色菜" width="120" align="center">
                <template slot-scope="scope">
                  <el-tag :type="scope.row.isSpecial === 1 ? 'success' : 'info'" size="small" effect="light">
                    {{ scope.row.isSpecial === 1 ? '是' : '否' }}
                  </el-tag>
                </template>
              </el-table-column>
              <el-table-column prop="description" label="描述" show-overflow-tooltip></el-table-column>
            </el-table>
          </div>
        </div>

        <!-- 用户评论 -->
        <div class="content-section">
          <div class="section-box">
            <div class="section-title comment-header">
              <div class="title-left">
                <i class="el-icon-chat-dot-round"></i>
                <h2>用户评论</h2>
                <span class="comment-count" v-if="comments.length > 0">({{ comments.length }}条)</span>
              </div>
              <el-button type="primary" size="small" @click="showAddComment" icon="el-icon-edit">发表评论</el-button>
            </div>
            
            <div class="empty-data" v-if="comments.length === 0">
              <i class="el-icon-chat-dot-round"></i>
              <p>暂无评论，赶紧发表第一条评论吧</p>
              <el-button type="primary" plain size="small" @click="showAddComment" icon="el-icon-edit">
                发表评论
              </el-button>
            </div>
            
            <div class="comment-list" v-else>
              <div class="comment-item" v-for="(comment, index) in comments" :key="index">
                <div class="comment-user">
                  <el-avatar :src="comment.avatar || defaultAvatar" size="medium"></el-avatar>
                  <div class="user-info">
                    <div class="user-name">{{ comment.userName || comment.createBy }}</div>
                    <div class="comment-time">{{ formatTime(comment.createTime) }}</div>
                  </div>
                  <div class="comment-rating">
                    <i v-for="n in comment.score" :key="n" class="el-icon-star-on price-star"></i>
                    <span class="score-text">{{ comment.score }}.0分</span>
                  </div>
                </div>
                <div class="comment-content">{{ comment.content }}</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- 发表评论对话框 -->
      <el-dialog title="发表评论" :visible.sync="commentDialogVisible" width="500px" custom-class="comment-dialog">
        <el-form :model="commentForm" :rules="commentRules" ref="commentForm" label-width="80px">
          <el-form-item label="评分" prop="score">
            <el-rate 
              v-model="commentForm.score" 
              :max="5" 
              show-text 
              :texts="['很差', '较差', '一般', '不错', '很棒']"
              :colors="['#F56C6C', '#F56C6C', '#E6A23C', '#1bbc9b', '#1bbc9b']">
            </el-rate>
          </el-form-item>
          <el-form-item label="评论内容" prop="content">
            <el-input 
              type="textarea" 
              v-model="commentForm.content" 
              placeholder="请输入您对这家餐厅的评价..." 
              :rows="4"
              resize="none">
            </el-input>
          </el-form-item>
        </el-form>
        <div slot="footer" class="dialog-footer">
          <el-button @click="commentDialogVisible = false">取 消</el-button>
          <el-button type="primary" @click="submitComment" :loading="submitLoading">提 交</el-button>
        </div>
      </el-dialog>
    </div>
    <bottoms></bottoms>
  </div>
</template>

<script>
import { getRestaurantById, getDishList, getRestaurantCommentList, saveRestaurantComment } from '@/api/api';
import headers from '@/components/header';
import bottoms from '@/components/bottom';

export default {
  name: "RestaurantDetail",
  components: {
    headers,
    bottoms
  },
  data() {
    return {
      loading: true,
      restaurantId: null,
      restaurant: null,
      dishes: [],
      specialDishes: [],
      comments: [],
      imageList: [],
      defaultAvatar: require('@/assets/image/default/default-avatar.jpg'),
      // 评论表单
      commentDialogVisible: false,
      commentForm: {
        restaurantId: '',
        content: '',
        score: 5
      },
      commentRules: {
        content: [
          { required: true, message: '请输入评论内容', trigger: 'blur' },
          { min: 5, max: 200, message: '评论内容长度在 5 到 200 个字符', trigger: 'blur' }
        ],
        score: [
          { required: true, message: '请给餐厅评分', trigger: 'change' }
        ]
      }
    };
  },
  created() {
    this.restaurantId = this.$route.query.id;
    if (this.restaurantId) {
      this.getRestaurantDetail();
      this.getDishes();
      this.getComments();
    } else {
      this.$message.error('无效的餐厅ID');
      this.goBack();
    }
  },
  methods: {
    // 获取餐厅详情
    getRestaurantDetail() {
      this.loading = true;
      getRestaurantById(this.restaurantId).then(res => {
        if (res && res.data) {
          this.restaurant = res.data;
          if (this.restaurant.images) {
            this.imageList = this.restaurant.images.split(',').map(img => {
              // 确保URL格式正确
              if (!img) return null;
              if (!img.startsWith('http') && !img.startsWith('/')) {
                img = '/' + img;
              }
              if (!img.startsWith('http')) {
                img = 'http://localhost:8080' + img;
              }
              return img;
            }).filter(img => img !== null);
          }
        } else {
          this.$message.error('获取餐厅信息失败');
        }
        this.loading = false;
      }).catch(err => {
        console.error('获取餐厅详情错误:', err);
        this.loading = false;
        this.$message.error('获取餐厅信息失败，请检查网络连接');
      });
    },
    // 获取该餐厅的菜品信息
    getDishes() {
      getDishList({ restaurantId: this.restaurantId }).then(res => {
        if (res && res.data) {
          let dishData = Array.isArray(res.data) ? res.data : (res.data.data || []);
          this.dishes = dishData;
          this.specialDishes = this.dishes.filter(dish => dish.isSpecial === 1);
        } else {
          this.dishes = [];
          this.specialDishes = [];
          this.$message.error('获取菜品信息失败');
        }
      }).catch(err => {
        console.error('获取菜品信息错误:', err);
        this.dishes = [];
        this.specialDishes = [];
        this.$message.error('获取菜品信息失败，请检查网络连接');
      });
    },
    // 获取该餐厅的评论信息
    getComments() {
      getRestaurantCommentList({ restaurantId: this.restaurantId }).then(res => {
        if (res && res.data) {
          let commentData = Array.isArray(res.data) ? res.data : (res.data.data || []);
          // 处理每个评论，确保头像的URL格式正确
          this.comments = commentData.map(comment => {
            // 处理头像URL
            if (comment.avatar && !comment.avatar.startsWith('http')) {
              if (!comment.avatar.startsWith('/')) {
                comment.avatar = '/' + comment.avatar;
              }
              comment.avatar = 'http://localhost:8080' + comment.avatar;
            }
            
            // 确保用户名使用正确的字段
            if (!comment.createBy && comment.userName) {
              comment.createBy = comment.userName;
            }
            
            return comment;
          });
        } else {
          this.comments = [];
        }
      }).catch(err => {
        console.error('获取评论信息错误:', err);
        this.comments = [];
      });
    },
    // 返回上一页
    goBack() {
      this.$router.go(-1);
    },
    // 价格等级文字
    getPriceLevel(level) {
      const levels = ['很便宜', '便宜', '适中', '贵', '很贵'];
      return level > 0 && level <= 5 ? levels[level - 1] : '';
    },
    // 获取第一张图片
    getFirstImage(images) {
      if (!images) return require('@/assets/image/default/default-food.jpg');
      try {
        const imgArray = images.split(',');
        let imgUrl = imgArray[0];
        if (!imgUrl) return require('@/assets/image/default/default-food.jpg');
        
        // 确保URL格式正确
        if (!imgUrl.startsWith('http') && !imgUrl.startsWith('/')) {
          imgUrl = '/' + imgUrl;
        }
        if (!imgUrl.startsWith('http')) {
          imgUrl = 'http://localhost:8080' + imgUrl;
        }
        
        return imgUrl;
      } catch (error) {
        console.error('获取图片错误:', error);
        return require('@/assets/image/default/default-food.jpg');
      }
    },
    // 截断文本
    truncateText(text, maxLength) {
      if (!text) return '';
      return text.length > maxLength ? text.substr(0, maxLength) + '...' : text;
    },
    // 格式化时间
    formatTime(time) {
      if (!time) return '';
      const date = new Date(time);
      return date.toLocaleString();
    },
    // 显示添加评论对话框
    showAddComment() {
      // 检查用户是否登录
      const token = localStorage.getItem('user_token');
      if (!token) {
        this.$message.warning('请先登录后再发表评论');
        this.$router.push('/login');
        return;
      }
      
      // 获取当前登录用户信息
      const userInfo = JSON.parse(localStorage.getItem('user_info'));
      
      // 重置评论表单
      this.commentForm = {
        restaurantId: this.restaurantId,
        content: '',
        score: 5,
        userId: userInfo ? userInfo.id : null, // 添加用户ID
        avatar: userInfo ? userInfo.avatar : null, // 添加用户头像
        createBy: userInfo ? userInfo.userName : '游客' // 使用userName作为用户名
      };
      
      this.commentDialogVisible = true;
    },
    // 提交评论
    submitComment() {
      this.$refs.commentForm.validate(valid => {
        if (valid) {
          saveRestaurantComment(this.commentForm).then(res => {
            this.$message.success('评论发表成功');
            this.commentDialogVisible = false;
            // 重新获取评论列表
            this.getComments();
          }).catch(err => {
            console.error('提交评论错误:', err);
            this.$message.error('评论发表失败，请稍后重试');
          });
        }
      });
    }
  }
};
</script>

<style scoped>
/* 基础样式 */
.food-detail {
  width: 100%;
  min-height: 100vh;
  background-color: #f6f6f8;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.detail-container {
  width: 90%;
  max-width: 1200px;
  padding: 30px 0 50px;
}

/* 返回按钮 */
.back-section {
  margin-bottom: 20px;
  margin-top: 10px;
}

.back-button {
  display: inline-flex;
  align-items: center;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 20px;
  color: #606266;
  background-color: white;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
}

.back-button:hover {
  color: #1bbc9b;
  transform: translateX(-5px);
}

.back-button i {
  font-size: 16px;
  margin-right: 5px;
}

/* 餐厅详情内容 */
.restaurant-detail {
  display: flex;
  flex-direction: column;
  gap: 30px;
}

/* 餐厅头部信息 */
.restaurant-header {
  background-color: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.restaurant-title {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #f2f2f2;
}

.restaurant-title h1 {
  margin: 0;
  font-size: 24px;
  color: #333;
  font-weight: 600;
}

.restaurant-rating {
  display: flex;
  align-items: center;
  background-color: #f9f9f9;
  padding: 6px 12px;
  border-radius: 20px;
}

.price-star {
  color: #f7ba2a;
  margin-right: 2px;
}

.price-text {
  margin-left: 5px;
  color: #666;
  font-weight: 500;
}

/* 信息卡片 - 更紧凑的布局 */
.compact-info-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.info-row {
  display: flex;
  flex-wrap: wrap;
  gap: 15px;
  width: 100%;
}

.info-item {
  display: flex;
  align-items: center;
  padding: 10px 15px;
  background-color: #f9f9f9;
  border-radius: 8px;
  flex: 1;
  min-width: 200px;
}

.info-item i {
  font-size: 18px;
  color: #1bbc9b;
  margin-right: 8px;
}

.info-item .info-label {
  font-size: 14px;
  color: #909399;
  margin-right: 5px;
  white-space: nowrap;
}

.info-item .info-value {
  font-size: 14px;
  color: #333;
  word-break: break-all;
}

/* 轮播图 */
.restaurant-carousel-section {
  background-color: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.carousel-item-container {
  height: 100%;
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  border-radius: 8px;
}

.carousel-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* 内容区域通用样式 */
.content-section {
  width: 100%;
}

.section-box {
  background-color: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.section-title {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 1px solid #f2f2f2;
}

.section-title i {
  font-size: 20px;
  color: #1bbc9b;
  margin-right: 10px;
}

.section-title h2 {
  margin: 0;
  font-size: 18px;
  color: #333;
  font-weight: 600;
}

/* 餐厅介绍 */
.introduce-content {
  color: #606266;
  line-height: 1.8;
  font-size: 15px;
}

.introduce-content p {
  margin: 0;
}

.no-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 30px 0;
  color: #909399;
}

.no-content i {
  font-size: 40px;
  margin-bottom: 10px;
  color: #dcdfe6;
}

/* 菜品网格 */
.dishes-grid {
  margin-bottom: 0;
}

/* 菜品卡片 */
.dish-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
  margin-bottom: 30px;
  transition: all 0.3s;
}

.dish-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

.dish-img {
  height: 180px;
  overflow: hidden;
  position: relative;
}

.dish-img .image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s;
}

.dish-card:hover .image {
  transform: scale(1.05);
}

.special-badge {
  position: absolute;
  top: 10px;
  right: 10px;
  background-color: #e6a23c;
  color: white;
  padding: 4px 10px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
}

.dish-info {
  padding: 15px;
}

.dish-title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 8px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.dish-meta {
  display: flex;
  justify-content: space-between;
  margin-bottom: 8px;
}

.dish-type {
  font-size: 14px;
  color: #909399;
}

.dish-price {
  font-size: 14px;
  color: #f56c6c;
  font-weight: 600;
}

.dish-desc {
  font-size: 13px;
  color: #606266;
  line-height: 1.5;
  height: 40px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

/* 表格样式 */
.price-value {
  color: #f56c6c;
  font-weight: 600;
}

/* 评论区域 */
.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.title-left {
  display: flex;
  align-items: center;
}

.comment-count {
  margin-left: 10px;
  color: #909399;
  font-size: 14px;
  font-weight: normal;
}

.comment-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.comment-item {
  padding: 20px;
  background-color: #f9f9f9;
  border-radius: 10px;
}

.comment-user {
  display: flex;
  align-items: center;
  margin-bottom: 15px;
}

.user-info {
  margin-left: 15px;
  flex: 1;
}

.user-name {
  font-size: 15px;
  font-weight: 600;
  color: #333;
  margin-bottom: 5px;
}

.comment-time {
  font-size: 12px;
  color: #909399;
}

.comment-rating {
  display: flex;
  align-items: center;
}

.score-text {
  margin-left: 5px;
  font-size: 14px;
  color: #666;
}

.comment-content {
  font-size: 14px;
  line-height: 1.7;
  color: #606266;
  padding-left: 50px;
}

/* 空数据样式 */
.empty-data {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 50px 0;
  color: #909399;
}

.empty-data i {
  font-size: 50px;
  margin-bottom: 20px;
  color: #dcdfe6;
}

.empty-data p {
  margin-bottom: 15px;
  font-size: 15px;
}

/* 评论对话框 */
.comment-dialog >>> .el-dialog__header {
  text-align: center;
  padding: 20px;
  background-color: #f6f7fb;
  border-bottom: 1px solid #ebeef5;
}

.comment-dialog >>> .el-dialog__title {
  font-weight: 600;
  color: #333;
}

.comment-dialog >>> .el-dialog__body {
  padding: 30px 25px;
}

/* 响应式调整 */
@media (max-width: 768px) {
  .detail-container {
    width: 95%;
    padding: 20px 0 40px;
  }
  
  .info-row {
    flex-direction: column;
    gap: 10px;
  }
  
  .info-item {
    flex: 1 0 100%;
    min-width: 100%;
  }
  
  .restaurant-title {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .restaurant-rating {
    margin-top: 5px;
  }
  
  .comment-user {
    flex-wrap: wrap;
  }
  
  .comment-rating {
    margin-top: 10px;
    margin-left: 50px;
  }
  
  .comment-content {
    padding-left: 0;
  }
}

@media (max-width: 576px) {
  .section-title h2 {
    font-size: 16px;
  }
  
  .dish-img {
    height: 150px;
  }
}
</style> 