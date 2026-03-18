<template>
  <div class="header">
    <div class="header-container">
      <div class="logo-container">
        <div class="system-logo" @click="toPage('index')">
          <img src="../assets/image/new-logo.svg" alt="System Logo">
          <div class="system-title">旅游信息推荐平台</div>
        </div>
      </div>
      <div class="nav-container">
        <div class="nav-menu">
          <div @click="toPage('index')" :class="{'nav-item': true, 'active': $route.path == '/'}" style="background-color: #fff;">
            <i class="el-icon-monitor"></i><span>系统首页</span>
          </div>
          <div @click="toPage('attractions')" :class="{'nav-item': true, 'active': $route.path == '/attractions'}">
            <i class="el-icon-location"></i><span>景点信息</span>
          </div>
          <div @click="toPage('line')" :class="{'nav-item': true, 'active': $route.path == '/line'}">
            <i class="el-icon-guide"></i><span>旅游线路</span>
          </div>
          <div @click="toPage('hotel')" :class="{'nav-item': true, 'active': $route.path == '/hotel'}">
            <i class="el-icon-house"></i><span>景区酒店</span>
          </div>
          <div @click="toPage('food')" :class="{'nav-item': true, 'active': $route.path == '/food'}">
            <i class="el-icon-dish"></i><span>美食信息</span>
          </div>
          <div @click="toPage('forum')" :class="{'nav-item': true, 'active': $route.path == '/forum'}">
            <i class="el-icon-chat-dot-square"></i><span>旅游资讯</span>
          </div>
          <div @click="toPage('favor')" :class="{'nav-item': true, 'active': $route.path == '/favor'}">
            <i class="el-icon-star-on"></i><span>我的收藏</span>
          </div>
          <div @click="toPage('order')" :class="{'nav-item': true, 'active': $route.path == '/order'}" style="background-color: #fff;">
            <i class="el-icon-tickets"></i><span>我的预定</span>
          </div>
        </div>
      </div>
      <div class="user-actions">
        <div class="user-info">
        <div class="user-avatar" @click="toCenter">
          <img :src="userAvatar" alt="User Avatar">
          </div>
        </div>
        <div class="logout-btn" @click="loginOut">
          <i class="el-icon-switch-button"></i>
          <span>退出</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
  import { mapState } from 'vuex'
  
  export default {
    data() {
      return{
        name: "",
        defaultAvatar: require('../assets/image/logo.png')
      }
    },
    computed: {
      ...mapState(['user']),
      userAvatar() {
        if (this.user && this.user.avatar) {
          return this.$store.state.HOST + this.user.avatar
        }
        return this.defaultAvatar
      },
      userName() {
        return this.user ? this.user.userName : '游客'
      }
    },
    methods: {
      toCenter() {
        this.$router.push("/center")
      },
      toPage(name) {
        if (name == "index") {
          this.$router.push("/")
        } else if (name == "attractions") {
          this.$router.push("/attractions")
        } else if (name == "line") {
          this.$router.push("/line")
        } else if (name == "hotel") {
          this.$router.push("/hotel")
        } else if (name == "food") {
          this.$router.push("/food")
        } else if (name == "forum") {
          this.$router.push("/forum")
        } else if (name == "order") {
          this.$router.push("/order")
        } else if (name == "favor") {
          this.$router.push("/favor")
        }
      },
      loginOut() {
        this.$store.dispatch('logout').then(() => {
          window.localStorage.removeItem("user_info")
          window.localStorage.removeItem("user_token")
          this.$message({
              message: '退出成功',
              type: 'success'
          });
          setTimeout(function(){
              window.location.reload()
          },1000)
        })
      }
    },
    created() {
      // 确保用户信息已加载
      if (!this.user) {
        this.$store.dispatch('loadUserInfo')
      }
    }
 }
</script>

