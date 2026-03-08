<template>
    <div class="container1">
      <!-- 上半部分 -->
      <div class="top-section">
        <!-- 左侧标题 -->
        <div class="left-title">养殖计划</div>
        <!-- 右侧下拉框 -->
        <el-select v-model="selectedGraph" placeholder="计划类型" class="myselect" >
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
          <gant />
        </template>
        <template v-if="selectedGraph === 'ph'">
          <dayplan />
        </template>
   
      </div>
      
    </div>
  </template>
  
  <script>

import dayplan from './dayplan.vue'
import gant from './gant.vue'

  export default {
    components: {
        dayplan,
        gant
    },
    data() {
      return {
        selectedGraph: 'oxy', // 默认选择实时数据曲线图
        graphOptions: [
          { value: 'oxy', label: '周期计划' },
          { value: 'ph', label: '每日计划' },
 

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
    padding-left: 330px;
    
  }
  .myselect{
    width: 100px;
   
  
  }
  .bottom-section {
    height: calc(100% - 60px); /* 60px 是上半部分的高度 */

  }
  </style>
  