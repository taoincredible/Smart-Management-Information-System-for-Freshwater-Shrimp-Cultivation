<template>
  <div class="myweather">
    <!-- <h2>水质监测</h2>
      <div v-if="waterQualityData">
        <p>溶解氧: {{ waterQualityData.dissolvedOxygen }} mg/L</p>
        <p>PH值: {{ waterQualityData.phValue }}</p>
        <p>温度: {{ waterQualityData.temperature }} °C</p>
        <p>浊度: {{ waterQualityData.turbidity }} NTU</p>
      </div>
      <div v-else>
        <p>正在获取水质数据...</p>
      </div>
       -->
    <span class="title" style="">实时气象</span>
    <span class="time">{{ weatcherData.reportTime }} </span>

    <ul class="weather-list">
      <li class="weather-item">
        <div class="item-container">
          <span class="item-label">城市：</span>
          <span class="item-value">{{ weatcherData.city }}</span>
        </div>
      </li>

      <li class="weather-item">
        <div class="item-container">
          <span class="item-label">天气：</span>
          <span class="item-value">{{ weatcherData.weather }}</span>
        </div>
      </li>

      <li class="weather-item">
        <div class="item-container">
          <span class="item-label">空气湿度：</span>
          <span class="item-value">{{ weatcherData.humidity }}</span>
        </div>
      </li>

      <li class="weather-item">
        <div class="item-container">
          <span class="item-label">空气温度：</span>
          <span class="item-value">{{ weatcherData.temperature }}°</span>
        </div>
      </li>

      <li class="weather-item">
        <div class="item-container">
          <span class="item-label">风向：</span>
          <span class="item-value">{{ weatcherData.windDirection }}</span>
        </div>
      </li>

      <li class="weather-item">
        <div class="item-container">
          <span class="item-label">风力：</span>
          <span class="item-value">{{ weatcherData.windPower }}</span>
        </div>
      </li>
    </ul>



    <div>
      <mymap></mymap>
    </div>


  </div>
</template>
    
<script>

// import AMapLoader from "@amap/amap-jsapi-loader";

