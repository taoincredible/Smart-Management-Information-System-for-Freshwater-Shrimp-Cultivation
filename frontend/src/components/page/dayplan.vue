<template>
    <div>
        <!-- 日期选择器 -->
        <div style=" background: linear-gradient(0deg, #2b6378, #002c41);">
            <el-date-picker @change="datechange" align="center" v-model="selectedDate" type="date" placeholder="选择日期"
                style="margin-bottom: 0px  background: linear-gradient(0deg, #2b6378, #002c41);width:130px"></el-date-picker>
        </div>


        <!-- 表格 -->
        <div class="tableAll">
            <table>
                <thead>
                    <tr class="header">
                        <th>虾塘名称</th>
                        <th>开始时间</th>
                        <th>结束时间</th>
                        <th>计划类型</th>
                        <th>物料</th>
                        <th>用量</th>
                        <th>备注</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <tr v-for="row in tableData" :key="row.planid">
                        <td style="width: 100px;">{{ row.pondid }}</td>
                        <td style="width: 120px;">{{ formatDate(row.plandate) }}</td>
                        <td style="width: 120px;">{{ formatDate(row.enddate) }}</td>
                        <td style="width: 80px;">{{ row.plantype }}</td>
                        <td style="width: 100px;">{{ row.material }}</td>
                        <td style="width: 80px;">{{ row.materialusage }}</td>
                        <td style="width: 150px;">{{ row.methodordescription }}</td>
                        <td style="width: 80px;">{{ row.state }}</td>
                        <td>
                            <el-button size="small" type="success" @click="mod(row)">处理</el-button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>


    </div>
