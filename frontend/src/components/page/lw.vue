<template>
    <div id="shrimp-production-chart" style="width: 100%; height: 500px;"></div>
  </template>
  
  <script>
  import * as echarts from 'echarts';
  
  export default {
    name: 'ShrimpProductionChart',
    mounted() {
      this.initChart();
    },
    methods: {
      initChart() {
        const chartDom = document.getElementById('shrimp-production-chart');
        const myChart = echarts.init(chartDom);
  
        const option = {
          title: {
            text: '2013-2020年中国虾产量变化情况',
            left: 'center'
          },
          tooltip: {
            trigger: 'axis'
          },
          legend: {
            data: ['产量 (万吨)', '增长率 (%)'],
            left: 'left'
          },
          xAxis: [
            {
              type: 'category',
              data: ['2013', '2014', '2015', '2016', '2017', '2018', '2019', '2020']
            }
          ],
          yAxis: [
            {
              type: 'value',
              name: '产量 (万吨)',
              position: 'left',
              axisLine: {
                lineStyle: {
                  color: '#5470C6'
                }
              },
              axisLabel: {
                formatter: '{value} '
              }
            },
            {
              type: 'value',
              name: '增长率 (%)',
              position: 'right',
              axisLine: {
                lineStyle: {
                  color: '#91CC75'
                }
              },
              axisLabel: {
                formatter: '{value} %'
              }
            }
          ],
          series: [
            {
              name: '产量 (万吨)',
              type: 'bar',
              data: [461.72, 473.18, 487.11, 515.61, 510.98, 561.71, 606.84, 630.73],
              itemStyle: {
                color: '#5470C6'
              }
            },
            {
              name: '增长率 (%)',
              type: 'line',
              yAxisIndex: 1,
              data: [0, 2.48, 2.94, 5.85, -0.90, 9.93, 8.03, 3.94],
              itemStyle: {
                color: '#91CC75'
              }
            }
          ]
        };
  
        myChart.setOption(option);
      }
    }
  };
  </script>
  
  <style scoped>
  #shrimp-production-chart {
    width: 100%;
    height: 500px;
  }
  </style>
  