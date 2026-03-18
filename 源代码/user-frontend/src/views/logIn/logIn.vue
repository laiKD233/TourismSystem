<template>
  <div class="container">
    <div class="login-card">
      <div class="login-content">
        <div class="login-title">旅游信息推荐系统</div>
        <el-form :model="loginForm" :rules="rules" ref="loginForm">
          <el-form-item prop="loginAccount">
            <el-input prefix-icon="el-icon-user" v-model="loginAccount" placeholder="请输入登录账号"></el-input>
          </el-form-item>
          <el-form-item prop="password">
            <el-input prefix-icon="el-icon-lock" type="password" v-model="password" placeholder="请输入用户密码"></el-input>
          </el-form-item>

          <div class="button-group">
            <el-button class="login-btn" type="primary" @click="login">登 录</el-button>
            <el-button class="register-btn" type="success" @click="toRegister">注 册</el-button>
          </div>
        </el-form>
      </div>
    </div>

    <el-dialog title="注册" :visible.sync="dialogVisible" width="30%" :before-close="handleClose">
      <div class="register-form">
        <el-form :model="registerForm" :rules="registerRules" ref="registerForm">
          <el-form-item prop="loginAccount">
            <el-input prefix-icon="el-icon-user" v-model="loginAccount" placeholder="请输入登录账号"></el-input>
          </el-form-item>
          <el-form-item prop="password">
            <el-input prefix-icon="el-icon-lock" type="password" v-model="password" placeholder="请输入用户密码"></el-input>
          </el-form-item>
          <el-form-item prop="userName">
            <el-input prefix-icon="el-icon-s-custom" v-model="userName" placeholder="请输入用户名"></el-input>
          </el-form-item>
          <el-form-item prop="email">
            <el-input prefix-icon="el-icon-message" v-model="email" placeholder="请输入邮箱"></el-input>
          </el-form-item>
          <el-form-item prop="tel">
            <el-input prefix-icon="el-icon-mobile-phone" v-model="tel" placeholder="请输入联系电话"></el-input>
          </el-form-item>
        </el-form>
      </div>
      <span slot="footer" class="dialog-footer">
        <el-button @click="dialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="saveUser">提 交</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import {login, getUser, saveUser} from '../../api/api'
  export default {
    data() {
      return{
        loginAccount: "",
        password: "",
        userName: "",
        type: "1",
        email: "",
        tel: "",
        dialogVisible: false,
        loginForm: {
          loginAccount: "",
          password: ""
        },
        registerForm: {
          loginAccount: "",
          password: "",
          userName: "",
          email: "",
          tel: ""
        },
        rules: {
          loginAccount: [
            { required: true, message: '请输入登录账号', trigger: 'blur' }
          ],
          password: [
            { required: true, message: '请输入密码', trigger: 'blur' }
          ]
        },

      }
    },
    methods: {
      handleClose(done) {
        this.$confirm('确认关闭？')
            .then(_ => {
              done();
            })
            .catch(_ => {});
      },
      toLogin() {
        this.dialogVisible=false;
      },
      saveUser() {
        this.$refs.registerForm.validate((valid) => {
          if (valid) {
            this.submitRegister();
          } else {
            return false;
          }
        });
      },
      
      submitRegister() {
        var param = {
          loginAccount: this.loginAccount,
          password: this.password,
          userName: this.userName,
          email: this.email,
          tel: this.tel,
          userType: 1,
        }
        saveUser(param).then(res => {
          if (res.code == 1000) {
            if (this.type == 2) {
              this.$message({
                message: '正在审核，审核完成后会将结果发送到您的邮箱，请注意查收',
                type: 'success'
              });
            } else {
              this.dialogVisible=false
              this.$message({
                message: '注册成功',
                type: 'success'
              });
            }
            var that = this
            setTimeout(function() {
              that.$router.push("/login")
            },500)
          } else {
            this.$message({
              message: res.message,
              type: 'warning'
            });
          }
        })
      },
      toRegister() {
        this.loginAccount = "";
        this.password = "";
        this.userName = "";
        this.email = "";
        this.tel = "";
        this.dialogVisible = true;
      },
      login() {
        this.$refs.loginForm.validate((valid) => {
          if (valid) {
            this.submitLogin();
          } else {
            return false;
          }
        });
      },
      
      submitLogin() {
        var params = {
          loginAccount: this.loginAccount,
          password: this.password,
          clientType: "user"
        }
        login(params).then(res => {
          if(res.code == 1000) {
            this.$message({
              message: '登录成功',
              type: 'success'
            });
            var that = this
            var token = res.data.token
            window.localStorage.setItem("user_token",token)
            this.getUserInfo()
            setTimeout(function() {
              that.$router.push("/")
            },500)
          } else {
            this.$message.error(res.message);
          }
        })
      },
      getUserInfo() {
        getUser().then(res => {
          if(res.code == 1000) {
            window.localStorage.setItem("user_info",JSON.stringify(res.data))
            // 将用户信息同步到Vuex store
            this.$store.commit('SET_USER', res.data)
          }
        })
      },
    },
    created() {
    },
    mounted() {
      // 在挂载时同步表单数据
      this.loginForm.loginAccount = this.loginAccount;
      this.loginForm.password = this.password;
      
      this.registerForm.loginAccount = this.loginAccount;
      this.registerForm.password = this.password;
      this.registerForm.userName = this.userName;
      this.registerForm.email = this.email;
      this.registerForm.tel = this.tel;
    },
    watch: {
      // 双向绑定loginForm和原始变量
      'loginAccount': function(val) {
        this.loginForm.loginAccount = val;
      },
      'password': function(val) {
        this.loginForm.password = val;
      },
      'loginForm.loginAccount': function(val) {
        this.loginAccount = val;
      },
      'loginForm.password': function(val) {
        this.password = val;
      },
      
      // 双向绑定registerForm和原始变量
      'registerForm.loginAccount': function(val) {
        this.loginAccount = val;
      },
      'registerForm.password': function(val) {
        this.password = val;
      },
      'registerForm.userName': function(val) {
        this.userName = val;
      },
      'registerForm.email': function(val) {
        this.email = val;
      },
      'registerForm.tel': function(val) {
        this.tel = val;
      }
    }
 }
</script>

<style scoped>
.container {
  height: 100vh;
  overflow: hidden;
  background-image: url("../../assets/image/6.png");
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #666;
}

.login-card {
  width: 450px;
  background-color: #ffffff;
  border-radius: 2px;
  overflow: hidden;
}

.login-content {
  padding: 50px;
}

.login-title {
  text-align: center;
  font-size: 30px;
  font-weight: bold;
  margin-bottom: 40px;
  color: #333333;
}

.el-form-item {
  margin-bottom: 30px;
}

.button-group {
  display: flex;
  justify-content: space-between;
  margin-top: 40px;
}

.login-btn, .register-btn {
  width: 48%;
  padding: 12px 0;
  font-size: 16px;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

/* 修改ElementUI默认样式 */
/deep/ .el-input__inner {
  height: 45px;
  line-height: 45px;
  border-radius: 2px;
}

/deep/ .el-input__icon {
  line-height: 45px;
  font-size: 18px;
}

/deep/ .el-button {
  border-radius: 2px;
}

/deep/ .el-dialog {
  border-radius: 2px;
}
</style>
