<template>
    <div class="mychart">
        <div style="">
            <el-dropdown trigger="click" @command="changePond" class="pondchose" style="">
                <span class="el-dropdown-link">
                    {{ currentPond }}
                    <i class="el-icon-arrow-down el-icon--right"></i>
                </span>
                <el-dropdown-menu slot="dropdown">
                    <el-dropdown-item command="Pond1">虾塘A</el-dropdown-item>
                    <el-dropdown-item command="Pond2">虾塘B</el-dropdown-item>
                    <el-dropdown-item command="Pond3">虾塘C</el-dropdown-item>
                    <el-dropdown-item command="Pond4">虾塘D</el-dropdown-item>
                    <el-dropdown-item command="Pond5">虾塘E</el-dropdown-item>
                    <el-dropdown-item command="Pond6">虾塘F</el-dropdown-item>
                    <el-dropdown-item command="Pond7">虾塘G</el-dropdown-item>
                    <el-dropdown-item command="Pond8">虾塘H</el-dropdown-item>
                    <el-dropdown-item command="Pond9">虾塘I</el-dropdown-item>
                    <el-dropdown-item command="Pond10">虾塘J</el-dropdown-item>
                    <!-- 添加更多虾塘的选项 -->
                </el-dropdown-menu>
            </el-dropdown>

            <div ref="chart" style="width: 100%;"></div>
        </div>
    </div>
</template>

<script>
import { mapState, mapMutations } from 'vuex';
export default {
    // 在 data 方法中添加一个变量来保存当前时间
    /// 在 data 方法中添加一个变量来保存当前时间和起始时间
    data() {
        return {
            newValue:'',
            currentPond: 'Pond1', // 默认虾塘
            waterQualityData: {
                Pond1: {
                    dissolved_oxygen: [7],
                    ph_value: [],
                    temperature: [],
                    turbidity: [],
                },
                Pond2: {
                    dissolved_oxygen: [5],
                    ph_value: [],
                    temperature: [],
                    turbidity: [],
                },
                // 添加更多虾塘的数据
            },
            currentSecond: 1, // 初始秒数
            xData: [], // x轴数据
            startTime: new Date().getTime(), // 获取起始时间
        };
    },
    mounted() {
        setInterval(this.updateWaterQualityData, 5000); // 更新频率设置为每秒
        this.renderChart();
    },
    methods: {
        updateWaterQualityData() {
            // 模拟水质数据的变化
            const lastValue = this.waterQualityData[this.currentPond].dissolved_oxygen.slice(-1)[0];
            // 生成在 -0.5 到 0.5 之间的随机数
            let fluctuation = Math.random() - 0.5;

            // 以一定概率让 newValue 偏离期望范围
            if (Math.random() < 0.1) {
                // 以 10% 的概率生成小于 6 或大于 9 的值
                fluctuation *= Math.random() < 0.5 ? -1 : 1; // 随机确定偏移方向
            }

             this.newValue = parseFloat((lastValue + fluctuation).toFixed(1));

            // 限制 newValue 的取值范围在 7.5 到 8.5 之间
            this.newValue = Math.max(7.5, Math.min(8.5, this.newValue));

            this.$store.commit('updateph', this.newValue);
            
            this.waterQualityData[this.currentPond].dissolved_oxygen.push(this.newValue);

            // 控制只保留最近的10个数据，可以根据实际情况调整
            if (this.waterQualityData[this.currentPond].dissolved_oxygen.length > 10) {
                this.waterQualityData[this.currentPond].dissolved_oxygen.shift();
            }

            // 更新 x 轴数据为当前时间，并将时间文本颜色设置为白色
            const currentTime = new Date().toLocaleTimeString();
            this.xData.push({
                value: currentTime,
                textStyle: {
                    color: '#ffffff' // 设置文本颜色为白色
                }
            });

            // 检查是否已经过了十秒钟
            const currentTimeStamp = new Date().getTime();
            if (currentTimeStamp - this.startTime >= 50000) {
                // 清空 x 轴数据数组，并重新开始计时
                this.xData = [];
                this.startTime = currentTimeStamp;
            }

            this.renderChart(); // 更新图表
        },
        changePond(pond) {
            this.currentPond = pond;
            this.renderChart();
        },
        renderChart() {
            const chart = this.$refs.chart;
            if (chart) {
                const myChart = this.$echarts.init(chart, null, { height: '165px' });
                const option = {
                    grid: {
                        top: 35, // 设置上边距，可以根据需要调整
                        left: '3%',
                        right: '4%',
                        bottom: '3%',
                        containLabel: true
                    },
                    title: {
                        text: `PH值监测 - ${this.currentPond}`,
                        textStyle: {
                            color: '#ffffff', // 修改标题文字颜色
                        },
                    },
                    xAxis: {
                        type: 'category',
                        boundaryGap: false,
                        data: this.xData,
                    },
                    yAxis: {
                        type: 'value',
                    },
                    series: [
                        {
                            data: this.waterQualityData[this.currentPond].dissolved_oxygen,
                            type: 'line',
                            areaStyle: {
                                color: '#72e9ff'
                            },
                        },
                    ],
                };
                myChart.setOption(option);
                window.addEventListener('resize', () => {
                    myChart.resize();
                });
            }
            this.$on('hook:destroyed', () => {
                window.removeEventListener('resize', () => {
                    myChart.resize();
                });
            });
        }
    },

};
</script>
<style scoped>
.ox {
    background-color: aqua;
    min-height: 500px;
}

.pondchose {
    font-size: 16px;
    color: white;
    margin: 10px;
}

.mychart {
    width: 100%;

    background: linear-gradient(0deg, #2b6378, #002c41);
    opacity: 0.9;
    border: 3px solid black;
    border-top: 1px;

    /* 渐变色，可根据需要调整角度和颜色 */
}
</style>