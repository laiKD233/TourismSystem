<template>
  <div class="hotel-detail">
    <headers></headers>
    
    <!-- 酒店图片轮播区域 -->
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
        <!-- 左侧酒店信息 -->
        <div class="detail-info-card">
          <div class="detail-header">
            <h2 class="detail-name">{{ info.name }}</h2>

          </div>
          
          <div class="detail-meta">
            <div class="meta-item">
              <i class="el-icon-map-location"></i>
              <span>地址：{{ info.address }}</span>
            </div>
            <div class="meta-item">
              <i class="el-icon-star-on"></i>
              <span>舒适度：★★★★★</span>
            </div>
          </div>
          
          <div class="detail-description">
            <p>{{ info.introduce }}</p>
          </div>
          
          <div class="detail-action">
            <el-button type="primary" size="medium" icon="el-icon-s-home" @click="toOrder">立即预定</el-button>
          </div>
        </div>
        
        <!-- 右侧房型列表 -->
        <div class="detail-content-card">
          <div class="content-section">
            <h3 class="section-title"><i class="el-icon-s-home"></i> 可预订房型</h3>
            <div class="room-list">
              <div class="room-item" v-for="(item, index) in hotel" :key="index">
                <div class="room-info">
                  <h4 class="room-name">{{ item.name }}</h4>
                  <div class="room-meta">
                    <span class="room-availability">
                      <i class="el-icon-tickets"></i> 剩余: {{ item.num }} 间
                    </span>
                    <span class="room-price">
                      <i class="el-icon-money"></i> ¥{{ item.price }}/晚
                    </span>
                  </div>
                </div>
                <div class="room-action">
                  <el-button 
                    type="primary" 
                    size="small" 
                    plain
                    @click="selectRoom(item.id)">
                    选择此房型
                  </el-button>
                </div>
              </div>
              
              <div v-if="hotel.length === 0" class="empty-rooms">
                <i class="el-icon-house"></i>
                <p>暂无可预订房型</p>
              </div>
            </div>
          </div>
          
          <div class="content-section">
            <h3 class="section-title"><i class="el-icon-info"></i> 酒店设施</h3>
            <div class="section-content">
              <div class="facility-list">
                <div class="facility-item"><i class="el-icon-s-platform"></i> 前台服务</div>
                <div class="facility-item"><i class="el-icon-s-cooperation"></i> 行李寄存</div>
                <div class="facility-item"><i class="el-icon-s-finance"></i> 收费停车场</div>
                <div class="facility-item"><i class="el-icon-dish"></i> 餐厅</div>
                <div class="facility-item"><i class="el-icon-coffee-cup"></i> 咖啡厅</div>
                <div class="facility-item"><i class="el-icon-s-promotion"></i> 免费WiFi</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 预订对话框 -->
    <el-dialog
      title="预订酒店"
      :visible.sync="dialogVisible"
      width="500px"
      custom-class="booking-dialog">
      <div class="booking-form">
        <div class="form-group">
          <label class="form-label">预订日期</label>
          <el-date-picker
            v-model="date1"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="选择预订日期"
            style="width: 100%">
          </el-date-picker>
        </div>
        
        <div class="form-group">
          <label class="form-label">房型选择</label>
          <div class="room-selection">
            <el-radio-group v-model="radio1" size="medium">
              <el-radio 
                v-for="(item, index) in hotel" 
                :key="index" 
                :label="item.id" 
                class="room-radio">
                <div class="room-radio-content">
                  <div class="room-radio-name">{{ item.name }}</div>
                  <div class="room-radio-meta">
                    <span>剩余: {{ item.num }}间</span>
                    <span class="room-radio-price">¥{{ item.price }}/晚</span>
                  </div>
                </div>
              </el-radio>
            </el-radio-group>
          </div>
        </div>
        
        <div class="form-group">
          <label class="form-label">预订数量</label>
          <el-input-number 
            v-model="num" 
            :min="1" 
            :max="5"
            size="medium"
            controls-position="right"
            style="width: 100%">
          </el-input-number>
        </div>
        
        <div class="form-group">
          <label class="form-label">入住人信息</label>
          <div class="guest-info">
            <el-input 
              v-model="people.name" 
              placeholder="姓名" 
              prefix-icon="el-icon-user"
              clearable>
            </el-input>
            <el-input 
              v-model="people.tel" 
              placeholder="电话" 
              prefix-icon="el-icon-phone"
              clearable>
            </el-input>
            <el-input 
              v-model="people.idCard" 
              placeholder="身份证号" 
              prefix-icon="el-icon-document"
              clearable>
            </el-input>
          </div>
        </div>
      </div>
      
      <span slot="footer" class="dialog-footer">
        <el-button @click="closeOrder">取 消</el-button>
        <el-button type="primary" @click="saveOrder">确认预订</el-button>
      </span>
    </el-dialog>
    
    <bottoms></bottoms>
  </div>
