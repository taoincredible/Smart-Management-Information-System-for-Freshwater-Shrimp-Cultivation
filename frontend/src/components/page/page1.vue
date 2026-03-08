<template>
  <div class="three-column-layout">
    <div id="left-column">
      <train></train>
      <waterboard></waterboard>
      <LiveViewComponnet></LiveViewComponnet>
    </div>

    <div id="main-column">
      <buttoncom></buttoncom>
      <plancom></plancom>
      <chartcom></chartcom>
    </div>

    <div id="right-column">
      <weather></weather>
  
        <ai></ai>
 

    </div>
    <!-- 对话框组件 -->
    <el-dialog :visible.sync="dialogVisible" title="事务预警" width="60%" :max-height="100" class="vertical-center">
      <div class="el-dialog-div">
        <alarm_records></alarm_records>
        <span slot="footer">
          <el-button @click="dialogVisible = false">取消</el-button>
        </span>
        <!-- <div class="system-icon-content"></div> -->
      </div>

    </el-dialog>

  </div>
</template>

<script>
import train from './train.vue';
import waterboard from './waterboard.vue';
import weather from './weather.vue';
import LiveViewComponnet from './LiveViewComponent.vue';
import gant from './gant.vue'
import chartcom from './chartcom.vue'
import buttoncom from './buttoncom.vue';
import alarm_records from './alarm_records.vue';
import ai from './ai.vue';
import plancom from './plancom.vue';
export default {
  name: 'ThreeColumnLayout',
  data() {
    return {
      dialogVisible: false, // 控制对话框显示与隐藏
    };
  },
  methods: {
  
    tanchuang() {
      this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: '',
      }).then(res => res.data).then(res => {
        console.log('90909', res.data.length)
        if (res.data.length > 0) {

          this.showDialog();
        }

      })
    },
    showDialog() {
      // 设置 dialogVisible 为 true，显示对话框
      setTimeout(() => {
        this.dialogVisible = true;
      }, 2000);
    },
  },
  components: {
    buttoncom,
    train,
    waterboard,
    weather,
    LiveViewComponnet,
    gant,
    chartcom,
    alarm_records,
    ai,
    plancom
  },
  beforeMount() {
    // this.loadGet();
    this.tanchuang()
  }
};
</script>

<style scoped>
.three-column-layout {
  display: flex;
}

.column {

  padding: 0px;
}

#main-column {

  flex: 3.2;
  /* 中间列占 3/4 = 75% */
}

/* 可根据需要调整样式 */
#left-column {
  background-color: #eee;
  flex: 1.1;
}

#main-column {
  background-color: #ddd;
}

#right-column {
  background-color: #eee;
  flex: 1.1;
}

.system-icon-content {
  min-height: 300px;
  max-height: 400px;
  overflow: auto;
}

.el-dialog-div {
  height: 60vh;
  overflow-x: hidden;
}

/* 样式用于标题居中 */
.el-dialog__title {
  text-align: center;
}</style>
