<template>
  <div class="line-detail-page">
    <headers></headers>
    
    <!-- 顶部轮播图 - 调整为非全屏宽度 -->
    <div class="carousel-section">
      <div class="carousel-wrap">
        <div class="carousel-container">
          <el-carousel 
            height="500px" 
            arrow="always" 
            indicator-position="outside" 
            class="main-carousel" 
            :interval="5000"
            v-loading="!info.images">
            <el-carousel-item 
              v-for="(item, index) in info.images ? info.images.split(',') : []" 
              :key="index" 
              :name="'slide-' + index">
              <div class="carousel-img-wrapper">
                <img 
                  :src="item" 
                  alt="线路图片" 
                  class="carousel-img">
              </div>
            </el-carousel-item>
          </el-carousel>
          
          <div class="carousel-overlay">
            <div class="overlay-content">
              <h1 class="line-title animate__animated animate__fadeInUp">{{info.name}}</h1>
              <div class="line-rating animate__animated animate__fadeInUp animate__delay-1s">
                <i class="el-icon-star-on"></i>
                <i class="el-icon-star-on"></i>
                <i class="el-icon-star-on"></i>
                <i class="el-icon-star-on"></i>
                <i class="el-icon-star-on"></i>
                <span class="rating-text">5.0分</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 基本信息提示栏 -->
    <div class="info-bar">
      <div class="info-bar-container">
        <div class="info-item">
          <i class="el-icon-location"></i>
          <span>目的地: {{info.geography}}</span>
        </div>
        <div class="info-item">
          <i class="el-icon-date"></i>
          <span>出行时间: {{info.duration}}</span>
        </div>
        <div class="info-item">
          <i class="el-icon-sunny"></i>
          <span>温度: {{info.temperature}}℃</span>
        </div>
        <div class="info-item highlight">
          <i class="el-icon-money"></i>
          <span>¥{{info.price}}/人</span>
        </div>
        </div>
    </div>
    
    <div class="content-container">
      <div class="main-content">
        <!-- 线路标题和收藏 -->
        <div class="line-header">
          <h1 class="line-name">{{info.name}}</h1>
          <div class="favorite-button">
            <el-button 
              v-if="!flag" 
              size="small" 
              type="success" 
              icon="el-icon-star-on" 
              circle 
              @click="saveSysFavor"
              title="收藏此线路">
            </el-button>
            <el-button 
              v-if="flag" 
              size="small" 
              type="warning" 
              icon="el-icon-star-off" 
              circle 
              @click="removeSysFavor"
              title="取消收藏">
            </el-button>
          </div>
        </div>
        
        <div class="content-layout">
          <!-- 左侧详情内容 -->
          <div class="left-content">
            <!-- 线路概览 -->
            <div class="line-overview">
              <div class="section-title">
                <i class="el-icon-notebook-1"></i>
                线路概览
              </div>
              
              <el-row :gutter="20" class="overview-grid">
                <el-col :xs="24" :sm="12" :md="8">
                  <div class="overview-item">
                    <i class="el-icon-location"></i>
                    <div class="overview-info">
                      <div class="overview-label">目的地</div>
                      <div class="overview-value">{{info.geography}}</div>
                    </div>
                  </div>
                </el-col>
                
                <el-col :xs="24" :sm="12" :md="8">
                  <div class="overview-item">
                    <i class="el-icon-date"></i>
                    <div class="overview-info">
                      <div class="overview-label">出行时间</div>
                      <div class="overview-value">{{info.duration}}</div>
                    </div>
                  </div>
                </el-col>
                
                <el-col :xs="24" :sm="12" :md="8">
                  <div class="overview-item">
                    <i class="el-icon-sunny"></i>
                    <div class="overview-info">
                      <div class="overview-label">温度</div>
                      <div class="overview-value">{{info.temperature}}℃</div>
                    </div>
                  </div>
                </el-col>
              </el-row>
            </div>
            
            <!-- 景点信息 -->
            <div class="line-attractions">
              <div class="section-title">
                <i class="el-icon-picture"></i>
                包含景点
              </div>
              <div class="attractions-content">
                <el-tag 
                  v-for="(attraction, index) in formatAttractions" 
                  :key="index" 
                  type="success" 
                  effect="plain"
                  class="attraction-tag">
                  {{attraction}}
                </el-tag>
              </div>
            </div>
            
            <!-- 行程安排 -->
            <div class="line-schedule">
              <div class="section-title">
                <i class="el-icon-guide"></i>
                行程安排
              </div>
              <div class="schedule-content">
                <p>{{info.schedule}}</p>
              </div>
            </div>
            
            <!-- 线路详情 -->
            <div class="line-detail">
              <div class="section-title">
                <i class="el-icon-tickets"></i>
                线路详情
              </div>
              <div class="detail-content" v-html="info.content"></div>
            </div>
          </div>
          
          <!-- 右侧预订卡片 -->
          <div class="right-content">
            <el-card class="booking-card" shadow="hover">
              <div class="booking-price">
                <span class="price-label">价格</span>
                <span class="price-value">¥{{info.price}}</span>
                <span class="price-unit">/ 人</span>
              </div>
              
              <el-divider></el-divider>
              
              <div class="booking-features">
                <div class="feature-item">
                  <i class="el-icon-medal-1"></i>
                  <span>品质保证</span>
                </div>
                <div class="feature-item">
                  <i class="el-icon-service"></i>
                  <span>专业导游</span>
                </div>
                <div class="feature-item">
                  <i class="el-icon-phone-outline"></i>
                  <span>24小时客服</span>
                </div>
              </div>
              
              <el-button 
                type="primary" 
                class="booking-button"
                @click="openBookingDialog" 
                :disabled="info.state !== 1">
                <i class="el-icon-shopping-cart-2"></i>
                立即预订
              </el-button>
              
              <div class="booking-notice">
                <i class="el-icon-info"></i>
                <span>预订须知：请至少提前3天预订，确保有足够的准备时间。</span>
              </div>
            </el-card>
          </div>
            </div>
        </div>
    </div>
    
    <!-- 预订对话框 -->
    <el-dialog title="预订线路" :visible.sync="bookingDialogVisible" width="60%" custom-class="booking-dialog">
      <el-steps :active="activeStep" simple finish-status="success" class="booking-steps">
        <el-step title="填写信息"></el-step>
        <el-step title="确认订单"></el-step>
        <el-step title="完成预订"></el-step>
      </el-steps>
      
      <el-form :model="bookingForm" :rules="bookingRules" ref="bookingForm" label-width="100px" class="booking-form">
        <div v-if="activeStep === 1">
          <el-form-item label="出行时间" prop="travelTime">
            <el-date-picker
              v-model="bookingForm.travelTime"
              type="datetime"
              placeholder="选择出行时间"
              :picker-options="pickerOptions"
              style="width: 100%;">
            </el-date-picker>
          </el-form-item>
          <el-form-item label="出行人数" prop="num">
            <el-input-number 
              v-model="bookingForm.num" 
              :min="1" 
              :max="20" 
              @change="calculateTotal"
              style="width: 100%;">
            </el-input-number>
          </el-form-item>
          
          <el-divider content-position="center">出行人信息</el-divider>
          
          <div v-for="(person, index) in bookingForm.people" :key="index" class="traveler-info">
            <div class="traveler-header">
              <h3>出行人 {{index + 1}}</h3>
              <el-button v-if="index > 0" type="danger" size="mini" icon="el-icon-delete" circle @click="removeTraveler(index)"></el-button>
            </div>
            
            <el-row :gutter="20">
              <el-col :span="8">
                <el-form-item :label="'姓名'" :prop="'people.' + index + '.name'" :rules="{ required: true, message: '请输入姓名', trigger: 'blur' }">
                  <el-input v-model="person.name" placeholder="请输入姓名"></el-input>
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item :label="'电话'" :prop="'people.' + index + '.tel'" :rules="{ required: true, message: '请输入电话', trigger: 'blur' }">
                  <el-input v-model="person.tel" placeholder="请输入电话"></el-input>
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item :label="'身份证'" :prop="'people.' + index + '.idCard'" :rules="{ required: true, message: '请输入身份证', trigger: 'blur' }">
                  <el-input v-model="person.idCard" placeholder="请输入身份证"></el-input>
                </el-form-item>
              </el-col>
            </el-row>
            
            <el-divider v-if="index < bookingForm.people.length - 1"></el-divider>
          </div>
          
          <div class="add-traveler">
            <el-button 
              type="primary" 
              plain 
              icon="el-icon-plus" 
              @click="addTraveler" 
              :disabled="bookingForm.people.length >= bookingForm.num">
              添加出行人
            </el-button>
          </div>
        </div>
        
        <div v-if="activeStep === 2" class="order-confirm">
          <el-descriptions title="订单信息" :column="1" border>
            <el-descriptions-item label="线路名称">{{info.name}}</el-descriptions-item>
            <el-descriptions-item label="出行时间">{{formatDate(bookingForm.travelTime)}}</el-descriptions-item>
            <el-descriptions-item label="出行人数">{{bookingForm.num}}人</el-descriptions-item>
            <el-descriptions-item label="总价">
              <span class="total-price">¥{{bookingForm.totalPrice}}</span>
            </el-descriptions-item>
          </el-descriptions>
          
          <el-divider content-position="center">出行人信息</el-divider>
          
          <el-table :data="bookingForm.people" style="width: 100%">
            <el-table-column prop="name" label="姓名" width="180"></el-table-column>
            <el-table-column prop="tel" label="电话"></el-table-column>
            <el-table-column prop="idCard" label="身份证"></el-table-column>
          </el-table>
        </div>
        
        <div v-if="activeStep === 3" class="booking-success">
          <div class="success-icon">
            <i class="el-icon-success"></i>
          </div>
          <h2>预订成功!</h2>
          <p>您的旅游线路已预订成功，请尽快完成支付。</p>
          <p>订单详情已发送至您的账户中心，您可以在"我的预定"中查看。</p>
        </div>
      </el-form>
      
      <div slot="footer" class="dialog-footer">
        <el-button @click="prevStep" v-if="activeStep > 1 && activeStep < 3">上一步</el-button>
        <el-button @click="bookingDialogVisible = false" v-if="activeStep === 3">关闭</el-button>
        <el-button @click="bookingDialogVisible = false" v-else>取 消</el-button>
        <el-button type="primary" @click="nextStep" v-if="activeStep === 1">下一步</el-button>
        <el-button type="primary" @click="submitBooking" v-if="activeStep === 2" :loading="submitLoading">提交预订</el-button>
        <el-button type="primary" @click="goToOrders" v-if="activeStep === 3">查看订单</el-button>
      </div>
    </el-dialog>
    
    <bottoms></bottoms>
  </div>
