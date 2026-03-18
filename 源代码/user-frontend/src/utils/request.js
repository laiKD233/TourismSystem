import axios from 'axios'
import store from '@/store'
import { Message, MessageBox } from 'element-ui'  //导入element-ui组件库

// 日期格式化工具
export function formatDate(date, format = 'yyyy-MM-dd HH:mm:ss') {
    if (!date) return '';

    const d = new Date(date);
    const year = d.getFullYear();
    const month = (d.getMonth() + 1).toString().padStart(2, '0');
    const day = d.getDate().toString().padStart(2, '0');
    const hours = d.getHours().toString().padStart(2, '0');
    const minutes = d.getMinutes().toString().padStart(2, '0');
    const seconds = d.getSeconds().toString().padStart(2, '0');

    return format
        .replace('yyyy', year)
        .replace('MM', month)
        .replace('dd', day)
        .replace('HH', hours)
        .replace('mm', minutes)
        .replace('ss', seconds);
}

// 创建axios的对象
const instance = axios.create({
    baseURL: "http://localhost:8080",  //配置固定域名
    timeout: 5000
})

// 请求拦截
// 所有的网络请求都会走这个方法,可以在请求添加自定义内容
instance.interceptors.request.use(
    function (config) {
        if (config.method === 'post') {
            config.data = {
                ...config.data,
                _t: Date.parse(new Date()) / 1000 // 时间戳
            }
        } else if (config.method === 'get') {
            config.params = {
                random: Math.random(), // 随机数
                ...config.params
            }
        }
        // 添加token到请求头
        config.headers.x_access_token = window.localStorage.getItem("user_token") // 请求头添加token值

        // 添加用户ID到请求头，用于个性化推荐
        const userInfo = window.localStorage.getItem("user_info");
        if (userInfo) {
            try {
                const userObj = JSON.parse(userInfo);
                if (userObj && userObj.id) {
                    config.headers.user_id = userObj.id;
                    console.log("请求添加用户ID:", userObj.id);
                }
            } catch (e) {
                console.error("解析用户信息失败", e);
            }
        } else {
            // 未登录用户使用会话ID作为临时用户标识
            config.headers.user_id = "visitor-" + (sessionStorage.getItem("visitor_id") ||
                (sessionStorage.setItem("visitor_id", Date.now()), sessionStorage.getItem("visitor_id")));
        }

        return config
    },
    function (err) {
        return Promise.request(err)
    }
)

// 响应拦截
// 此处可以根据服务器返回的状态码做相应的数据
instance.interceptors.response.use(
    function (response) {
        const res = response
        if (res.status === 1011) {
            MessageBox.alert('系统登陆已过期，请重新登录', '错误', {
                confirmButtonText: '确定',
                type: 'error'
            }).then(() => {
                store.dispatch('logout').then(() => {
                    window.localStorage.removeItem("user_token")
                    window.localStorage.removeItem("user_info")
                    location.reload()
                })
            })
            return Promise.reject('error')
        } else if (res.data.code == 1009) {
            MessageBox.alert('该账号已被锁定', '错误', {
                confirmButtonText: '确定',
                type: 'error'
            }).then(() => {
                store.dispatch('logout').then(() => {
                    window.localStorage.removeItem("user_token")
                    window.localStorage.removeItem("user_info")
                    location.reload()
                })
            })
            return Promise.reject('error')
        } else if (res.status != 200) {
            MessageBox.alert('系统内部错误，请联系管理员维护', '错误', {
                confirmButtonText: '确定',
                type: 'error'
            }).then(() => {
                store.dispatch('logout').then(() => {
                    window.localStorage.removeItem("user_token")
                    window.localStorage.removeItem("user_info")
                    location.reload()
                })
            })
            return Promise.reject('error')
        } else {
            return res.data
        }
    },
    function (err) {
        MessageBox.alert('系统内部错误，请联系管理员维护', '错误', {
            confirmButtonText: '确定',
            type: 'error'
        })
        window.localStorage.removeItem("user_token")
        window.localStorage.removeItem("user_info")
        location.reload()
        return Promise.reject('error')
    }
)

// 封装get和post请求
export function get(url, params) {
    return instance.get(url, { params })
}

export function post(url, data) {
    return instance.post(url, data)
}

// 以表单数据方式提交
export function postForm(url, data) {
    // 将对象转换为URLSearchParams格式
    const formData = new URLSearchParams()
    for (const key in data) {
        if (data.hasOwnProperty(key)) {
            formData.append(key, data[key])
        }
    }

    return instance.post(url, formData, {
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
        }
    })
}

export default instance;