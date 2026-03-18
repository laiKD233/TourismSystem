import Vue from 'vue'
import Vuex from 'vuex'
import { logout } from '@/api/api'

Vue.use(Vuex)

export default new Vuex.Store({
  state: {
    HOST: 'http://localhost:8080',
    user: JSON.parse(window.localStorage.getItem('user_info')) || null
  },
  getters: {
    isLoggedIn: state => !!state.user
  },
  mutations: {
    SET_USER(state, user) {
      state.user = user
      if (user) {
        window.localStorage.setItem('user_info', JSON.stringify(user))
      } else {
        window.localStorage.removeItem('user_info')
      }
    }
  },
  actions: {
    logout({ commit }) {
      return new Promise(resolve => {
        logout().then(res => {
          commit('SET_USER', null)
          window.localStorage.removeItem('user_token')
        })
        resolve()
      })
    },
    // 从localStorage加载用户信息
    loadUserInfo({ commit }) {
      const userInfo = window.localStorage.getItem('user_info')
      if (userInfo) {
        commit('SET_USER', JSON.parse(userInfo))
      }
    }
  },
  modules: {
  }
})
