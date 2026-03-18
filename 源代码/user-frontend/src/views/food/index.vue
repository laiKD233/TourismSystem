<template>
  <div class="food">
    <headers></headers>
    
    <div class="food-container">
      <!-- 优化筛选区域 -->
      <div class="filter-container">
        <h2 class="filter-title">
          <i class="el-icon-filter"></i> 筛选条件
        </h2>
        <el-form :model="queryParams" ref="queryForm" :inline="true" class="filter-form">
          <el-form-item>
            <el-input 
              v-model="queryParams.name" 
              placeholder="餐厅名称" 
              clearable 
              prefix-icon="el-icon-search"
              style="width: 220px" 
              @keyup.enter.native="handleSearch" />
          </el-form-item>
          <el-form-item>
            <el-select 
              v-model="queryParams.region" 
              placeholder="所在地区" 
              clearable 
              style="width: 220px">
              <el-option v-for="item in regionOptions" :key="item" :label="item" :value="item" />
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-select 
              v-model="queryParams.cuisineType" 
              placeholder="菜系类型" 
              clearable 
              style="width: 220px">
              <el-option v-for="item in cuisineOptions" :key="item" :label="item" :value="item" />
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-select 
              v-model="queryParams.priceLevel" 
              placeholder="价格等级" 
              clearable 
              style="width: 220px">
              <el-option v-for="(label, value) in priceLevelOptions" :key="value" :label="label" :value="parseInt(value)" />
            </el-select>
          </el-form-item>
          <el-form-item class="filter-buttons">
            <el-button type="primary" icon="el-icon-search" @click="handleSearch" size="medium">搜索</el-button>
            <el-button icon="el-icon-refresh" @click="resetSearch" size="medium">重置</el-button>
          </el-form-item>
        </el-form>
      </div>

      <!-- 结果计数显示 -->
      <div class="result-count" v-if="!loading">
        找到 <span class="highlight">{{total}}</span> 家餐厅
      </div>

      <!-- 餐厅列表 -->
      <div class="restaurant-list" v-loading="loading">
        <div class="restaurant-grid">
          <el-card 
            v-for="(item, index) in restaurantList" 
            :key="index" 
            class="restaurant-card" 
            shadow="hover" 
            @click.native="viewDetail(item)">
            <div class="restaurant-img">
              <img :src="getFirstImage(item.images)" alt="餐厅图片" class="image">
              <div class="price-badge">
                <i v-for="n in item.priceLevel" :key="n" class="el-icon-star-on"></i>
              </div>
            </div>
            <div class="restaurant-info">
              <div class="restaurant-title">
                <span class="name">{{ item.name }}</span>
              </div>
              <div class="restaurant-meta">
                <div class="cuisine-tag">
                  <i class="el-icon-dish"></i> {{item.cuisineType || '暂无分类'}}
                </div>
                <div class="location">
                  <i class="el-icon-location-outline"></i> {{item.region || '未知地区'}}
                </div>
              </div>
              <div class="restaurant-desc">{{ truncateText(item.introduce, 60) }}</div>
              <div class="restaurant-action">
                <el-button type="primary" size="small" round>查看详情</el-button>
              </div>
            </div>
          </el-card>
        </div>
        
        <!-- 空数据提示 -->
        <div v-if="restaurantList.length === 0 && !loading" class="empty-data">
          <i class="el-icon-dish"></i>
          <p>暂无符合条件的餐厅信息</p>
          <el-button type="text" @click="resetSearch">清除筛选条件</el-button>
        </div>
      </div>
      
      <!-- 分页控件 -->
      <div class="pagination-container">
        <el-pagination
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
          :current-page="queryParams.pageNum"
          :page-sizes="[8, 16, 24, 32]"
          :page-size="queryParams.pageSize"
          layout="total, sizes, prev, pager, next, jumper"
          :total="total"
          background>
        </el-pagination>
      </div>
    </div>
    <bottoms></bottoms>
  </div>
</template>

<script>
import { getRestaurantList } from '@/api/api';
import headers from '@/components/header';
import bottoms from '@/components/bottom';

