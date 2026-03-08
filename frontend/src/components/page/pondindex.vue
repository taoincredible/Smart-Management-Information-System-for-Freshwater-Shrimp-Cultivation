<template>
    <div class="pond-list">
      <h2 class="title">虾塘列表</h2>
      <div class="header1">
        <div class="column"><strong>虾塘名称</strong></div>
        <div class="column"><strong>面积</strong></div>
        <div class="column"><strong>养殖品种</strong></div>
      </div>
      <div v-for="(pond, index) in ponds" :key="index" class="pond-item">
        <div class="column">{{ pond.name }}</div>
        <div class="column">{{ pond.area }} 平方米</div>
        <div class="column">{{ pond.species }}</div>
      </div>
    </div>
  </template>
  
  <script>
  export default {
    data() {
      return {
        ponds: [
          { name: '虾塘A', area: 1000, species: '太湖一号' },
          { name: '虾塘B', area: 800, species: '太湖二号' },
          { name: '虾塘C', area: 1200, species: '太湖三号' },
          { name: '虾塘D', area: 1000, species: '太湖一号' },
          { name: '虾塘E', area: 800, species: '太湖二号' },
          { name: '虾塘F', area: 1200, species: '太湖三号' },
          // 模拟更多的虾塘数据
        ],
      };
    },
  };
  </script>
  
  <style scoped>
  .pond-list {
    text-align: center;
    background: linear-gradient(0deg, #2b6378, #002c41);    border: 1px solid #3498db;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(52, 152, 219, 0.5);
  }
  
  .title {
    font-size:20px;
    margin-bottom: 0px;
    color:#72e9ff;
  }
  
  .header1 {
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0px;
    font-weight: bold;
  }
  
  .pond-item {
    color: white;
    display: flex;
    font-size: 14px;
    justify-content: space-between;
    align-items: center;
    padding: 2px;
    margin-bottom: 5px;
  }
  
  .column {
    flex: 1;
    text-align: center;
  }
  </style>
  