// // 设置安全密钥
// window._AMapSecurityConfig = {
//   securityJsCode: "d9d8348d5b0ed8a425048b064a80b59f",
// };
import { mapState } from 'vuex';
export default {
  data() {
    return {
      text: '',
      waterQualityData: null,
      weatherDescription: '',
      weatcherData: {
        adcode: "",
        city: "",
        humidity: "",
        info: "",
        province: "",
        reportTime: "",
        temperature: 0,
        weather: "",
        windDirection: "",
        windPower: "",
      },


    };
  },
  components: {

  },
  mounted() {
    //   this.getWaterQualityData();
    //   setInterval(this.getWaterQualityData, 1000); // 每隔5秒更新一次数据
    // this.getCity();
    // 将组件引用存储到变量 that 中
    let that = this;

    // 使用 AMapLoader.load 加载地图插件
    AMapLoader.load({
      key: "b7ac52576d62ad1f67957c40dca61012",
      version: "2.0",
      plugins: ["AMap.Weather", "AMap.Scale"],
    }).then((AMap) => {
      // 在回调函数中使用 that 来访问组件的属性
      let weather = new AMap.Weather();

      weather.getLive(this.city, function (err, data) {
        console.log(data);
        if (data.info == "OK") {
          that.weatcherData = data;
          console.log(that.weatcherData, "天气");
          that.weatherDescription = `当前${that.weatcherData.city}天气状况为${data.weather}，
          气温为${data.temperature}摄氏度，湿度为${data.humidity}%，风向为${data.windDirection}，风力为${data.windPower}级。`;
          that.text = `我是${JSON.parse(sessionStorage.getItem('CurUser')).fullname}，你现在是贴心的青虾养殖助手水精灵，你回答的时候首先要根据时间${that.weatcherData.reportTime}对我问好，上午就对我说上午好，下午就是说下午好，
          你直接说问什么好就行，不用说现在几点，然后你先介绍一下自己，你不要在回答中提有哪些功能模块，然后我正在使用智慧青虾养殖系统，
         这个系统实现了养殖环境水质气象信息的实时监测、
          养殖日常事务管理、生产记录、设备维护管理、AI实时监测、AI水质分析、养殖咨询和养殖规范查询等功能，水质信息异常、某一饲料不足、某一药品不足都会在右上角的预警模块中报警，
         现在有${that.messagecount}条预警信息,你讲一下有几条信息然后提示我即使处理，${that.weatherDescription},有什么建议给我，
          首先你先分析一下天气，然后系统上的建议，然后最后祝我发财的一些话，你不要在回答中提有哪些功能模块，告诉我可以问你，或者联系养殖公司有问题的话，你不要在回答中提有哪些功能模块，你不要在回答中提有哪些功能模块，我正在使用智慧青虾养殖系统，不是你在用
          我正在使用智慧青虾养殖系统，不是你在用，我正在使用智慧青虾养殖系统，不是你在用，你不要在回答中提有哪些功能模块，你不用介绍系统功能了`;
          console.log('99999999999999',that.$store.state.dlstate);
          if (that.$store.state.dlstate===0) {
            that.sendMessage(that.text)
          }
         
          // if (that.weatherDescription) {
          //   that.$store.commit('setWeatherDescription', that.weatherDescription);
          // }

        }
      });

      weather.getForecast(this.city, function (err, data) {
        if (err) {
          return;
        }
        console.log(data.forecasts);
      });
    });

  },
  created() {
    console.log('City:', this.city);
  },
  computed: {
    ...mapState(['city']),
    ...mapState(['messagecount']),
  },
  watch: {
   
  },
  methods: {
    sendMessage(text) {
      if(JSON.parse(sessionStorage.getItem('CurUser')).username==='admin'){
            this.$store.commit('setWeatherDescription','你好，欢迎使用由周涛开发的智慧青虾养殖信息管理系统，我是你的AI助手水精灵。');
            return
        }
      // 将用户输入发送到后端
      this.$axios.post(this.$httpUrl + "/chatapi/sendMessage", { content: text })
        .then(response => {
          console.log('7777777777777', response.data.content)
          this.$store.commit('setWeatherDescription', response.data.content);
          this.$store.commit('setdlstate',1);
        })
        .catch(error => {
          console.error("发送消息时出错:", error);
        });



    },
    getWaterQualityData() {
      // 发起HTTP请求获取水质数据
      this.$axios.get(this.$httpUrl + '/water-quality')
        .then(response => {
          that.waterQualityData = response.data;
        })
        .catch(error => {
          console.error('获取水质数据失败:', error);
        });
    },

    //   getCity() {
    //   let that = this;
    //   AMap.plugin("AMap.CitySearch", function () {
    //     var citySearch = new AMap.CitySearch();
    //     citySearch.getLocalCity(function (status, result) {
    //       if (status === "complete" && result.info === "OK") {
    //         // 查询成功，result即为当前所在城市信息
    //         that.getWeather(result.city);
    //       }
    //     });
    //   });
    // },
    // 获取天气
    // getWeather(city) {
    //   AMapLoader.load({
    //     key: "b7ac52576d62ad1f67957c40dca61012", // 替换为你的高德地图的 Web 端开发者 Key
    //     version: "2.0", // 指定要加载的 JSAPI 的版本，缺省时默认为 1.4.15
    //     plugins: ["AMap.Weather", "AMap.Scale"], // 需要使用的插件列表
    //   }).then((AMap) => {
    //     // 创建天气查询实例
    //     let weather = new AMap.Weather();

    //     // 执行实时天气信息查询
    //     weather.getLive(city, function (err, data) {

    //       console.log(data);
    //       if (data.info == "OK") {
    //         // 在这里处理实时天气数据
    //         this.weatcherData = data;
    //         console.log("天气" + this.weatcherData,);
    //       }
    //     });

    //     // 执行天气预报信息查询
    //     weather.getForecast(city, function (err, data) {
    //       if (err) { return; }
    //       console.log(data.forecasts);
    //     });
    //   });
    // },


  },
};
</script>
<style>
.weather-list {
  list-style: none;
  padding: 0;
  display: flex;
  flex-wrap: wrap;
}

.weather-item {
  line-height: 40px;
  flex: 0 0 40%;
  margin: 5px;
  border: 1px solid #3498db;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(52, 152, 219, 0.5);
  color: white;
  font-weight: bold;
  font-size: 14px;
  padding-left: 10px;
}

.item-container {
  display: flex;
  justify-content: space-between;
}

.item-label {
  font-weight: bold;
}

.item-value {
  flex-grow: 1;
  text-align: left;
  color: #72e9ff;
  font-weight: bold;
}

.myweather {
  width: 100%;
  background-color: #002c41;
  background: linear-gradient(0deg, #2b6378, #002c41);
  border: 3px solid black;

  opacity: 0.9;
  /* 透明度设置为50% */

}

.title {
  padding-top: 0px;
  line-height: 40px;
  padding-left: 10px;
  color: #72e9ff;
  font-size: 20px;
  font-weight: bold;
}

.time {
  color: #72e9ff;
  font-size: 14px;
  font-weight: bold;
  margin-left: 15px;
}

#mymap {
  width: 100%;
  height: 100%;
  margin: 0;
}

.city {}
</style>
  