<template>
  <div class="grid-container">
    <div class="grid-item red">
      <div class="title">青虾收获总重统计</div>
      <hr class="divider">
      <seedchart></seedchart>
    </div>
    <div class="grid-item green">
      <div class="title">饲料使用统计</div>
      <hr class="divider">
      <feedchart></feedchart>
    </div>
    <div class="grid-item blue">
      <div class="title">报警数量统计</div>
      <hr class="divider">
      <alarmcounts></alarmcounts>
    </div>
    <div class="grid-item yellow">
      <div class="title">药品使用量统计</div>
      <hr class="divider">
      <medchart></medchart>
    </div>
    <div class="grid-item pink">
      <div class="title">药品库存占比统计</div>
      <hr class="divider">
      <medstock></medstock>
    </div>
    <div class="grid-item cyan">
      <div class="title">饲料库存占比统计</div>
      <hr class="divider">
      <feedstockchart></feedstockchart>
    </div>
  </div>
</template>

<script>
import seedchart from './seedchart.vue';
import feedchart from './feedchart.vue';
import medchart from './medchart.vue';
import medstock from './medstock.vue';
import feedstockchart from './feedstockchart.vue';
import alarmcounts from './alarmcounts.vue';

export default {
  data() {
    return {
      dialogVisible: false, // 控制对话框显示与隐藏
    };
  },
  methods:{
    tanchuang(){
      this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                pageSize: 888,
                pageNum: 1,
                // 搜索参数
                searchKeyword:'',
            }).then(res => res.data).then(res => {
              console.log('90909',res.data.length)
              if(res.data.length>0){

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
    seedchart,
    feedchart,
    medchart,
    medstock,
    feedstockchart,
    alarmcounts
  },
  beforeMount() {
    // this.loadGet();
    // this.tanchuang()
  }
};
</script>

<style scoped>
.grid-container {
  margin: 0;
  height: 100%;
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  grid-template-rows: repeat(2, 1fr);
  gap: 1px;
}

.grid-item {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  height: 100%;
}

.red {
  background-color: #1e335f; /* 蓝黑色 */
}

.green {
  background-color: #1e335f; /* 蓝黑色 */
}

.blue {
  background-color: #1e335f; /* 蓝黑色 */
}

.yellow {
  background-color: #1e335f; /* 蓝黑色 */
}

.pink {
  background-color: #1e335f; /* 蓝黑色 */
}

.cyan {
  background-color: #1e335f; /* 蓝黑色 */
}

.title {
  height: 50px;
  line-height: 50px;
  font-size: 20px;
  color: white;
  text-align: center;
}

.divider {
  width: 100%;
  height: 1px;
  background-color: #fff;
  border: none;
}
</style>