</template>

<script>
  import {getSysHotelById, getSysHotelItemList, saveSysHotelOrder} from '../../api/api'
  import headers from '@/components/header'
  import bottoms from '@/components/bottom'
  export default {
    data() {
      return{
        id: "",
        dialogVisible: false,
        content: "",
        date1: "",
        num: 1,
        people: {
            name: "",
            tel: "",
            idCard: ""
        },
        info: {},
        hotel: [],
        radio1: ""
      }
    },
    components: {
      headers,
      bottoms
    },
    methods: {
      getSysHotelItemList() {
        getSysHotelItemList({id:this.id}).then(res => {
          if (res.code == 1000) {
            this.hotel = res.data || [];
          } else {
            this.$message.error('获取房型信息失败，请稍后再试');
          }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        });
      },
      selectRoom(roomId) {
        this.radio1 = roomId;
        this.toOrder();
      },
      closeOrder() {
        this.date1 = "";
        this.num = 1;
        this.radio1 = '';
        this.people = {
          name: "",
          tel: "",
          idCard: ""
        };
        this.dialogVisible = false;
      },
      saveOrder() {
        if (!this.date1) {
          this.$message({
            message: '请选择预订日期',
            type: 'warning'
          });
          return;
        }
        if (!this.people.name) {
          this.$message({
            message: '请完善预订人姓名',
            type: 'warning'
          });
          return;
        }
        if (!this.people.tel) {
          this.$message({
            message: '请完善预订人联系方式',
            type: 'warning'
          });
          return;
        }
        if (!this.people.idCard) {
          this.$message({
            message: '请完善预订人证件号',
            type: 'warning'
          });
          return;
        }
        if (!this.radio1) {
          this.$message({
            message: '请选择房型',
            type: 'warning'
          });
          return;
        }
        
        this.$message({
          message: '提交预订中...',
          type: 'info',
          duration: 1000
        });
        
        var param = {
          hotelId: this.id,
          num: this.num,
          itemId: this.radio1,
          time: this.date1,
          people: JSON.stringify(this.people)
        };
        
        saveSysHotelOrder(param).then(res => {
          if (res.code == 1000) {
            this.$message({
              message: '预订成功，请等待确认',
              type: 'success'
            });
            this.closeOrder();
          } else {
            this.$message({
              message: res.message || '预订失败，请稍后再试',
              type: 'warning'
            });
          }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        });
      },
      getSysHotelById() {
        getSysHotelById({id:this.id}).then(res => {
          if (res.code == 1000) {
            this.info = res.data || {};
          } else {
            this.$message.error('获取酒店信息失败，请稍后再试');
          }
        }).catch(() => {
          this.$message.error('网络异常，请稍后再试');
        });
      },
      toOrder() {
        this.dialogVisible = true;
      }
    },
    mounted() {
      this.id = this.$route.query.id;
      if (!this.id) {
        this.$message.error('酒店ID不存在，即将返回酒店列表');
        setTimeout(() => {
          this.$router.push('/hotel');
        }, 2000);
        return;
      }
      
      this.getSysHotelById();
      this.getSysHotelItemList();
    }
  }
</script>

