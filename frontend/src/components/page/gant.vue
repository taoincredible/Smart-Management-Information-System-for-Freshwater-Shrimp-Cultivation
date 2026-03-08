<template>
    <div>
        <!-- Echarts 图表 -->
        <div ref="progressChart" class="progressChart"></div>
    </div>
</template>
  
<script>
import * as echarts from 'echarts';

export default {
    data() {
        return {
            tableData: [],
        };
    },
    name: 'App',
    mounted() {
        this.loadPost().then(() => {
            this.initChart();
        });
    },
    methods: {
        async loadPost() {
            try {
                const response = await this.$axios.post(this.$httpUrl + '/farmingplan/listPage', {
                    pageSize: 999,
                    pageNum: 1,
                    searchKeyword: '',
                });
                const data = response.data;
                this.tableData = data.data;
                console.log(this.tableData.map((item) => item.plantype));
                console.log(this.tableData.map((item) => item.enddate));
            } catch (error) {
                console.error('Error fetching data:', error);
            }
        },
        /* 初始化图表 */
        initChart() {
            const progressChart = echarts.init(this.$refs.progressChart);
            const option = {
                tooltip: {
                    trigger: 'axis',
                    formatter(params) {
                        if (params[1].data && params[0].data) {
                            return `<div>开始时间：${params[1].data}</div>` + `<div>结束时间：${params[0].data}</div>`;
                        } else {
                            return '';
                        }
                    },
                    axisPointer: {
                        type: 'shadow',
                    },
                },
                grid: {
                    containLabel: true,
                    show: false,
                    right:30,
                    left: 10,
                    bottom: 0,
                    top: 10,
                    backgroundColor: '#fff',
                },
                legend: {
                    data: ['持续时间'],
                    align: 'auto',
                    top: 'bottom',
                    show: false,  // 隐藏图例
                },
                xAxis: {
                    type: 'time',
                    position: 'top',
                    axisTick: {
                        show: false,
                    },
                    axisLine: {
                        show: false,
                    },
                    splitLine: {
                        show: true,
                    },
                    axisLabel: {
                        formatter: function (value) {
                            return echarts.format.formatTime('yyyy-MM-dd', value);
                        },
                        interval: 0, // 设置为0表示强制显示所有标签
                    },
                },
                yAxis: {
                    type: 'category', // 使用类目轴
                    inverse: true,
                    axisTick: {
                        show: false,
                    },
                    axisLine: {
                        show: false,
                    },
                    data: Array.from(new Set(this.tableData.map((item) => item.plantype))),
                    axisLabel: {
                        fontSize: 12, // 设置字体大小
                        // 可以添加其他的字体样式配置，如 fontFamily、color 等
                        color:'white'
                    },
                },
                series: [
                    {
                        name: '持续时间',
                        type: 'bar',
                        stack: 'duration',
                        itemStyle: {
                            color: '#007acc',
                            borderColor: '#fff',
                            borderWidth: 1,
                        },
                        zlevel: -1,
                        data: this.tableData.map((item) => item.enddate),
                    },
                    {
                        name: '持续时间',
                        type: 'bar',
                        stack: 'duration',
                        itemStyle: {
                            color: '#fff',
                        },
                        zlevel: -1,
                        z: 9,
                        data: this.tableData.map((item) => item.plandate),
                    },


                ],
            };
            progressChart.setOption(option);
            window.addEventListener('resize', () => {
                progressChart.resize();
            });
        },
    },
};
</script>
  
<style scoped>
#app {
  
}

.progressChart {
    width: 100%;
    height: 270px;
    border: 3px solid black;
    border-top: 0;
    border-left: 1px;
    background: linear-gradient(0deg, #2b6378, #002c41);
}
</style>
  