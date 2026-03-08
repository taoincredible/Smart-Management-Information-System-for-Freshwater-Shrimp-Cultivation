// The Vue build version to load with the `import` command
// (runtime-only or standalone) has been set in webpack.base.conf with an alias.
import Vue from 'vue'
import App from './App'
import router from './router'
import ElementUI from 'element-ui';
import 'element-ui/lib/theme-chalk/index.css';
import axios from 'axios'
import store from './store';
// 引入echarts
import * as echarts from 'echarts';
import PDF from 'vue-pdf';


Vue.prototype.$eventBus = new Vue()
Vue.component('pdf', PDF);
Vue.prototype.$echarts = echarts
Vue.use(ElementUI,{size:'small'})
Vue.prototype.$axios = axios
// 将地址设为全局
Vue.prototype.$httpUrl='http://localhost:8081'

Vue.config.productionTip = false

/* eslint-disable no-new */
new Vue({
  el: '#app',
  router,
  store,
  components: { App },
  template: '<App/>'
})