<style scoped>
/* 主容器样式 */
.hotel-detail {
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
.detail-content-card {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

/* 酒店信息区域 */
.detail-header {
  padding: 20px;
  border-bottom: 1px solid #ebeef5;
}

.detail-name {
  font-size: 24px;
  margin: 0 0 15px;
  color: #303133;
}

.detail-location {
  display: flex;
  align-items: center;
  font-size: 14px;
  color: #606266;
}

.detail-location i {
  margin-right: 5px;
  color: #409EFF;
}

.detail-meta {
  padding: 15px 20px;
  border-bottom: 1px solid #ebeef5;
  display: flex;
  flex-direction: column;
}

.meta-item {
  display: flex;
  align-items: center;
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
  min-height: 200px;
}

.detail-action {
  padding: 20px;
  text-align: center;
}

/* 房型列表区域 */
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

.room-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.room-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  border: 1px solid #ebeef5;
  border-radius: 4px;
  transition: all 0.3s;
}

.room-item:hover {
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  transform: translateY(-2px);
}

.room-name {
  font-size: 16px;
  margin: 0 0 8px;
  color: #303133;
}

.room-meta {
  display: flex;
  gap: 15px;
  font-size: 14px;
  color: #606266;
}

.room-availability i,
.room-price i {
  color: #409EFF;
  margin-right: 5px;
}

.room-price {
  font-weight: 500;
  color: #f56c6c;
}

.empty-rooms {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 0;
  color: #909399;
}

.empty-rooms i {
  font-size: 48px;
  margin-bottom: 15px;
}

/* 酒店设施 */
.facility-list {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 15px;
}

.facility-item {
  display: flex;
  align-items: center;
  font-size: 14px;
  color: #606266;
}

.facility-item i {
  margin-right: 8px;
  color: #409EFF;
}

/* 预订对话框样式 */
.booking-dialog /deep/ .el-dialog__body {
  padding: 20px 30px;
}

.booking-form {
  max-height: 60vh;
  overflow-y: auto;
}

.form-group {
  margin-bottom: 25px;
}

.form-label {
  display: block;
  margin-bottom: 10px;
  font-weight: 500;
  color: #303133;
  font-size: 15px;
}

.room-selection {
  margin-top: 10px;
  border: 1px solid #EBEEF5;
  border-radius: 4px;
  padding: 5px;
  max-height: 200px;
  overflow-y: auto;
}

.room-radio {
  display: block;
  margin-bottom: 10px;
  width: 100%;
  padding: 10px;
  border-radius: 4px;
  border: 1px solid #EBEEF5;
  transition: all 0.3s;
}

.room-radio:last-child {
  margin-bottom: 0;
}

.room-radio:hover {
  background-color: #f5f7fa;
}

.room-radio /deep/ .el-radio__input {
  vertical-align: top;
  margin-top: 8px;
}

.room-radio /deep/ .el-radio__label {
  padding: 0 0 0 10px;
  width: calc(100% - 24px);
}

.room-radio-content {
  padding: 0;
}

.room-radio-name {
  font-weight: 500;
  margin-bottom: 8px;
  color: #303133;
  font-size: 15px;
}

.room-radio-meta {
  display: flex;
  justify-content: space-between;
  font-size: 14px;
  color: #606266;
}

.room-radio-price {
  color: #f56c6c;
  font-weight: 500;
}

.guest-info {
  display: grid;
  grid-template-columns: 1fr;
  gap: 15px;
}

/* 输入框样式优化 */
/deep/ .el-input__inner {
  padding-left: 35px;
  height: 40px;
}

/deep/ .el-input__prefix {
  left: 10px;
}

/deep/ .el-input-number__decrease, 
/deep/ .el-input-number__increase {
  height: 40px;
  width: 40px;
  line-height: 40px;
}

/deep/ .el-input-number.is-controls-right .el-input__inner {
  padding-left: 15px;
  padding-right: 50px;
}

/* 对话框标题和按钮样式 */
/deep/ .el-dialog__header {
  padding: 20px 30px;
  border-bottom: 1px solid #EBEEF5;
}

/deep/ .el-dialog__title {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
}

/deep/ .el-dialog__headerbtn {
  top: 20px;
  right: 20px;
}

/deep/ .el-dialog__footer {
  padding: 15px 30px;
  border-top: 1px solid #EBEEF5;
}

/* 自定义对话框样式 */
/deep/ .booking-dialog .el-dialog {
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

@media screen and (max-width: 576px) {
  .booking-dialog /deep/ .el-dialog {
    width: 90% !important;
    margin-top: 10vh !important;
  }
  
  .booking-dialog /deep/ .el-dialog__body {
    padding: 15px 20px;
  }
  
  .form-group {
    margin-bottom: 20px;
  }
}
</style>