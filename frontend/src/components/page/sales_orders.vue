<template>
  <div class="about">
    <h1>This is echarts page</h1>
    <div id="myechart" style="height:500px;width:1000px;"></div>
  </div>
</template>
<script>
export default {
  data() {
    return {
      tableData: [],
    };
  },
  name: 'MyEchart',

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
    initChart() {
      const referenceDate = new Date('2023-11-01');
      let myechart = this.$echarts.init(document.getElementById("myechart"))
      myechart.setOption({
        title: { text: "gant" },
        xAxis: {
          type: 'value'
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
        },
        series: [
          {
            type: 'bar',
            name: 'base',
            stack: 'Total',
            data: this.tableData.map((item) => ({
              name: item.plantype,
              value: (new Date(item.plandate) - referenceDate) / (24 * 3600 * 1000),  // 计算距离参考日期的天数
            })),
            itemStyle: {
              borderColor: 'transparent',
              color: 'transparent'
            }
          },
          {
            type: 'bar',
            name: 'data2',
            stack: 'Total',
            data: this.tableData.map((item) => item.intervaldays),
          },]
      })
    }
  }
}
</script>