export default {
  name: "FoodList",
  components: {
    headers,
    bottoms
  },
  data() {
    return {
      loading: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 8,
        name: '',
        region: '',
        cuisineType: '',
        priceLevel: '',
        state: 1  // 只查询启用状态的餐厅
      },
      total: 0,
      restaurantList: [],
      // 筛选选项
      regionOptions: [],
      cuisineOptions: [],
      priceLevelOptions: {
        '1': '很便宜',
        '2': '便宜',
        '3': '适中',
        '4': '贵',
        '5': '很贵'
      }
    };
  },
  created() {
    this.getRestaurantList();
    this.getFilterOptions();
  },
  methods: {
    // 获取餐厅列表
    getRestaurantList() {
      this.loading = true;
      getRestaurantList(this.queryParams).then(res => {
        if (res && res.data) {
          // 获取所有餐厅数据
          let allRestaurants = Array.isArray(res.data) ? res.data : (res.data.data || []);
          // 只显示启用状态的餐厅
          allRestaurants = allRestaurants.filter(item => item.state === 1);
          
          // 保存总数量
          this.total = allRestaurants.length;
          
          // 处理查询筛选
          if (this.queryParams.name) {
            allRestaurants = allRestaurants.filter(item => 
              item.name && item.name.toLowerCase().includes(this.queryParams.name.toLowerCase())
            );
          }
          if (this.queryParams.region) {
            allRestaurants = allRestaurants.filter(item => 
              item.region === this.queryParams.region
            );
          }
          if (this.queryParams.cuisineType) {
            allRestaurants = allRestaurants.filter(item => 
              item.cuisineType === this.queryParams.cuisineType
            );
          }
          if (this.queryParams.priceLevel) {
            allRestaurants = allRestaurants.filter(item => 
              item.priceLevel === this.queryParams.priceLevel
            );
          }
          
          // 更新筛选后的总数
          this.total = allRestaurants.length;
          
          // 前端分页处理
          const startIndex = (this.queryParams.pageNum - 1) * this.queryParams.pageSize;
          const endIndex = startIndex + this.queryParams.pageSize;
          this.restaurantList = allRestaurants.slice(startIndex, endIndex);
          
          // 当筛选结果为空时显示提示
          if (this.restaurantList.length === 0 && this.hasFilterConditions()) {
            this.$notify({
              title: '筛选结果',
              message: '没有找到符合条件的餐厅，请尝试其他筛选条件',
              type: 'info',
              duration: 3000
            });
          }
        } else {
          this.restaurantList = [];
          this.total = 0;
          this.$message.error('获取餐厅列表失败');
        }
        this.loading = false;
      }).catch(err => {
        console.error('获取餐厅列表错误:', err);
        this.restaurantList = [];
        this.total = 0;
        this.loading = false;
        this.$message.error('获取餐厅列表失败，请检查网络连接');
      });
    },
    // 获取筛选选项
    getFilterOptions() {
      getRestaurantList().then(res => {
        if (res && res.data) {
          let restaurants = Array.isArray(res.data) ? res.data : (res.data.data || []);
          // 提取地区选项
          this.regionOptions = [...new Set(restaurants.map(item => item.region))].filter(Boolean);
          // 提取菜系选项
          this.cuisineOptions = [...new Set(restaurants.map(item => item.cuisineType))].filter(Boolean);
        }
      }).catch(err => {
        console.error('获取筛选选项错误:', err);
      });
    },
    // 搜索操作
    handleSearch() {
      this.queryParams.pageNum = 1;
      this.getRestaurantList();
    },
    // 重置搜索
    resetSearch() {
      this.queryParams = {
        pageNum: 1,
        pageSize: 8,
        name: '',
        region: '',
        cuisineType: '',
        priceLevel: '',
        state: 1
      };
      this.getRestaurantList();
    },
    // 查看餐厅详情
    viewDetail(restaurant) {
      this.$router.push({
        path: '/food/detail',
        query: { id: restaurant.id }
      });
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
    // 判断是否设置了过滤条件
    hasFilterConditions() {
      return this.queryParams.name || 
             this.queryParams.region || 
             this.queryParams.cuisineType || 
             this.queryParams.priceLevel;
    },
    // 页码变更
    handleCurrentChange(page) {
      this.queryParams.pageNum = page;
      // 滚动到页面顶部，提升用户体验
      window.scrollTo({
        top: 0,
        behavior: 'smooth'
      });
      this.getRestaurantList();
    },
    // 每页条数变更
    handleSizeChange(size) {
      this.queryParams.pageSize = size;
      this.queryParams.pageNum = 1;
      this.getRestaurantList();
    }
  }
};
</script>

<style scoped>
/* 基础样式 */
.food {
  width: 100%;
  min-height: 100vh;
  background-color: #f6f6f8;
  display: flex;
  flex-direction: column;
  align-items: center;
}

