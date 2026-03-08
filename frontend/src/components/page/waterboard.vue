<template>
  <div class="water-quality-component">
    <!-- 顶部区域 -->
    <div class="top-section">
      <div class="title">水质信息</div>
      <div class="middle-section">
        <div style="margin-left: 5px;">{{ currentPondData.pondid }}</div>
        <div style="margin-right: 5px;">{{ currentTime }}</div>
      </div>
    </div>

    <!-- 底部区域，显示水质信息 -->
    <div class="bottom-section">
      <div class="data-row">
        <div class="image-column">
          <span class="iconfont icon-yangqinongdu"></span>
        </div>
        <div class="name-column">
          <div>溶解氧</div>
        </div>
        <div :class="valueClass('dissolvedoxygen')">{{ displayValue('dissolvedoxygen') }}</div>
      </div>
      <div class="data-row">
        <div class="image-column">
          <span class="iconfont icon-PHzhi"></span>
        </div>
        <div class="name-column">
          <div>pH值</div>
        </div>
        <div :class="valueClass('phlevel')">{{ displayValue('phlevel') }}</div>
      </div>
      <div class="data-row">
        <div class="image-column">
          <span class="iconfont icon-wendu"></span>
        </div>
        <div class="name-column">
          <div>温度 (°C)</div>
        </div>
        <div :class="valueClass('temperature')">{{ displayValue('temperature') }}</div>
      </div>
      <div class="data-row">
        <div class="image-column">
          <span class="iconfont icon-zhuodu"></span>
        </div>
        <div class="name-column">
          <div>浊度 (NTU)</div>
        </div>
        <div :class="valueClass('turbidity')">{{ displayValue('turbidity') }}</div>
      </div>
      <div class="data-row">
        <div class="image-column">
          <span class="iconfont icon-yewei"></span>
        </div>
        <div class="name-column">
          <div>液位 (cm)</div>
        </div>
        <div :class="valueClass('depth')">{{ displayValue('depth') }}</div>
      </div>
    </div>
  </div>
</template>


