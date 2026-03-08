<template>
    <div class="alarm-container">
        <div class="alarm-item" v-for="(item, index) in items" :key="index">
            <div class="item-wrapper">
                <p>{{ item.label }}</p>
                <el-slider step="0.5" input-size="large" v-model="item.value" range show-stops :max="item.xian"
                    @change="handleChange(item.type, item.value, item.label)">
                </el-slider>
            </div>
        </div>
    </div>
</template>
  
<script>
export default {
    data() {
        return {
            data: [],
            items: [
                { type: 'depth', label: '水位报警(理想值：120-150cm)', value: [0, 10], xian: 170 },
                { type: 'phlevel', label: 'pH值报警(理想值：7.5-8.5)', value: [0, 0], xian: 10 },
                { type: 'turbidity', label: '浊度报警(理想值：20-50)', value: [0, 0], xian: 70 },
                { type: 'A9', label: '温度报警(理想值：22-28°C)', value: [0, 0], xian: 50 },
                { type: 'dissolvedoxygen', label: '溶解氧报警(理想值：5-8)', value: [0, 0], xian: 50 }
            ]
        };
    },
    created() {

        this.getData()
    },
    methods: {
        updateItemsValue() {
            // 遍历获取到的数据
            console.log('5555555555', this.data)
            this.data.forEach(item => {
                // 根据 alarmtype 找到对应的元素
                const element = this.items.find(e => e.label === item.alarmtype);
                if (element) {
                    // 更新对应元素的 value 数组
                    element.value = [item.lowcount, item.highcount];
                }
            });
            console.log('8787878787', this.items)

        },
        getData() {

            this.$axios.post(this.$httpUrl + '/alarmcounts/listPage', {
                pageSize: 888,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',
            }).then(res => res.data).then(res => {
                console.log('88888', res.data)
                this.data = res.data;
                // 调用更新 value 的 

                this.updateItemsValue(); // 在延迟之后调用获取数据的方法

            })

        },
        getsetting() {
            this.$axios.post(this.$httpUrl + '/alarmcounts/listPage', {
                pageSize: 888,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',
            }).then(res => res.data).then(res => {

                this.settingdata = res.data;
        
                this.$store.commit('setntu',  this.settingdata.find(e => e.id === 'turbidity').highcount);
                this.$store.commit('setphhigh', this.settingdata.find(e => e.id === 'phlevel').highcount);
                this.$store.commit('setphlow', this.settingdata.find(e => e.id === 'phlevel').lowcount);
                this.$store.commit('setoxy',this.settingdata.find(e => e.id === 'dissolvedoxygen').lowcount);
                this.$store.commit('sethigh',this.settingdata.find(e => e.id === 'depth').lowcount);
                this.$message({
                        message: '预警值更新成功!',
                        type: 'success'
                    })
            })

        },
        handleChange(type, value, label) {
            // 发送数据到后端
            console.log('Type:', type);
            console.log('Value:', value[0]);
            const form = {}
            form.id = type;
            form.alarmtype = label;
            form.highcount = value[1];
            form.lowcount = value[0];
            // 在这里添加发送到后端的逻辑
            this.$axios.post(this.$httpUrl + '/alarmcounts/update', form).then(res => res.data).then(res => {
                if (res.code = 200) {
                    this.getsetting()
                
                }

            })
        }
    }
};
</script>
  
<style scoped>
.alarm-container {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
}

.alarm-item {
    width: calc(50% - 60px);
    /* 屏幕的一半 */
    margin: 10px;

    margin-top: 25px;
    margin-bottom: 50px;
}

.item-wrapper {
    background-color: #1e335f;
    /* 蓝黑色 */
    padding: 30px;
    color: #fff;
    border-radius: 10px;
    /* 圆角边框 */
    box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.5);
    /* 水平偏移量 垂直偏移量 模糊半径 阴影颜色 */

}

.item-wrapper p {
    margin: 0;
}
</style>
  