// store/index.js
import Vue from 'vue';
import Vuex from 'vuex';

Vue.use(Vuex);

const store = new Vuex.Store({
  state: {
    // 状态
    feedaction:0,
    alarmopen: false,
    actiondata:{},
    typingFinished: false,
    shuohua: false,
    wateraction: 0,
    dlstate: 1,
    aijiance: 0,
    weatherDescription: '你好，欢迎使用由周涛开发的智慧青虾养殖信息管理系统，我是你的AI助手水精灵。',// 初始值为空字符串
    count: 10,
    newph: 7,
    newtemp: 20,
    newntu: 20,
    newhigh: 60,
    messagecount: 0,
    newox: 15,
    city: '',
    menuData: [],
    userid: '',
    imageUrl: '',
    // 初始值为空
    phlowcount: 0,
    phhighcount: 0,
    turhighcount: 0,
    oxylowcount: 0,
    deplowcount: 0,
    // 其他状态...
  },
  //里面定义方法，操作state方发
  mutations: {
    setfeedaction(s,p){
      s.feedaction=p
    },
    setactiondata(s,p){
      s.actiondata=p
    },
    setalarmopen(state, description) {
      state.alarmopen = description;
    },
    setwateraction(s, p) {
      s.wateraction = p
    },
    setWeatherDescription(state, description) {
      state.weatherDescription = description;
    },
    updatetyping(state, payload) {
      state.typingFinished = payload;
    },
    updatemessage(state, payload) {
      state.messagecount = payload;
    },
    updateox(state, payload) {
      state.newox = payload;
    },
    updateph(state, payload) {
      state.newph = payload;
    },
    updatetemp(state, payload) {
      state.newtemp = payload;
    },
    updatentu(state, payload) {
      state.newntu = payload;
    },
    updateshuohua(state, payload) {
      state.shuohua = payload;
    },
    updatehigh(state, payload) {
      state.newhigh = payload;
    },

    // mutations
    setMenuData(state, data) {
      state.menuData = data;
    },
    setCity(state, data) {
      state.city = data
    },
    setdlstate(state, data) {
      state.dlstate = data
    },
    setUser(state, data) {
      state.userid = data
    },
    updateImageUrl(state, newImageUrl) {
      state.imageUrl = newImageUrl;
    },
    setphlow(state, data) {
      state.phlowcount = data
    },
    setphhigh(state, data) {
      state.phhighcount = data
    },
    setntu(state, data) {
      state.turhighcount = data
    },
    setoxy(state, data) {
      state.oxylowcount = data
    },

    sethigh(state, data) {
      state.deplowcount = data
    },
    setaijiance(state, data) {
      state.aijiance = data
    }
    // 其他 mutations...
  },
  getters: {

  },
  // 操作异步操作mutation
  actions: {

  },
  modules: {

  },
});

export default store;