</template>

<script>
  import {getSysLineById, getSysFavor, saveSysFavor, removeSysFavor, saveSysLineOrder} from '../../api/api'
  import { formatDate } from '../../utils/request'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        id: "",
        info: {
          content: "",
          name: "",
          geography: "",
          price: 0,
          duration: "",
          temperature: "",
          attractions: "",
          schedule: "",
          state: 1
        },
        favor: {},
        flag: false,
        bookingDialogVisible: false,
        activeStep: 1,
        submitLoading: false,
        pickerOptions: {
          disabledDate(time) {
            return time.getTime() < Date.now();
          }
        },
        bookingForm: {
          lineId: "",
          travelTime: "",
          num: 1,
          totalPrice: 0,
          people: [
            {
              name: "",
              tel: "",
              idCard: ""
            }
          ]
        },
        bookingRules: {
          travelTime: [
            { required: true, message: '请选择出行时间', trigger: 'change' }
          ],
          num: [
            { required: true, message: '请选择出行人数', trigger: 'blur' }
          ]
        }
      }
    },
    components: {
      headers,
      bottoms
    },
    computed: {
      formatAttractions() {
        if (!this.info.attractions) return [];
        return this.info.attractions.split(',').map(item => item.trim());
      }
    },
    methods: {
      formatDate,
      removeSysFavor(id) {
        removeSysFavor({ids: this.favor.id}).then(res => {
          if (res.code == 1000) {
            this.$message.success('取消收藏成功');
            this.getSysFavor()
          }
        })
      },
      saveSysFavor() {
        var param = {
          lineId: this.id
        }
        saveSysFavor(param).then(res => {
          if (res.code == 1000) {
            this.$message({
                message: '收藏成功',
                type: 'success'
            });
            this.getSysFavor()
          }
        })
      },
      getSysLineById() {
        this.$set(this, 'info', {
          content: "",
          name: "",
          geography: "",
          price: 0,
          duration: "",
          temperature: "",
          attractions: "",
          schedule: "",
          state: 1
        });
        
        getSysLineById({id: this.id}).then(res => {
          if (res.code == 1000) {
            this.info = res.data
            this.calculateTotal()
          } else {
            this.$message.error('获取线路详情失败');
          }
        }).catch(err => {
          console.error('获取线路详情异常:', err);
          this.$message.error('网络异常，请稍后再试');
        });
      },
      getSysFavor() {
        getSysFavor({id:this.id}).then(res => {
          if (res.code == 1000) {
            this.favor = res.data
            this.flag = true
          } else {
            this.flag = false
          }
        })
      },
      openBookingDialog() {
        // 确保在操作前重新从localStorage加载用户状态
        this.$store.dispatch('loadUserInfo')
        
        // 添加直接从localStorage读取的备选方案
        const userInfo = window.localStorage.getItem('user_info')
        const isUserLoggedIn = this.$store.getters.isLoggedIn || !!userInfo
        
        if (!isUserLoggedIn) {
          this.$message.warning('请先登录后再进行预订');
          this.$router.push('/login');
          return;
        }
        
        this.bookingForm.lineId = this.id;
        this.bookingForm.totalPrice = this.info.price * this.bookingForm.num;
        this.activeStep = 1;
        this.bookingDialogVisible = true;
      },
      calculateTotal() {
        if (this.info.price) {
          this.bookingForm.totalPrice = this.info.price * this.bookingForm.num;
        }
      },
      addTraveler() {
        if (this.bookingForm.people.length < this.bookingForm.num) {
          this.bookingForm.people.push({
            name: "",
            tel: "",
            idCard: ""
          });
        }
      },
      removeTraveler(index) {
        this.bookingForm.people.splice(index, 1);
      },
      nextStep() {
        this.$refs.bookingForm.validate((valid) => {
          if (valid) {
            if (this.bookingForm.people.length === 0) {
              this.$message.warning('请至少添加一位出行人');
              return;
            }
            
            if (this.bookingForm.people.length !== this.bookingForm.num) {
              this.$message.warning(`请添加${this.bookingForm.num}位出行人信息`);
              return;
            }
            
            this.activeStep++;
          }
        });
      },
      prevStep() {
        this.activeStep--;
      },
      goToOrders() {
        this.bookingDialogVisible = false;
        this.$router.push('/center/lineOrders');
      },
      submitBooking() {
        this.submitLoading = true;
        
        // 使用导入的日期格式化函数
        const bookingData = {
          lineId: this.bookingForm.lineId,
          travelTime: formatDate(this.bookingForm.travelTime),
          num: this.bookingForm.num,
          people: JSON.stringify(this.bookingForm.people),
          userId: this.$store.state.user.id
        };
        
        console.log('提交订单数据:', bookingData);
        
        saveSysLineOrder(bookingData).then(res => {
          this.submitLoading = false;
          console.log('订单提交响应:', res);
          
          if (res.code == 1000) {
            this.$message.success('预订成功，请尽快完成支付');
            this.activeStep = 3;
            // 保存成功后查看一下保存的订单
            console.log('保存的订单数据:', res.data);
          } else {
            this.$message.error(res.message || '预订失败');
            console.error('预订失败:', res.message);
          }
        }).catch(error => {
          this.submitLoading = false;
          console.error('提交订单异常:', error);
          this.$message.error('提交订单失败，请稍后再试');
        });
      }
    },
    created() {
     
    },
    mounted() {
      this.id = this.$route.query.id
      this.getSysFavor()
      this.getSysLineById()
    }
 }
