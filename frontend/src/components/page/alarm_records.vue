<template>
    <div style="height: 100%;width:100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success">重置</el-button>

        </div>
        <el-table :data="tableData" height="550px" border style="font-size: 14px;" align="center">

            <el-table-column prop="warningtime" label="报警时间" width="160" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.warningtime) }}
                </template>
            </el-table-column>
            <el-table-column prop="warningtype" label="报警类型" width="100" align="center">
                <template slot-scope="scope">
                    <el-tag :type="getTagType(scope.row.warningtype)">
                        {{ scope.row.warningtype }}
                    </el-tag>
                </template>
            </el-table-column>

            <el-table-column prop="warningname" label="报警名称" width="120" align="center">
            </el-table-column>
            <el-table-column prop="stockquantity" label="库存数量/值" width="80" align="center">
            </el-table-column>
            <el-table-column prop="alertlevel" label="警戒值" width="80" align="center">
            </el-table-column>
            <el-table-column prop="suggestion" label="系统建议" width="120" align="center">
            </el-table-column>
            <el-table-column prop="farmid" label="养殖户id" width="120" align="center">
            </el-table-column>
            <el-table-column prop="companyname" label="养殖户名称" width="120" align="center">
            </el-table-column>
            <el-table-column prop="email" label="邮箱" width="120" align="center">
            </el-table-column>
            <!-- 其他表格列根据实际需要添加 -->

            <el-table-column prop="operate" label="操作" width="150" align="center">
                <template slot-scope="scope">
                    <!-- <el-button size="small" type="danger" @click="hand(scope.row)">处理</el-button> -->
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.warningname)">
                        <el-button slot="reference" size="small" type="success">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>
        <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange" :current-page="pageNum"
            :page-sizes="[10, 15, 20, 25]" :page-size="pageSize" layout="total, sizes, prev, pager, next, jumper"
            :total="total">
        </el-pagination>
    </div>
</template>
  
<script>
import { mapState } from 'vuex';
export default {
    data() {
        return {
            action: '',
            tableData: [],
            totalCount: '',
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                recordid: '',
                pondid: '',
                inouttime: '', // 日期时间字符串，或者使用 JavaScript 的 Date 对象
                inouttype: '',
                rolename: '',
                shrimpcount: 0, // 默认值，可以根据实际情况调整
                remarks: '',
                shrimptype: '', // 虾的种类
                // 其他字段
            },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    components: {

    },
    computed: {

    },
    mounted() {
    },
    watch: {

    },
    methods: {
        hand(row){
            console.log(row)
            if(row.warningtype==='病虫害'){
                this.$router.push('disease_pest_monitoring')
                this.$store.commit('setalarmopen',true);
            }
        },
        getTagType(warningType) {
            switch (warningType) {
                case '类型一':
                    return 'success';
                case '饲料不足':
                    return 'warning';
                case '药品不足':
                    return 'danger';
                default:
                    return 'danger';
            }
        },
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },
        resetForm() {
            this.$refs.form.resetFields();
        },
        handleSizeChange(val) {//页码的更换
            this.pageSize = val;
            this.loadPost();
            console.log('每页条' + val);
        },
        handleCurrentChange(val) {
            console.log('当前页:' + val);
            this.pageNum = val;

            this.loadPost();
        },
        setmessage() {
            this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {

                const message = res.total;
                this.$store.commit('updatemessage', message);

            });
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/warningtable/del?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '删除成功!',
                        type: 'success'
                    })
                    this.setmessage()
                    this.loadPost()

                } else {
                    this.$message({
                        message: '删除失败!',
                        type: 'error'
                    })
                }
            })

        },
        loadGet() {
            this.$axios.get(this.$httpUrl + '/warningtable/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.searchKeyword,


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;

            })
        }
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  