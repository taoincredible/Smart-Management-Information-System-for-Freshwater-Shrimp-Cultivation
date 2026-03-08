<template>
    <div class="echarts-bar" ref="echartsBar" style="width: 100%; height: 300px;"></div>
</template>
  
<script>

import * as echarts from 'echarts';
export default {
    data() {
        return {
            chartData: [
                
                // 其他批次数据...
            ]
        };
    },
    mounted() {
        this.getdata();
        

    },
    methods: {
        getdata() {
            this.$axios.post(this.$httpUrl + '/medicationrecords/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                const dataArray = res.data;

                // 使用 reduce 方法进行分组汇总
                const groupedSeeds = dataArray.reduce((acc, item) => {
                    if (!acc[item.medicationname]) {
                        acc[item.medicationname] = 0;
                    }
                    acc[item.medicationname] += item.medicationamount || 0; // 累加每种青虾的总重量
                    return acc;
                }, {});

                // 将分组汇总后的数据转换为数组形式
                this.chartData = Object.keys(groupedSeeds).map(medicationname => ({
                    medicationname,
                    medicationamount: groupedSeeds[medicationname]
                }));
                console.log('7777777777',this.chartData)
                this.renderChart();
            });
        },

        renderChart() {
            const chart = echarts.init(this.$refs.echartsBar);
            const xAxisData = this.chartData.map(item => item.medicationname);
            const seriesData = this.chartData.map(item => item.medicationamount);

            const option = {
            
                grid: {
                    top: '20%', // 设置图表顶部边距为10%
                    bottom: '30%' // 设置图表底部边距为10%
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
                rotate: -45 ,// 将横坐标文字逆时针旋转45度显示
                color: 'white'
              }
                },
                yAxis: {
                    type: 'value',
                    name: '总重（kg）',
                    axisLabel: {
                        color: 'white' // 设置字体颜色为白色
                    }
                },
                series: [{
                    data: seriesData,
                    type: 'bar'
                }]
            };

            chart.setOption(option);
        }
    }
};
</script>
  
<style scoped>
.echarts-bar {
    width: 100%;
    height: 100%;
}
</style>
  