</script>

<style>
/* 全局样式覆盖，确保没有滚动条 */
.line-detail-page ::-webkit-scrollbar {
  display: none !important;
  width: 0 !important;
  height: 0 !important;
  background: transparent !important;
}

.line-detail-page * {
  scrollbar-width: none !important; /* Firefox */
  -ms-overflow-style: none !important; /* IE and Edge */
}
</style>

<style scoped>
/* 基础样式 */
.line-detail-page {
  width: 100%;
  background-color: #f5f7fa;
  font-family: 'Helvetica Neue', Helvetica, 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', '微软雅黑', Arial, sans-serif;
  color: #303133;
}

/* 轮播图区域样式改进 */
.carousel-section {
  width: 100%;
  margin-top: 30px;
  position: relative;
  background-color: #f5f7fa;
  padding: 30px 0;
  overflow: hidden;
}

.carousel-wrap {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.carousel-container {
  width: 100%;
  position: relative;
  height: 500px;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 5px 25px rgba(0, 0, 0, 0.15);
}

.main-carousel {
  width: 100%;
  height: 100%;
}

/* 解决滚动条问题 */
::v-deep .el-carousel, 
::v-deep .el-carousel__container {
  height: 100%;
  overflow: hidden !important;
}

::v-deep .el-carousel__item {
  height: 100%;
  overflow: hidden !important;
}

.carousel-img-wrapper {
  width: 100%;
  height: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
  overflow: hidden;
}

.carousel-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.carousel-overlay {
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  background: linear-gradient(to top, rgba(0,0,0,0.9) 0%, rgba(0,0,0,0.6) 30%, rgba(0,0,0,0.3) 60%, rgba(0,0,0,0) 100%);
  padding: 100px 20px 40px;
  color: white;
}

.overlay-content {
  max-width: 1200px;
  margin: 0 auto;
}

.line-title {
  font-size: 40px;
  margin: 0 0 15px;
  text-shadow: 2px 2px 4px rgba(0,0,0,0.9);
  letter-spacing: 1px;
}

.line-rating {
  display: flex;
  align-items: center;
  margin-top: 10px;
}

.line-rating i {
  color: #FFCC00;
  margin-right: 3px;
  font-size: 20px;
  text-shadow: 1px 1px 2px rgba(0,0,0,0.7);
}

.rating-text {
  margin-left: 8px;
  font-size: 18px;
  font-weight: 500;
}

/* 信息栏的位置调整 */
.info-bar {
  background-color: #fff;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  padding: 20px 0;
  margin: 0 auto 40px;
  border-radius: 12px;
  max-width: 1160px;
}

.info-bar-container {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  justify-content: space-around;
  flex-wrap: wrap;
}

.info-item {
  display: flex;
  align-items: center;
  padding: 0 25px;
  margin: 5px 0;
  border-right: 1px solid #EBEEF5;
}

.info-item:last-child {
  border-right: none;
}

.info-item i {
  font-size: 26px;
  color: #409EFF;
  margin-right: 12px;
}

.info-item span {
  font-size: 15px;
  color: #606266;
}

.info-item.highlight i {
  color: #f56c6c;
}

.info-item.highlight span {
  color: #f56c6c;
  font-size: 20px;
  font-weight: bold;
}

/* 内容容器调整 */
.content-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px 50px;
}

