<template>
    <div ref="chart" style="width: 100%; height: 200px;"></div>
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
        this.chart = echarts.init(this.$refs.chart);
    },
    created() {
        this.$axios.post(this.$httpUrl + '/purchaseorders/execute-stored-procedure1').then(res => {
            console.log(res)
            if (res.status == 200) {
                this.data = res.data;

                // 提取供应商名称和对应的青虾数量
                const seriesData = this.data.map(item => ({ name: item.companyname, value: item.totalshrimpquantity }));

                // 设置图表配置项
                const options = {
                    grid: {
                        top: '1%', // 设置图表顶部边距为5%
                        bottom: '1%' // 设置图表底部边距为5%
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: '{a} <br/>{b}: {c} ({d}%)'
                    },
                    legend: {
                        show: false, // 设置图例不显示
                    },
                    series: [
                        {
                            name: '青虾数量',
                            type: 'pie',
                            radius: '50%',
                            center: ['50%', '60%'],
                            data: seriesData,
                            emphasis: {
                                itemStyle: {
                                    shadowBlur: 10,
                                    shadowOffsetX: 0,
                                    shadowColor: 'rgba(0, 0, 0, 0.5)'
                                }
                            }
                        }
                    ]
                };

                // 渲染图表
                this.chart.setOption(options);

               
            } else {
                
            }
        });
    }
};
</script>
  
<style scoped>
/* 可以添加样式 */
</style>
  