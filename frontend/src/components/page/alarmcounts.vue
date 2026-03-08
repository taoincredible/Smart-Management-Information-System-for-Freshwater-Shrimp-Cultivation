<template>
    <div class="alarm-container">
      <div class="column">
        <div class="alarm-item" v-for="(record, index) in alarmRecords.slice(0, 5)" :key="index">
          <span class="alarm-type">{{ record.alarmtype }}</span>
          <span class="alarm-value">{{ record.alarmcount }}</span>
        </div>
      </div>
      <div class="column">
        <div class="alarm-item" v-for="(record, index) in alarmRecords.slice(5)" :key="index + 5">
          <span class="alarm-type">{{ record.alarmtype }}</span>
          <span class="alarm-value">{{ record.alarmcount }}</span>
        </div>
      </div>
    </div>
  </template>
  
  <script>
  export default {
    data() {
      return {
        alarmRecords: [
        //   { alarmtype: '药品不足', alarmcount: 0 },
        //   { alarmtype: '饲料不足', alarmcount: 0 },
        //   { alarmtype: '药品过期', alarmcount: 0 },
        //   { alarmtype: '饲料过期', alarmcount: 0 },
        //   { alarmtype: '水位报警', alarmcount: 0 },
        //   { alarmtype: 'pH值报警', alarmcount: 0 },
        //   { alarmtype: '浊度报警', alarmcount: 0 },
        //   { alarmtype: '病虫害报警', alarmcount: 0 },
        //   { alarmtype: '温度报警', alarmcount: 0 },
        //   { alarmtype: '溶解氧报警', alarmcount: 0 },
        ],
      };
 
    },
    methods:{
       getdata(){
        this.$axios.post(this.$httpUrl + '/alarmcounts/listPage', {
                pageSize: 888,
                pageNum: 1,
                // 搜索参数
                searchKeyword:'',
            }).then(res => res.data).then(res => {
            this.alarmRecords=res.data

            })
       } 
    },
    created(){
        this.getdata();
        // 设置定时器，每三秒更新数据
    setInterval(() => {
      this.getdata();
    }, 2000);
  
    }
  };
  </script>
  
  <style scoped>
  .alarm-container {
    padding-top: 0;
    display: flex;
    flex-wrap: wrap;
    height: 300px;
  }
  
  .title {
    width: 100%;
    text-align: center;
    font-size: 20px;
    margin-bottom: 10px;
  }
  
  .column {
    flex: 1;
  }
  
  .alarm-item {
    width: 150px;
    margin-left: 20px;
    margin-right: 15px;
    margin-bottom: 10px;
    padding: 10px;
    background-color: #4b69aa;
    color: white;
    border-radius: 10px;
    margin-top: 15px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  }
  
  .alarm-type {
    font-size: 14px;
    margin-bottom: 5px;
  }
  
  .alarm-value {
    margin-left: 45px;
    font-size: 16px;
    font-weight: bold;
    color: rgb(255, 84, 84);
  }
  </style>
  