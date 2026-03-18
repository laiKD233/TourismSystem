<template>
  <div class="container">
    <div class="login-card">
      <div class="login-content">
        <div class="login-title">旅游推荐管理系统</div>
        <el-form :model="loginForm" :rules="rules" ref="loginForm">
          <el-form-item prop="loginAccount">
            <el-input prefix-icon="el-icon-user" v-model="loginAccount" placeholder="请输入登录账号"></el-input>
          </el-form-item>
          <el-form-item prop="password">
            <el-input prefix-icon="el-icon-lock" type="password" v-model="password" placeholder="请输入用户密码"></el-input>
          </el-form-item>

          <el-form-item>
            <el-button class="login-btn" type="primary" @click="login">登 录</el-button>
          </el-form-item>
        </el-form>
      </div>
    </div>
  </div>
</template>

<script>
  import {login,getUser} from '../../../api/api'
  export default {
    data() {
      return{
        loginAccount: '',
        password: '',
        loginForm: {
          loginAccount: '',
          password: ''
        },
        rules: {
          loginAccount: [
            { required: true, message: '请输入登录账号', trigger: 'blur' }
          ],
          password: [
            { required: true, message: '请输入密码', trigger: 'blur' }
          ]
        }
      }
    },
    methods: {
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
                clientType: "admin"
            }
            login(params).then(res => {
                if(res.code == 1000) {
                    this.$message({
                        message: '登陆成功',
                        type: 'success'
                    });
                    var that = this
                    var token = res.data.token
                    this.$store.commit('user/setToken', token)
                    this.getUserInfo()
                    setTimeout(function() {
                        that.$router.push("/index")
                    },500)
                } else {
                    this.$message.error(res.message);
                }
            })
        },
        getUserInfo() {
            getUser().then(res => {
                if(res.code == 1000) {
                    this.$store.commit('user/setUser', JSON.stringify(res.data))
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
        }
    }
 }
</script>

<style scoped>
.container {
  height: 100vh;
  overflow: hidden;
  background-image: url("../../../assets/image/2.png");
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #666;
}

.login-card {
  width: 450px;
  background-color: rgba(255, 255, 255, 0.95);
  border-radius: 8px;
  box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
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

.login-btn {
  width: 100%;
  padding: 12px 0;
  font-size: 16px;
  background-color: #409EFF;
  border-color: #409EFF;
}

.login-btn:hover {
  background-color: #337ecc;
  border-color: #337ecc;
}

/* 修改ElementUI默认样式 */
/deep/ .el-input__inner {
  height: 45px;
  line-height: 45px;
  border-radius: 4px;
}

/deep/ .el-input__icon {
  line-height: 45px;
  font-size: 18px;
}

/deep/ .el-button {
  border-radius: 4px;
}
</style>
