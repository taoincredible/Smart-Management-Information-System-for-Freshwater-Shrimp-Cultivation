<template>
    <div class="container1">
      <!-- 上半部分 -->
      <div class="top-section">
        <!-- 左侧标题 -->
        <div class="left-title">实时数据曲线图</div>
        <!-- 右侧下拉框 -->
        <el-select v-model="selectedGraph" placeholder="选择图表" class="myselect">
          <el-option
            v-for="graph in graphOptions"
            :key="graph.value"
            :label="graph.label"
            :value="graph.value"
          />
        </el-select>
      </div>
  
      <!-- 下半部分，根据选择显示不同的组件 -->
      <div class="bottom-section">
        <template v-if="selectedGraph === 'oxy'">
          <oxychart />
        </template>
        <template v-if="selectedGraph === 'ph'">
          <phchart />
        </template>
        <template v-if="selectedGraph === 'temp'">
          <temp />
        </template>
        <template v-if="selectedGraph === 'zhuodu'">
          <zhuodu />
        </template>
        <template v-if="selectedGraph === 'high'">
          <high />
        </template>
      </div>
      
    </div>
  </template>
  
  <script>

import oxychart from './oxychart.vue'
import phchart from './phchart.vue'
import temp from './temp.vue'
import zhuodu from './zhuodu.vue'
import high from './high.vue'
  export default {
    components: {
        oxychart,
        phchart,
        temp,
        zhuodu,
        high
    },
    data() {
      return {
        selectedGraph: 'oxy', // 默认选择实时数据曲线图
        graphOptions: [
          { value: 'oxy', label: '溶解氧' },
          { value: 'ph', label: 'PH' },
          { value: 'temp', label: '温度' },
          { value: 'zhuodu', label: '浊度' },
          { value: 'high', label: '液位' },

          // 添加其他图表选项，根据需要
        ],
      };
    },
  };
  </script>
  
  <style scoped>
  .container1 {
    width: 100%;
    
  }
  
  .top-section {
    border: 3px solid black;
    border-top: 0;
    border-left: 0;
    display: flex;
    width: 100%;
    justify-content: space-between;
    align-items: center;
    background: linear-gradient(0deg, #2b6378, #002c41);
  }
  
  .left-title {
    font-size: 20px;
    font-weight: bold;
    color: white;
    padding-left: 10px;
  }
  .myselect{
    width: 100px;
   
  
  }
  .bottom-section {
    height: calc(100% - 60px); /* 60px 是上半部分的高度 */

  }
  </style>
  