<style scoped>
  .header {
    width: 100%;
    height: 80px; /* 增加高度 */
    background-color: #ffffff;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
    position: sticky;
    top: 0;
    z-index: 1000;
    border-bottom: 1px solid rgba(0, 0, 0, 0.03);
  }

  .header-container {
    width: 95%;
    max-width: 1400px;
    height: 100%;
    margin: 0 auto;
    display: flex;
    justify-content: flex-start;
    align-items: center;
    position: relative;
    z-index: 1001;
    background-color: #ffffff;
  }

  .logo-container {
    height: 56px; /* 增加高度 */
    display: flex;
    align-items: center;
    margin-right: 30px;
    margin-left: -40px;
    z-index: 1002;
  }

  .system-logo {
    display: flex;
    align-items: center;
    cursor: pointer;
    transition: all 0.3s ease;
    padding: 8px 16px;
    border-radius: 8px;
    background: linear-gradient(145deg, #f8f9fa, #f0f2f5);
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  }

  .system-logo:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  }

  .system-logo img {
    height: 40px; /* 增加logo图标尺寸 */
    width: 40px; /* 增加logo图标尺寸 */
    object-fit: contain;
  }

  .system-title {
    margin-left: 12px;
    font-weight: 600;
    background: linear-gradient(90deg, #2c5282, #3182ce);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    font-size: 20px; /* 增加标题字体大小 */
    letter-spacing: 0.5px;
    white-space: nowrap;
  }

  .nav-container {
    flex: 1;
    margin: 0 20px;
    overflow: visible;
    position: relative;
    z-index: 1001;
  }

  .nav-menu {
    display: flex;
    justify-content: flex-start;
    gap: 10px;
    flex-wrap: nowrap;
    overflow-x: auto;
    scrollbar-width: none; /* Firefox */
    -ms-overflow-style: none; /* IE and Edge */
    height: 100%;
    padding: 0;
    background-color: #ffffff;
  }

  .nav-menu::-webkit-scrollbar {
    display: none; /* Chrome, Safari, Opera */
  }

  .nav-item {
    height: 46px; /* 增加导航项目高度 */
    padding: 0 18px; /* 增加水平内边距 */
    font-size: 15px;
    font-weight: 500;
    color: #4a5568;
    cursor: pointer;
    border-radius: 8px;
    transition: all 0.3s ease;
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px; /* 增加图标和文字间距 */
    white-space: nowrap;
    flex-shrink: 0;
    margin: 5px 0;
    background-color: #ffffff;
    z-index: 1001;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
  }

  .nav-item i {
    font-size: 16px;
    opacity: 0.8;
  }

  .nav-item:hover {
    color: #3182ce;
    background-color: rgba(49, 130, 206, 0.08);
    transform: translateY(-1px);
  }

  .nav-item.active {
    color: #3182ce;
    background: linear-gradient(145deg, rgba(49, 130, 206, 0.12), rgba(49, 130, 206, 0.05));
    font-weight: 600;
    box-shadow: 0 2px 8px rgba(49, 130, 206, 0.15);
  }

  .nav-item.active i {
    opacity: 1;
  }

  .nav-item.active::after {
    content: '';
    position: absolute;
    bottom: -3px;
    left: 50%;
    transform: translateX(-50%);
    width: 24px;
    height: 3px;
    background: linear-gradient(90deg, #3182ce, #63b3ed);
    border-radius: 3px;
    z-index: 2;
  }

  .user-actions {
    display: flex;
    align-items: center;
    gap: 16px;
    flex-shrink: 0;
    position: relative;
    z-index: 1002;
    background-color: #ffffff;
    padding: 5px 10px;
    border-radius: 8px;
    margin-left: auto;
  }

  .user-info {
    display: flex;
    align-items: center;
  }

  .user-avatar {
    width: 45px; /* 增加用户头像尺寸 */
    height: 45px; /* 增加用户头像尺寸 */
    border-radius: 50%;
    overflow: hidden;
    cursor: pointer;
    border: 2px solid #e2e8f0;
    transition: all 0.3s ease;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    flex-shrink: 0;
    background-color: #fff;
  }

  .user-avatar:hover {
    border-color: #3182ce;
    transform: scale(1.05);
    box-shadow: 0 4px 12px rgba(49, 130, 206, 0.2);
  }

  .user-avatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .logout-btn {
    padding: 10px 20px; /* 增加退出按钮内边距 */
    border-radius: 8px;
    background: linear-gradient(135deg, #3182ce, #2c5282);
    color: white;
    font-size: 15px; /* 增加字体大小 */
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 2px 10px rgba(49, 130, 206, 0.3);
    display: flex;
    align-items: center;
    gap: 8px; /* 增加图标和文字间距 */
    white-space: nowrap;
  }

  .logout-btn:hover {
    background: linear-gradient(135deg, #4299e1, #3182ce);
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(49, 130, 206, 0.4);
  }

  @media (max-width: 1200px) {
    .system-title {
      display: none;
    }
    
    .nav-item {
      padding: 0 12px;
    }
  }

  @media (max-width: 992px) {
    .nav-item {
      padding: 0 10px;
      font-size: 14px;
    }
    
    .nav-item i {
      font-size: 14px;
    }
  }

  @media (max-width: 768px) {
    .header-container {
      width: 95%;
    }
    
    .nav-item span {
      display: none;
    }
    
    .nav-item i {
      font-size: 18px;
    }
  }
</style>