/* 删除了横幅区域样式 */

/* 主容器 */
.food-container {
  width: 90%;
  max-width: 1400px;
  padding: 0 0 50px;
  margin-top: 30px; /* 增加与导航栏的间距 */
}

/* 筛选区域 */
.filter-container {
  background-color: #fff;
  padding: 25px 30px;
  border-radius: 12px;
  margin-bottom: 30px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
}

.filter-title {
  margin: 0 0 20px;
  color: #333;
  font-size: 20px;
  display: flex;
  align-items: center;
}

.filter-title i {
  margin-right: 10px;
  color: #1bbc9b;
}

.filter-form {
  display: flex;
  flex-wrap: wrap;
  gap: 20px;
}

.filter-buttons {
  margin-top: 10px;
}

/* 结果计数 */
.result-count {
  font-size: 16px;
  color: #606266;
  margin-bottom: 20px;
}

.result-count .highlight {
  color: #1bbc9b;
  font-weight: bold;
  font-size: 18px;
}

/* 餐厅列表 */
.restaurant-list {
  min-height: 500px;
  margin-bottom: 30px;
}

.restaurant-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 30px;
  margin-bottom: 30px;
}

/* 响应式布局调整 */
@media screen and (max-width: 1200px) {
  .restaurant-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media screen and (max-width: 900px) {
  .restaurant-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media screen and (max-width: 576px) {
  .restaurant-grid {
    grid-template-columns: 1fr;
  }
  
  .filter-form {
    grid-template-columns: 1fr;
  }
}

.restaurant-card {
  border-radius: 12px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.3s;
  height: 100%;
  border: none;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.restaurant-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
}

.restaurant-card:hover .image {
  transform: scale(1.05);
}

.restaurant-img {
  height: 200px;
  overflow: hidden;
  position: relative;
  border-radius: 12px 12px 0 0;
}

.restaurant-img .image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s ease;
}

.price-badge {
  position: absolute;
  top: 10px;
  right: 10px;
  background: linear-gradient(to right, rgba(27, 188, 155, 0.9), rgba(21, 159, 130, 0.9));
  color: #ffffff;
  padding: 4px 10px;
  border-radius: 20px;
  font-size: 12px;
  box-shadow: 0 3px 6px rgba(0, 0, 0, 0.1);
}

.restaurant-info {
  padding: 15px 20px;
}

.restaurant-title {
  margin-bottom: 10px;
}

.restaurant-title .name {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  display: block;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.restaurant-meta {
  display: flex;
  justify-content: space-between;
  margin-bottom: 12px;
  font-size: 14px;
}

.cuisine-tag {
  color: #1bbc9b;
  font-weight: 500;
}

.location {
  color: #909399;
}

.restaurant-desc {
  font-size: 14px;
  color: #606266;
  line-height: 1.6;
  height: 45px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  margin-bottom: 15px;
}

.restaurant-action {
  text-align: right;
}

.restaurant-action .el-button {
  border-radius: 20px;
  padding: 8px 15px;
}

/* 空数据样式 */
.empty-data {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 300px;
  color: #909399;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.05);
}

.empty-data i {
  font-size: 60px;
  margin-bottom: 20px;
  color: #dcdfe6;
}

.empty-data p {
  font-size: 16px;
  margin-bottom: 15px;
}

/* 分页容器 */
.pagination-container {
  display: flex;
  justify-content: center;
  margin-top: 30px;
  padding: 15px 0;
}

/* 分页样式优化 */
/deep/ .el-pagination {
  padding: 10px 15px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0,0,0,0.1);
}

/deep/ .el-pagination.is-background .el-pager li:not(.disabled).active {
  background-color: #1bbc9b;
  color: white;
  font-weight: bold;
}

/* 响应式调整 */
@media (max-width: 768px) {
  .banner-container {
    height: 200px;
  }
  
  .banner-title {
    font-size: 30px;
  }
  
  .banner-subtitle {
    font-size: 16px;
  }
  
  .food-container {
    width: 95%;
  }
  
  .filter-container {
    padding: 20px;
  }
  
  .restaurant-img {
    height: 180px;
  }
}

@media (max-width: 576px) {
  .banner-container {
    height: 180px;
  }
  
  .banner-title {
    font-size: 24px;
  }
  
  .banner-subtitle {
    font-size: 14px;
  }
  
  .restaurant-img {
    height: 160px;
  }
}
</style> 