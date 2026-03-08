<template>
    <div>
      <el-row>
        <el-col :span="24">
          <el-row>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/pond')">虾塘</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/seedling_management')">苗种信息</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('sensor_records')">水质监测</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/disease_pest_monitoring')">病虫害防治</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/feeding')">投喂</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/expert_consultation')">AI助手</el-button>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/medication')">用药</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/harvest')">收获</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/water-water_change')">进水</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/drug_purchase')">采购</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/feeding')">投放</el-button>
            </el-col>
            <el-col :span="4">
              <el-button class="custom-button" @click="redirectTo('/equipment-mymap')">设备维护</el-button>
            </el-col>
          </el-row>
        </el-col>
      </el-row>
    </div>
  </template>
  
  <script>
  export default {
    methods: {
      redirectTo(route) {
        this.$router.push(route);
      }
    }
  };
  </script>
  
  <style scoped>
  .custom-button {
    width: 100%;
    background: linear-gradient(0deg, #2b6378, #002c41);
    color:white;
    border: 1px solid #000; /* 黑色边框 */
    border-radius: 0; /* 移除圆角 */
    font-size: 14px;
    font-weight: bold;
  }
  
  .custom-button:hover {
    background-color: #002140; /* 鼠标悬停时的背景颜色 */
  }
  </style>
  