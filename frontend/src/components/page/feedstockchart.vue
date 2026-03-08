<template>
    <div class="echarts-pie" ref="echartsPie" style="width: 100%; height: 300px;"></div>
  </template>
  
  <script>
  import * as echarts from 'echarts';
  
  export default {
    data() {
      return {
        chartData: [],
      };
    },
    mounted() {
      this.getdata();
    },
    methods: {
      getdata() {
        this.$axios
          .post(this.$httpUrl + '/feedstock/listPage', {
            pageSize: 999,
            pageNum: 1,
            searchKeyword: '',
          })
          .then((res) => res.data)
          .then((res) => {
            const dataArray = res.data;
  
            const groupedData = dataArray.reduce((acc, item) => {
              if (!acc[item.feedingname]) {
                acc[item.feedingname] = 0;
              }
              acc[item.feedingname] += item.totaltotalprice || 0;
              return acc;
            }, {});
  
            this.chartData = Object.keys(groupedData).map((feedingname) => ({
              name: feedingname,
              value: groupedData[feedingname],
            }));
  
            this.renderChart();
          });
      },
  
      renderChart() {
        const chart = echarts.init(this.$refs.echartsPie);
  
        const option = {
            grid: {
                        top: '0%', // 设置图表顶部边距为5%
                        bottom: '0%' // 设置图表底部边距为5%
                    },
   
          tooltip: {
            trigger: 'item',
            formatter: '{a} <br/>{b} : {c} ({d}%)',
          },
          series: [
            {
              name: '库存总额',
              type: 'pie',
              radius: '55%',
              center: ['50%', '60%'],
              data: this.chartData,
              emphasis: {
                itemStyle: {
                  shadowBlur: 10,
                  shadowOffsetX: 0,
                  shadowColor: 'rgba(0, 0, 0, 0.5)',
                },
              },
            },
          ],
        };
  
        chart.setOption(option);
      },
    },
  };
  </script>
  
  <style scoped>
  .echarts-pie {
    width: 100%;
    height: 100%;
  }
  </style>
  