.main-content {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  padding: 35px;
  position: relative;
  z-index: 10;
}

.line-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.line-name {
  font-size: 24px;
  margin: 0;
  color: #303133;
}

.content-layout {
  display: grid;
  grid-template-columns: 1fr 330px;
  gap: 40px;
}

/* 响应式设计调整 */
@media (max-width: 992px) {
  .carousel-container {
    height: 450px;
  }
  
  .main-carousel {
    height: 450px;
  }
  
  .line-title {
    font-size: 32px;
  }
  
  .content-layout {
    grid-template-columns: 1fr;
    gap: 30px;
  }
  
  .right-content {
    order: -1;
  }
  
  .booking-card {
    position: static;
    margin-bottom: 30px;
  }
  
  .main-content {
    padding: 25px;
  }
}

@media (max-width: 768px) {
  .carousel-container {
    height: 350px;
  }
  
  .carousel-section {
    padding: 15px 0;
  }
  
  .main-carousel {
    height: 350px;
  }
  
  .line-title {
    font-size: 28px;
  }
  
  .line-rating i {
    font-size: 16px;
  }
  
  .rating-text {
    font-size: 14px;
  }
  
  .carousel-overlay {
    padding: 70px 20px 30px;
  }
  
  .carousel-wrap {
    padding: 0 10px;
  }
  
  .info-bar {
    margin-top: -10px;
    border-radius: 0;
    max-width: 100%;
  }
  
  .info-bar-container {
    flex-direction: column;
    align-items: flex-start;
    padding: 0 20px;
  }
  
  .info-item {
    border-right: none;
    border-bottom: 1px solid #EBEEF5;
    padding: 10px 0;
    width: 100%;
  }
  
  .info-item:last-child {
    border-bottom: none;
  }
  
  .main-content {
    border-radius: 0;
    padding: 20px;
  }
  
  .section-title {
    font-size: 20px;
    margin-bottom: 20px;
  }
  
  .left-content {
    gap: 25px;
  }
}

