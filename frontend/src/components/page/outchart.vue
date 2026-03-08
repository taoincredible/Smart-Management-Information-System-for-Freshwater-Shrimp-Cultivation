<template>
  <div ref="chart" style="width: 100%; height: 200px;margin-top:20px"></div>
</template>
  
<script>
import * as echarts from 'echarts';

export default {
  data() {
    return {
      chart: null,
      data: []
    };
  },
  mounted() {
    // 创建图表实例
    this.getData();
  },
  methods: {
    getData() {
      this.$axios.post(this.$httpUrl + '/purchaseorders/execute-stored-procedure1')
        .then(res => {
          if (res.status === 200) {
            this.data = res.data;

            this.renderChart();
          }
        })
        .catch(error => {
          console.error('请求数据失败：', error);
          this.$message({
            message: '请求数据失败!',
            type: 'error'
          });
        });
    },
    renderChart() {
      const chart = echarts.init(this.$refs.chart);
      const xAxisData = this.data.map(item => item.companyname);
      const seriesData = this.data.map(item => item.totalshrimpquantity);

      const option = {
        title: { // 添加标题配置
          text: '2023年各养殖户青虾产值', // 标题内容
          left: 'center' // 标题居中显示
        },
        grid: {
          top: '30%', // 设置图表顶部边距为10%
          bottom: '30%', // 设置图表底部边距为10%
          left: '15%'
        },
        tooltip: {
          trigger: 'axis',
          axisPointer: {
            type: 'shadow'
          }
        },
        xAxis: {
          type: 'category',
          data: xAxisData,
          axisLabel: {
            rotate: -45,// 将横坐标文字逆时针旋转45度显示
            fontSize: 10,

          }
        },
        yAxis: {
          type: 'value',
          name: '产值',
          axisLabel: {
            fontSize: 10,
          }
        },
        series: [{
          data: seriesData,
          type: 'bar'
        }]
      };

      chart.setOption(option);
    },

  }
};
</script>
  
<style scoped>
/* 可以添加样式 */
</style>