<script>
import { mapState } from 'vuex';
export default {
  data() {
    return {

      phlowcount: 0,
      phhighcount: 0,
      turhighcount: 0,
      oxylowcount: 0,
      deplowcount: 0,
      userid: '',
      settingdata: [],
      selectedPond: '', // 默认选中池塘A
      pondOptions: [], // 池塘选项数据
      currentPondData: {}, // 当前池塘的详细数据
      currentTime: '', // 当前时间
      warningArray: [],
      pageSize: 999,
      pageNum: 1,
      totalCount: 0,
      farmid: '',
      suggestion:'',
      alertlevel: 0,
      companyname: '',
      aitext: '',
      isSettingAlarm: false, // 添加标志，表示是否正在设置警报
      waterQualityData: [
        { name: '溶解氧', unit: '', field: 'dissolvedoxygen', imageSrc: 'iconfont icon-yangqinongdu' },
        { name: 'pH值', unit: '', field: 'phlevel', imageSrc: 'iconfont icon-PHzhi' },
        { name: '温度', unit: '(°C)', field: 'temperature', imageSrc: 'iconfont icon-wendu' },
        { name: '浊度', unit: 'NTU', field: 'turbidity', imageSrc: 'iconfont icon-zhuodu' },
        { name: '液位', unit: '(cm)', field: 'depth', imageSrc: 'iconfont icon-yewei' },
        // 可根据需要添加更多的水质信息
      ],
    };
  },
  created() {

    this.getsetting();
  },
  computed: {
    ...mapState(['newox']),
    ...mapState(['newph']),
    ...mapState(['newtemp']),
    ...mapState(['newntu']),
    ...mapState(['newhigh']),


  },
  methods: {
    searchcompany() {
      console.log('6666666', this.userid);
      this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: this.userid,
      }).then(res => res.data).then(res => {

        this.farmid = res.data[0].farmid;
        this.companyname = res.data[0].companyname;
        console.log('6666666', this.farmid, this.companyname);


      })
    },
    setalarm(field, value) {
      if (this.isSettingAlarm) {
        // console.log(this.isSettingAlarm)
      return;
    }
      this.isSettingAlarm = true
      const currentDateTime = new Date();
      const formattedDateTime = `${currentDateTime.getFullYear()}-${(currentDateTime.getMonth() + 1).toString().padStart(2, '0')}-${currentDateTime.getDate().toString().padStart(2, '0')} ${currentDateTime.getHours().toString().padStart(2, '0')}:${currentDateTime.getMinutes().toString().padStart(2, '0')}:${currentDateTime.getSeconds().toString().padStart(2, '0')}`;
      const time = `${currentDateTime.getHours().toString().padStart(2, '0')}:${currentDateTime.getMinutes().toString().padStart(2, '0')}:${currentDateTime.getSeconds().toString().padStart(2, '0')}`;
      const warningname = this.waterQualityData.find(item => item.field === field).name + '异常' + value;
      //time + 
      if (this.alertlevel === 0 || this.alertlevel === null) {
        this.isSettingAlarm = false
        return
      }
      const warningtype = this.waterQualityData.find(item => item.field === field).name + '异常';
      var curUserString = sessionStorage.getItem("CurUser");
      var curUser = JSON.parse(curUserString);
      // console.log('000000000', currentDateTime)
      this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: '',
      }).then(res => res.data).then(res => {

        this.warningArray = []
        // 检查是否已经存在相同名称的警告
        const existingWarningIndex = res.data.findIndex(warning => warning.warningname === warningname);

        // this.isSettingAlarm = false;

        // console.log('66666666666666666', existingWarningIndex);
        // 如果存在相同名称的警告，不进行保存
        if (existingWarningIndex !== -1) {
          this.isSettingAlarm = false;
          return;
        }

        this.warningArray.push({
          warningname: warningname,
          stockquantity: value,
          alertlevel: this.alertlevel,
          warningtime: formattedDateTime,
          companyname: this.companyname,
          farmid: this.farmid,
          email: curUser.email,
          suggestion: this.suggestion,
          warningtype: warningtype
        });

        this.$axios.post(this.$httpUrl + '/warningtable/saveall', this.warningArray)
          .then(res => res.data)
          .then(res => {
            console.log('7777777777', res);
            if (res.code == 200) {
              this.warningArray = []
              this.$message({
                message: warningname,
                type: 'error'
              })
              this.setmessage();
              this.updatecount(field)
            } else {
              this.$message({
                message: '预警保存失败!',
                type: 'error'
              })
            }

          }).finally(() => {
            this.isSettingAlarm = false;
          });
      })


    },
    displayValue(field) { // 新增方法用于显示对应的值
      switch (field) {
        case 'dissolvedoxygen':
          return this.newox;
        case 'phlevel':
          return this.newph;
        case 'temperature':
          return this.newtemp;
        case 'turbidity':
          return this.newntu;
        case 'depth':
          return this.newhigh;
        default:
          return '';
      }
    },
    valueClass(field) {
   
      // this.isSettingAlarm = false;
      const value = this.displayValue(field);
      let shouldSetAlarm = false;

      if (field === 'phlevel') {
        this.suggestion='调节酸碱度，添加ph调节剂';
        shouldSetAlarm = value > this.phhighcount || value < this.phlowcount;
      } else if (field === 'depth') {
        this.suggestion='检查水源或加水，修复漏水点';
        shouldSetAlarm = value < this.deplowcount;
        this.alertlevel = this.deplowcount
      } else if (field === 'turbidity') {
        this.suggestion='加强过滤设备，清理池塘底泥';
        shouldSetAlarm = value > this.turhighcount;
        this.alertlevel =this.turhighcount
      } else if (field === 'dissolvedoxygen') {
        this.suggestion='打开或增加增氧设备，改善水质';
        shouldSetAlarm = value < this.oxylowcount;
        this.alertlevel =this.oxylowcount
      }
      // console.log('00000000000',field, shouldSetAlarm,this.oxylowcount)
      if (shouldSetAlarm) {
        this.setalarm(field, value);
        return 'highlight';
      } else {
        return 'nor';
      }

    },



    updateCurrentTime() {
      setInterval(() => {
        this.currentTime = new Date().toLocaleString();
      }, 1000);
    },
    setmessage() {
      this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
        pageSize: 999,
        pageNum: 1,
        searchKeyword: ""
      }).then(res => res.data).then(res => {

        const message = res.total;
        this.$store.commit('updatemessage', message);

      });
    },
    updatecount(id) {
      this.$axios.post(this.$httpUrl + '/alarmcounts/execute-stored-procedure', {
        alarm_id: id
      }).then(res => {
        // 处理成功响应
        console.log(res.data);
      }).catch(error => {
        // 处理错误
        console.error('Error updating count:', error);
      });
    },
    getsetting() {
      this.$axios.post(this.$httpUrl + '/alarmcounts/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: '',
      }).then(res => res.data).then(res => {

        this.settingdata = res.data;
        this.phlowcount = this.settingdata.find(e => e.id === 'phlevel').lowcount;
        this.phhighcount = this.settingdata.find(e => e.id === 'phlevel').highcount;
        this.deplowcount = this.settingdata.find(e => e.id === 'depth').lowcount;
        this.turhighcount = this.settingdata.find(e => e.id === 'turbidity').highcount;
        this.oxylowcount = this.settingdata.find(e => e.id === 'dissolvedoxygen').lowcount;

        this.$store.commit('setntu', this.turhighcount);
        this.$store.commit('setphhigh', this.phhighcount);
        this.$store.commit('setphlow', this.phlowcount);

        this.$store.commit('setoxy', this.oxylowcount);
        this.$store.commit('sethigh', this.deplowcount);
      })

    },
    // startInterval() {
    //   // 设置每三秒触发一次 getsetting() 方法
    //   this.intervalId = setInterval(() => {
    //     this.getsetting();
    //   }, 3000);
    // },
  },
  watch: {
    '$store.state.phhighcount'(newValue) {
      this.phhighcount = newValue;
    },
    '$store.state.phlowcount'(newValue) {
      this.phlowcount = newValue;
    },
    '$store.state.oxylowcount'(newValue) {
      this.oxylowcount = newValue;
    },
    '$store.state.deplowcount'(newValue) {
      this.deplowcount = newValue;
    },
    '$store.state.turhighcount'(newValue) {
      this.turhighcount = newValue;
    }
  },
  mounted() {
    var curUserString = sessionStorage.getItem("CurUser");
    var curUser = JSON.parse(curUserString);
    this.userid = curUser.userid;
   
    // setInterval(this.getsetting(), 3000);
    this.updateCurrentTime();
    this.searchcompany();
  },
};
</script>

<style scoped>
.water-quality-component {
  border: #000 solid 3px;
  width: 99.5%;
  border-left: 2px;
  background: linear-gradient(0deg, #2b6378, #002c41);
}

.top-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 5px;
}

.title {
  color: #72e9ff;
  font-size: 20px;
}

.middle-section {
  color: white;
  display: flex;
  justify-content: space-between;
  padding: 0px;
  font-size: 16px;
}

.bottom-section {
  padding: 0px;
}

.data-row {
  display: flex;
  justify-content: space-between;
  border: 3px solid #000;
  border-right: 0;
  padding: 5px;

}

.image-column {
  flex: 1;
  margin-right: 0px;
}

.name-column {
  flex: 1;
  margin-right: 20px;
  color: white;
}

.value-column {
  flex: 1;
  color: white;
}

.highlight {
  font-weight: bold;
  /* 设置粗体 */
  font-size: 18px;
  /* 设置字体大小 */
  color: red;
  /* 设置颜色为红色 */
}

.nor {

  font-size: 14px;
  /* 设置字体大小 */
  color: rgb(255, 255, 255);
  /* 设置颜色为红色 */
}
</style>