@media (max-width: 576px) {
  .carousel-container {
    height: 300px;
    border-radius: 8px;
  }
  
  .carousel-section {
    padding: 10px 0;
  }
  
  .main-carousel {
    height: 300px;
  }
  
  .line-title {
    font-size: 22px;
  }
  
  .booking-card >>> .el-card__body {
    padding: 15px;
  }
  
  .price-value {
    font-size: 28px;
  }
  
  .booking-button {
    padding: 12px 0;
    font-size: 16px;
  }
  
  .booking-features {
    margin-bottom: 15px;
  }
}

/* 左侧内容样式 */
.left-content {
  display: flex;
  flex-direction: column;
  gap: 35px;
}

.section-title {
  font-size: 22px;
  font-weight: 600;
  margin-bottom: 25px;
  color: #303133;
  border-bottom: 1px solid #EBEEF5;
  padding-bottom: 15px;
  display: flex;
  align-items: center;
}

.section-title i {
  margin-right: 10px;
  font-size: 24px;
  color: #409EFF;
}

/* 线路概览样式 */
.overview-grid {
  margin-bottom: 20px;
}

.overview-item {
  display: flex;
  align-items: center;
  margin-bottom: 15px;
}

.overview-item i {
  font-size: 24px;
  margin-right: 10px;
  color: #409EFF;
}