</template>


  
<script>
import moment from 'moment';
import { mapState } from 'vuex';
export default {
    data() {
        return {
            selectedDate: moment().format('YYYY-MM-DD'), // 选择的日期，格式为 'YYYY-MM-DD'
            tableData: [], // 表格数据
            pageSize: 10,
            pageNum: 1,
            total: 0,
            totalCount: '',
        };
    },
    methods: {
        datechange() {
            // 格式化日期
            const formattedDate = moment(this.selectedDate).format('YYYY-MM-DD');
            this.getPlan(formattedDate);
        },
        // 格式化日期
        formatDate1(date) {
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()}`;

        },
        handleSizeChange(val) {//页码的更换
            this.pageSize = val;
            const formattedDate = moment(this.selectedDate).format('YYYY-MM-DD');
            this.getPlan(formattedDate);
            console.log('每页条' + val);
        },
        handleCurrentChange(val) {
            console.log('当前页:' + val);
            this.pageNum = val;
            const formattedDate = moment(this.selectedDate).format('YYYY-MM-DD');
            this.getPlan(formattedDate);
        },
        getPlan(date) {
            this.$axios.post(this.$httpUrl + '/farmingplan/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                searchKeyword: date
            }).then(res => res.data).then(res => {
                console.log('8888888', res);
                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;
            })
        },
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },
        // 编辑操作
        mod(row) {
            // 编辑逻辑
            if (row.state === '已完成') {
                this.$notify({
                    title: '该养殖计划已完成',
                    message: '无需处理'
                });
                return
            }
            console.log('编辑', row);
            if (row.plantype === '进水') {

                this.$router.push('water_change')
                this.$store.commit('setwateraction', 1);
                const data = {
                    pondid: '',
                    changemethod: '',
                    planid: '',
                    plandate: '',
                    enddate: '',
                    plantype: '',
                    rolename: '',
                    material: '',
                    materialusage: '',
                    intervaldays: '',
                    methodordescription: '',
                    state: ''
                };
                data.pondid = row.pondid;
                data.changemethod = row.plantype;
                data.planid = row.planid;
                data.plandate = row.plandate; // 假设 row 对象中有 plandate 属性
                data.enddate = row.enddate; // 假设 row 对象中有 enddate 属性
                data.plantype = row.plantype; // 假设 row 对象中有 plantype 属性
                data.rolename = row.rolename; // 假设 row 对象中有 rolename 属性
                data.material = row.material; // 假设 row 对象中有 material 属性
                data.materialusage = row.materialusage; // 假设 row 对象中有 materialusage 属性
                data.intervaldays = row.intervaldays; // 假设 row 对象中有 intervaldays 属性
                data.methodordescription = row.methodordescription; // 假设 row 对象中有 methodordescription 属性
                data.state = row.state; // 假设 row 对象中有 state 属性

                this.$store.commit('setactiondata', data);
            } else if (row.plantype === '投喂') {
                this.$router.push('feeding')
                this.$store.commit('setwateraction', 1);
                this.$store.commit('setactiondata', row);
            } else if (row.plantype === '澄清水质' || row.plantype === '施肥' || row.plantype === '调水质' ||
                row.plantype === '防疾') {
                this.$router.push('medication')
                this.$store.commit('setwateraction', 1);
                this.$store.commit('setactiondata', row);
            } else if (row.plantype === '捕捞') {
                this.$router.push('harvesting')
                this.$store.commit('setwateraction', 1);
                this.$store.commit('setactiondata', row);
            } else if (row.plantype === '虾苗入池') {
                this.$router.push('seedling_management')
                this.$store.commit('setwateraction', 1);
                this.$store.commit('setactiondata', row);
            } else if (row.plantype === '虾苗入池' || row.plantype === '捕捞' || row.plantype === '整塘' || row.plantype === '投放' || row.plantype === '晒塘' || row.plantype === '水草种植'
                || row.plantype === '设备维护' || row.plantype === '设备维护') {
                this.$confirm('是否已完成该养殖计划？', '提示', {
                    confirmButtonText: '确定',
                    cancelButtonText: '取消',
                    type: 'warning'
                }).then(() => {
                    row.state = '已完成';
                    this.$axios.post(this.$httpUrl + '/farmingplan/update', row).then(res => res.data).then(res => {
                        console.log(res);
                        if (res.code == 200) {

                            this.$message({
                                message: '保存成功!',
                                type: 'success'
                            })
                            this.centerDialogVisible = false;
                            this.loadPost()
                            this.loadPost2()
                        } else {
                            this.$message({
                                message: '保存失败!',
                                type: 'error'
                            })
                        }
                    })
                }).catch(() => {
                    this.$message({
                        type: 'info',
                        message: '已取消确认'
                    });
                });

            }
        },
        // 删除操作
        del(planid) {
            // 删除逻辑
            console.log('删除', planid);
        }
    },
    created() {
        const formattedDate = moment(this.selectedDate).format('YYYY-MM-DD');
        this.getPlan(formattedDate);
    },
    watch: {
        wateraction(newValue) {
            if (newValue === 2) {
                console.log('35353535353535')
                setTimeout(() => {
                    const formattedDate = moment(this.selectedDate).format('YYYY-MM-DD');
                    this.getPlan(formattedDate);
                }, 1500);

            }
        }
    },
    computed: {
        ...mapState(['wateraction']),
    },
};
</script>
<style scoped>
/* 表格样式 */

.tableAll {
    width: 100%;
    background: linear-gradient(0deg, #2b6378, #002c41);
    height: 270px;
    border-collapse: collapse;
    color: white;
    overflow-y: auto;
    /* Enable vertical scrollbar */
}

.header th {
    background: linear-gradient(0deg, #2b6378, #002c41);
    color: white;
    /* Header text color */
    padding: 5px;
    font-size: 12px;
    text-align: center;
    /* Align text in header cells */
}

.tableAll td {
    background: linear-gradient(0deg, #2b6378, #002c41);
    padding: 5px;
    font-size: 12px;
    text-align: center;
    /* Align text in data cells */
}

/* Alternating row color */
.tableAll tbody tr:nth-child(even) {
    background: linear-gradient(0deg, #2b6378, #002c41);
    height: 50px;
}

/* Button style */
.tableAll .el-button {
    margin: 0 auto;
}
</style>
