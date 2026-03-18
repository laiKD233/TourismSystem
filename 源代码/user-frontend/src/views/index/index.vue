<template>
  <div class="index">
    <headers></headers>
    
    <!-- 现代化横幅区域 -->
    <div class="hero-section">
      <div class="hero-container">
        <el-carousel height="500px" indicator-position="none" arrow="always" :interval="5000">
          <el-carousel-item v-for="(item,index) in rotations" :key="index">
            <div class="hero-overlay">
              <div class="hero-content">
                <h1 class="hero-title">探索美丽世界</h1>
                <p class="hero-subtitle">发现令人惊叹的景点和难忘的旅程</p>
                <div class="hero-search">
                  <el-input 
                    placeholder="搜索目的地、景点、美食..." 
                    prefix-icon="el-icon-search" 
                    class="search-input"
                    v-model="searchKeyword"
                    @keyup.enter.native="handleSearch"
                  ></el-input>
                  <el-button type="primary" class="search-btn" @click="handleSearch">
                    <i class="el-icon-position"></i> 开始探索
                  </el-button>
                </div>
              </div>
            </div>
            <img class="hero-image" :src="$store.state.HOST + item.image" alt="旅游景点">
          </el-carousel-item>
        </el-carousel>
      </div>
      
      <!-- 快捷功能导航 -->
      <div class="quick-nav-container">
        <div class="quick-nav">
          <div class="nav-card" @click="toAttraction">
            <div class="nav-icon attraction-icon">
              <i class="el-icon-place"></i>
            </div>
            <span>热门景点</span>
          </div>
          <div class="nav-card" @click="toLine">
            <div class="nav-icon route-icon">
              <i class="el-icon-map-location"></i>
            </div>
            <span>旅游路线</span>
          </div>
          <div class="nav-card" @click="$router.push('/hotel')">
            <div class="nav-icon hotel-icon">
              <i class="el-icon-house"></i>
            </div>
            <span>景区酒店</span>
          </div>
          <div class="nav-card" @click="$router.push('/food')">
            <div class="nav-icon food-icon">
              <i class="el-icon-dish"></i>
            </div>
            <span>美食推荐</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 精选景点推荐 -->
    <div class="section">
      <div class="section-header">
        <h2>精选景点推荐</h2>
        <p>探索令人惊叹的自然奇观和文化胜地</p>
        <div class="view-all" @click="toAttraction">
          查看全部 <i class="el-icon-arrow-right"></i>
        </div>
      </div>
      
      <div class="card-container">
        <div class="attraction-card" v-for="(item,index) in attractions" :key="index" @click="toInfo(item.id)">
          <div class="card-image">
            <img :src="item.images.split(',')[0]" alt="景点图片">
            <div class="card-tag">热门景点</div>
            <div class="card-overlay">
              <el-button type="primary" size="mini" round icon="el-icon-view">查看详情</el-button>
            </div>
          </div>
          <div class="card-content">
            <h3>{{item.name}}</h3>
            <p class="card-desc">{{item.introduce}}</p>
            <div class="card-meta">
              <span class="card-rating">
                <i class="el-icon-star-on"></i> 4.8
              </span>
              <span class="card-location" v-if="extractLocation(item.introduce)">
                <i class="el-icon-location"></i> {{extractLocation(item.introduce)}}
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 精选旅游路线 -->
    <div class="section route-section">
      <div class="section-header">
        <h2>精选旅游路线</h2>
        <p>为您精心设计的完美旅行体验</p>
        <div class="view-all" @click="toLine">
          查看全部 <i class="el-icon-arrow-right"></i>
        </div>
      </div>
      
      <div class="card-container routes-grid">
        <div class="route-card" v-for="(item,index) in line" :key="index" @click="toLineInfo(item.id)">
          <div class="card-image">
            <img :src="item.images.split(',')[0]" alt="路线图片">
            <div class="card-price" v-if="item.price">¥{{item.price}}</div>
            <div class="card-overlay">
              <el-button type="primary" size="mini" round icon="el-icon-view">查看详情</el-button>
            </div>
          </div>
          <div class="card-content">
            <h3>{{item.name}}</h3>
            <div class="card-tags">
              <el-tag size="mini" type="success" v-if="item.geography">{{item.geography}}</el-tag>
              <el-tag size="mini" type="info" v-if="item.temperature">{{item.temperature}}℃</el-tag>
            </div>
            <p class="card-desc">{{item.introduce}}</p>
            <div class="card-meta">
              <span class="card-duration">
                <i class="el-icon-time"></i> {{item.days || '3'}}天{{item.nights || '2'}}晚
              </span>
              <span class="card-difficulty">
                <i class="el-icon-medal"></i> {{item.difficulty || '初级'}}
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 旅行灵感区域 -->
    <div class="inspiration-section">
      <div class="inspiration-content">
        <div class="inspiration-text">
          <h2>寻找您的下一站旅行灵感</h2>
          <p>我们为您精选全球最佳旅游体验和独特目的地</p>
          <el-button type="primary" round @click="$router.push('/forum')">
            浏览旅游资讯 <i class="el-icon-right"></i>
          </el-button>
        </div>
        <div class="inspiration-stats">
          <div class="stat-item">
            <div class="stat-number">{{count || '1000'}}+</div>
            <div class="stat-label">注册用户</div>
          </div>
          <div class="stat-item">
            <div class="stat-number">{{attractions.length * 10 || '200'}}+</div>
            <div class="stat-label">精选景点</div>
          </div>
          <div class="stat-item">
            <div class="stat-number">{{line.length * 5 || '50'}}+</div>
            <div class="stat-label">旅游路线</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
  import {getSysRotationsList,getSysAttractionsIndex,getUserCount,getSysLineIndex} from '../../api/api'
  import headers from '@/components/header'
  export default {
    data() {
      return{
        rotations: [],
        attractions: [],
        count: 0,
        line: [],
        searchKeyword: '',
      }
    },
    components: {
      headers
    },
    methods: {
      // 从景点介绍中提取地理位置信息
      extractLocation(introduce) {
        if (!introduce) return '';
        
        // 提取"位于..."的信息
        const locationMatch = introduce.match(/位于([^，。,\.]+)/);
        if (locationMatch && locationMatch[1]) {
          return locationMatch[1].trim();
        }
        
        // 提取"地处..."的信息
        const areaMatch = introduce.match(/地处([^，。,\.]+)/);
        if (areaMatch && areaMatch[1]) {
          return areaMatch[1].trim();
        }
        
        return '';
      },
      handleSearch() {
        if (!this.searchKeyword || this.searchKeyword.trim() === '') {
          this.$message({
            message: '请输入搜索关键词',
            type: 'warning'
          });
          return;
        }
        
        this.$router.push({
          path: '/attractions',
          query: { keyword: this.searchKeyword }
        });
      },
      toAttraction() {
        this.$router.push("/attractions")
      },
      toLine() {
        this.$router.push("/line")
      },
      toInfo(id) {
        this.$router.push("/attractionsInfo?id=" + id)
      },
      toLineInfo(id) {
        this.$router.push("/lineInfo?id=" + id)
      },
      getSysRotationsList() {
        getSysRotationsList().then(res => {
          if (res.code == 1000) {
            this.rotations = res.data
          }
        })
      },
      getSysAttractionsIndex() {
        // 获取当前用户的token
        const token = window.localStorage.getItem("user_token");
        console.log("获取推荐景点，当前用户状态:", token ? "已登录" : "未登录");
        
        getSysAttractionsIndex().then(res => {
          if (res.code == 1000) {
            // 如果返回的数据超过4条，随机抽取4条显示
            let attractions = res.data;
            if (attractions.length > 4) {
              // 随机抽取4条数据
              const randomAttrs = [];
              const tempAttrs = [...attractions];
              for (let i = 0; i < 4; i++) {
                const randomIndex = Math.floor(Math.random() * tempAttrs.length);
                randomAttrs.push(tempAttrs.splice(randomIndex, 1)[0]);
              }
              this.attractions = randomAttrs;
            } else {
              this.attractions = attractions;
            }
            console.log("获取到推荐景点数量:", attractions.length, "显示数量:", this.attractions.length);
          }
        })
      },
      getUserCount() {
        getUserCount().then(res => {
          if (res.code == 1000) {
            this.count = res.data
          }
        })
      },
      getSysLineIndex() {
        getSysLineIndex({limit: 4}).then(res => {
          if (res.code == 1000) {
            this.line = res.data
          }
        })
      }
    },
    mounted() {
      this.getSysRotationsList()
      this.getSysAttractionsIndex()
      this.getUserCount()
      this.getSysLineIndex()
      
      // 监听登录状态变化，重新获取个性化推荐
      window.addEventListener('storage', (e) => {
        if (e.key === 'user_token') {
          console.log("登录状态变化，重新获取推荐景点");
          this.getSysAttractionsIndex();
        }
      });
    },
    // 组件销毁时移除事件监听
    beforeDestroy() {
      window.removeEventListener('storage', this.handleStorageChange);
    }
 }