.overview-info {
  flex: 1;
}

.overview-label {
  font-size: 14px;
  color: #909399;
  margin-bottom: 5px;
}

.overview-value {
  font-size: 16px;
  color: #303133;
  font-weight: 500;
}

/* 景点标签样式 */
.attractions-content {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.attraction-tag {
  margin: 0;
  padding: 0 18px;
  border-radius: 30px;
  font-size: 14px;
  transition: all 0.3s ease;
  height: 32px;
  line-height: 32px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

/* 覆盖Element UI标签的默认样式 */
.attraction-tag >>> span {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 100%;
}

.attraction-tag:hover {
  transform: translateY(-3px);
  box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
}

/* 行程安排样式 */
.schedule-content {
  background-color: #f9fafc;
  padding: 20px 25px;
  border-radius: 8px;
  line-height: 1.8;
  border-left: 4px solid #409EFF;
  color: #5a5a5a;
  font-size: 15px;
}

/* 线路详情样式 */
.detail-content {
  line-height: 1.8;
  color: #5a5a5a;
  font-size: 15px;
}

.detail-content >>> img {
  max-width: 100%;
  border-radius: 8px;
  margin: 18px 0;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.detail-content >>> p {
  margin-bottom: 18px;
}

/* 右侧预订卡片样式 */
.booking-card {
  position: sticky;
  top: 30px;
  border-radius: 12px !important;
  overflow: hidden;
  transition: all 0.3s ease;
}

.booking-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1) !important;
}

.booking-card >>> .el-card__body {
  padding: 25px;
}

.booking-price {
  display: flex;
  align-items: baseline;
  margin-bottom: 20px;
}

.price-label {
  font-size: 16px;
  color: #606266;
  margin-right: 10px;
}

.price-value {
  font-size: 36px;
  font-weight: bold;
  color: #f56c6c;
  letter-spacing: -1px;
}

.price-unit {
  font-size: 16px;
  color: #909399;
  margin-left: 5px;
}

.booking-features {
  display: flex;
  flex-direction: column;
  margin-bottom: 25px;
}

.feature-item {
  display: flex;
  align-items: center;
  margin-bottom: 15px;
  color: #606266;
}

.feature-item i {
  color: #67C23A;
  margin-right: 10px;
  font-size: 18px;
}

.booking-button {
  width: 100%;
  margin-bottom: 20px;
  padding: 15px 0;
  font-size: 18px;
  border-radius: 8px;
  font-weight: 500;
  letter-spacing: 1px;
  transition: all 0.3s ease;
}

.booking-button:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 8px 15px rgba(64, 158, 255, 0.3);
}