</script>

<style scoped>
  /* 基础样式 */
  .index {
    font-family: 'Helvetica Neue', 'PingFang SC', 'Microsoft YaHei', sans-serif;
    color: #333;
    background-color: #fff;
    overflow-x: hidden;
  }

  /* 英雄区域 */
  .hero-section {
    position: relative;
    margin-bottom: 40px;
  }

  /* 轮播图容器样式 */
  .hero-container {
    width: 85%;
    max-width: 1400px;
    margin: 0 auto;
    border-radius: 0 0 8px 8px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  }

  .hero-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .hero-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: linear-gradient(to bottom, rgba(0,0,0,0.4) 0%, rgba(0,0,0,0.6) 100%);
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .hero-content {
    text-align: center;
    color: white;
    max-width: 800px;
    padding: 0 20px;
  }

  .hero-title {
    font-size: 3.5rem;
    font-weight: 700;
    margin-bottom: 1rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    animation: fadeInDown 1s;
  }

  .hero-subtitle {
    font-size: 1.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
    animation: fadeInUp 1s 0.3s both;
  }

  .hero-search {
    display: flex;
    max-width: 600px;
    margin: 0 auto;
    animation: fadeIn 1s 0.6s both;
  }

  .search-input {
    flex: 1;
  }

  .search-input >>> .el-input__inner {
    height: 50px;
    border-top-right-radius: 0;
    border-bottom-right-radius: 0;
    border-right: none;
  }

  .search-btn {
    height: 50px;
    border-top-left-radius: 0;
    border-bottom-left-radius: 0;
    padding: 0 25px;
  }

  /* 快捷导航 */
  .quick-nav-container {
    width: 85%;
    max-width: 1400px;
    margin: 0 auto;
    position: relative;
    z-index: 10;
  }

  .quick-nav {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-top: -40px;
  }

  .nav-card {
    background: white;
    border-radius: 10px;
    width: 180px;
    height: 90px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    transition: all 0.3s ease;
  }

  .nav-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 30px rgba(0,0,0,0.15);
  }

  .nav-icon {
    width: 45px;
    height: 45px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 6px;
    color: white;
    font-size: 22px;
  }

  .attraction-icon {
    background: linear-gradient(135deg, #FF6B6B, #FF8E53);
  }

  .route-icon {
    background: linear-gradient(135deg, #4E65FF, #92EFFD);
  }

  .hotel-icon {
    background: linear-gradient(135deg, #33D9B2, #00CCBC);
  }

  .food-icon {
    background: linear-gradient(135deg, #FFD166, #F0932B);
  }

  /* 内容区域 */
  .section {
    padding: 40px 0;
    max-width: 1400px;
    margin: 0 auto;
    width: 85%;
  }

  .route-section {
    background-color: #f8f9fa;
    border-radius: 8px;
    padding: 40px;
    margin-top: 40px;
    box-shadow: 0 2px 12px rgba(0,0,0,0.05);
  }

  .route-section .card-container {
    margin-top: 20px;
  }

  .route-section .route-card {
    background-color: #fff;
  }

  .alt-bg {
    background-color: #f8f9fa;
    width: 100%;
    max-width: none;
    padding: 40px 20px;
  }

  .alt-bg > * {
    max-width: 1400px;
    width: 85%;
    margin: 0 auto;
  }

  .section-header {
    text-align: center;
    margin-bottom: 30px;
    position: relative;
  }

  .section-header h2 {
    font-size: 2rem;
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 10px;
    position: relative;
    display: inline-block;
  }

  .section-header h2:after {
    content: "";
    position: absolute;
    bottom: -10px;
    left: 50%;
    transform: translateX(-50%);
    width: 60px;
    height: 4px;
    background: linear-gradient(to right, #3498db, #2ecc71);
    border-radius: 2px;
  }

  .section-header p {
    font-size: 1.1rem;
    color: #7f8c8d;
    margin-top: 15px;
  }

  .view-all {
    position: absolute;
    right: 0;
    top: 10px;
    color: #3498db;
    font-size: 0.9rem;
    cursor: pointer;
    transition: all 0.3s;
  }

  .view-all:hover {
    color: #2980b9;
    transform: translateX(5px);
  }

  /* 卡片容器 */
  .card-container {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
    padding: 0;
  }

  /* 路线卡片网格 - 固定4列布局 */
  .routes-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
  }

  /* 响应式调整 */
  @media screen and (max-width: 1200px) {
    .card-container,
    .routes-grid {
      grid-template-columns: repeat(3, 1fr);
    }
  }

  @media screen and (max-width: 992px) {
    .card-container,
    .routes-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media screen and (max-width: 576px) {
    .card-container,
    .routes-grid {
      grid-template-columns: 1fr;
    }
  }

  /* 景点卡片 */
  .attraction-card, .route-card {
    background: white;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
    height: 100%;
  }

  .attraction-card:hover, .route-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 30px rgba(0,0,0,0.15);
  }

  .card-image {
    height: 180px;
    overflow: hidden;
    position: relative;
  }

  .card-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.5s ease;
  }

  .attraction-card:hover .card-image img,
  .route-card:hover .card-image img {
    transform: scale(1.1);
  }

  .card-tag {
    position: absolute;
    top: 15px;
    left: 15px;
    background: rgba(231, 76, 60, 0.9);
    color: white;
    padding: 5px 10px;
    border-radius: 4px;
    font-size: 0.75rem;
    font-weight: 600;
  }

  .card-price {
    position: absolute;
    bottom: 15px;
    right: 15px;
    background: rgba(52, 152, 219, 0.9);
    color: white;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 600;
  }

  .card-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.4);
    display: flex;
    align-items: center;
    justify-content: center;
    opacity: 0;
    transition: opacity 0.3s ease;
  }

  .attraction-card:hover .card-overlay,
  .route-card:hover .card-overlay {
    opacity: 1;
  }

  .card-content {
    padding: 15px;
  }

  .card-content h3 {
    font-size: 1.2rem;
    font-weight: 600;
    margin-bottom: 10px;
    color: #2c3e50;
    white-space: nowrap;
    text-overflow: ellipsis;
    overflow: hidden;
  }

  .card-tags {
    margin-bottom: 10px;
    display: flex;
    gap: 5px;
    flex-wrap: wrap;
  }

  .card-desc {
    color: #555;
    font-size: 0.9rem;
    line-height: 1.5;
    height: 4rem;
    overflow: hidden;
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    margin-bottom: 15px;
  }

  .card-meta {
    display: flex;
    justify-content: space-between;
    color: #7f8c8d;
    font-size: 0.85rem;
  }

  .card-rating, .card-location, .card-duration, .card-difficulty {
    display: flex;
    align-items: center;
    gap: 5px;
  }

  .card-rating i {
    color: #f1c40f;
  }

  /* 旅行灵感区域 */
  .inspiration-section {
    background-image: url('https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    padding: 50px 20px;
    position: relative;
  }

  .inspiration-section:before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: linear-gradient(135deg, rgba(0,0,0,0.7) 0%, rgba(0,0,0,0.5) 100%);
  }

  .inspiration-content {
    position: relative;
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 40px;
  }

  .inspiration-text {
    color: white;
    max-width: 500px;
  }

  .inspiration-text h2 {
    font-size: 2.5rem;
    font-weight: 700;
    margin-bottom: 15px;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
  }

  .inspiration-text p {
    font-size: 1.1rem;
    margin-bottom: 25px;
    text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
  }

  .inspiration-stats {
    display: flex;
    gap: 30px;
  }

  .stat-item {
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    padding: 20px 30px;
    border-radius: 10px;
    text-align: center;
    color: white;
    border: 1px solid rgba(255,255,255,0.2);
  }

  .stat-number {
    font-size: 2.5rem;
    font-weight: 700;
    margin-bottom: 5px;
  }

  .stat-label {
    font-size: 1rem;
    opacity: 0.8;
  }

  /* 动画 */
  @keyframes fadeInDown {
    from {
      opacity: 0;
      transform: translateY(-20px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  @keyframes fadeInUp {
    from {
      opacity: 0;
      transform: translateY(20px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  @keyframes fadeIn {
    from {
      opacity: 0;
    }
    to {
      opacity: 1;
    }
  }

  /* 响应式设计 */
  @media (max-width: 1200px) {
    .card-container {
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    }
  }

  @media (max-width: 992px) {
    .hero-title {
      font-size: 2.8rem;
    }
    
    .hero-subtitle {
      font-size: 1.3rem;
    }
    
    .quick-nav {
      flex-wrap: wrap;
      justify-content: center;
    }
    
    .nav-card {
      width: 160px;
    }
    
    .inspiration-content {
      flex-direction: column;
      text-align: center;
    }
    
    .inspiration-text {
      max-width: 100%;
    }
  }

  @media (max-width: 768px) {
    .hero-title {
      font-size: 2.2rem;
    }
    
    .hero-subtitle {
      font-size: 1.1rem;
    }
    
    .hero-search {
      flex-direction: column;
      gap: 10px;
    }
    
    .search-input >>> .el-input__inner {
      border-radius: 4px;
      border-right: 1px solid #dcdfe6;
    }
    
    .search-btn {
      border-radius: 4px;
      width: 100%;
    }
    
    .nav-card {
      width: calc(50% - 10px);
    }
    
    .section-header h2 {
      font-size: 1.8rem;
    }
    
    .card-container {
      grid-template-columns: 1fr;
    }
    
    .inspiration-stats {
      flex-direction: column;
      gap: 15px;
      width: 100%;
    }
  }

  
</style>