.booking-notice {
  font-size: 13px;
  color: #909399;
  line-height: 1.6;
  display: flex;
  align-items: flex-start;
  background-color: #fdf6ec;
  padding: 12px 15px;
  border-radius: 8px;
}

.booking-notice i {
  margin-right: 8px;
  margin-top: 3px;
  color: #E6A23C;
  font-size: 16px;
}

/* Element UI 组件样式重写 */
::v-deep .el-carousel,
::v-deep .el-carousel__container {
  height: 100%;
  overflow: hidden !important;
}

::v-deep .el-carousel__item {
  height: 100%;
  overflow: hidden !important;
}

/* 解决滚动条问题 */
::v-deep .el-loading-mask {
  overflow: hidden !important;
}

/* 确保没有滚动条 */
::v-deep .el-carousel-indicator {
  overflow: hidden !important;
}

::v-deep .el-carousel__indicators {
  z-index: 10;
}

::v-deep .el-carousel__arrow {
  background-color: rgba(31, 45, 61, 0.5);
  border-radius: 50%;
  width: 44px;
  height: 44px;
  font-size: 22px;
  transition: all 0.3s ease;
}

::v-deep .el-carousel__arrow:hover {
  background-color: rgba(31, 45, 61, 0.8);
  transform: scale(1.1);
}

::v-deep .el-carousel__arrow--left {
  left: 20px;
}

::v-deep .el-carousel__arrow--right {
  right: 20px;
}

::v-deep .el-carousel__button {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background-color: rgba(255, 255, 255, 0.6);
}

::v-deep .el-carousel__indicator.is-active .el-carousel__button {
  background-color: #fff;
}

/* 预订对话框样式 */
.booking-dialog >>> .el-dialog {
  border-radius: 12px;
  overflow: hidden;
}

.booking-dialog >>> .el-dialog__header {
  padding: 20px 25px;
  background-color: #f5f7fa;
  border-bottom: 1px solid #EBEEF5;
}

.booking-dialog >>> .el-dialog__title {
  font-weight: 600;
  font-size: 18px;
  color: #303133;
}

.booking-dialog >>> .el-dialog__body {
  padding: 30px;
}

.booking-dialog >>> .el-dialog__footer {
  border-top: 1px solid #EBEEF5;
  padding: 15px 25px;
}

.booking-steps {
  margin-bottom: 35px;
}

.booking-form {
  margin-top: 20px;
}

.traveler-info {
  background-color: #f9fafc;
  padding: 25px;
  border-radius: 8px;
  margin-bottom: 25px;
  border-left: 4px solid #409EFF;
}

.traveler-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.traveler-header h3 {
  margin: 0;
  font-size: 18px;
  color: #409EFF;
}

.add-traveler {
  margin-top: 25px;
  text-align: center;
}

.order-confirm {
  margin-top: 20px;
}

.booking-success {
  text-align: center;
  padding: 40px 0;
}

.success-icon {
  font-size: 80px;
  color: #67C23A;
  margin-bottom: 25px;
}

.booking-success h2 {
  font-size: 28px;
  color: #67C23A;
  margin-bottom: 20px;
}

.booking-success p {
  font-size: 16px;
  color: #606266;
  margin-bottom: 12px;
  line-height: 1.6;
  max-width: 500px;
  margin-left: auto;
  margin-right: auto;
}

.total-price {
  color: #f56c6c;
  font-size: 22px;
  font-weight: bold;
}

/* 预订确认页面的表格样式 */
.order-confirm {
  margin-top: 20px;
}

.order-confirm >>> .el-descriptions {
  margin-bottom: 25px;
}

.order-confirm >>> .el-descriptions__title {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 15px;
}

.order-confirm >>> .el-descriptions__label {
  font-weight: 500;
  color: #606266;
}

.order-confirm >>> .el-descriptions__content {
  color: #303133;
}

.order-confirm >>> .el-table {
  margin-top: 20px;
  border-radius: 8px;
  overflow: hidden;
}

.order-confirm >>> .el-table th {
  background-color: #f5f7fa;
  color: #606266;
  font-weight: 600;
}

.order-confirm >>> .el-table td, .order-confirm >>> .el-table th {
  padding: 12px 0;
  }
</style>