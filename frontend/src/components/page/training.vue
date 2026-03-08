<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success">重置</el-button>
            <el-button size="small" type="primary" @click="add">新增</el-button>
        </div>
        <el-table :data="tableData" height="90%" border style="font-size: 14px;">
            <el-table-column prop="trainingid" label="培训记录ID" width="140" align="center">
            </el-table-column>
            <el-table-column prop="trainingcontent" label="培训内容" width="200" align="center">
            </el-table-column>
            <el-table-column prop="participants" label="参训人员" align="center">
            </el-table-column>
            <el-table-column prop="speaker" label="主讲人" align="center">
            </el-table-column>
            <el-table-column prop="trainingtime" label="培训时间" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.trainingtime) }}
                </template>
            </el-table-column>
            <!-- 其他字段按照需要添加或修改 -->
            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.trainingid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>


        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-form-item label="培训记录ID" prop="trainingid">
                    <el-col :span="15">
                        <el-input v-model="form.trainingid"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="培训时间" prop="trainingtime">
                    <el-col :span="15">
                        <el-date-picker type="datetime" v-model="form.trainingtime" value-format="yyyy-MM-ddTHH:mm:ss"
                        placeholder="点击选择日期时间"></el-date-picker>
                   
                    </el-col>
                </el-form-item>
                <el-form-item label="培训内容" prop="trainingcontent">
                    <el-col :span="15">
                        <el-input type="textarea" v-model="form.trainingcontent" :rows="5"></el-input>
                    </el-col>
                </el-form-item>

              


                <el-form-item label="参训人员" prop="participants">
                    <el-col :span="18">
                        <el-checkbox-group v-model="form.participants">
                            <el-checkbox v-for="part in parts" :key="part.userid" :label="part.legalrepresentative">{{
                                part.legalrepresentative
                            }}</el-checkbox>
                        </el-checkbox-group>
                    </el-col>
                </el-form-item>
                <el-form-item label="主讲人" prop="speaker">
                    <el-col :span="15">
                        <el-input v-model="form.speaker"></el-input>
                    </el-col>
                </el-form-item>
            </el-form>

            <span slot="footer" class="dialog-footer">
                <el-button @click="centerDialogVisible = false">取 消</el-button>
                <el-button type="primary" @click="save">确 定</el-button>
            </span>
        </el-dialog>

        <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange" :current-page="pageNum"
            :page-sizes="[10, 15, 20, 25]" :page-size="pageSize" layout="total, sizes, prev, pager, next, jumper"
            :total="total">
        </el-pagination>


    </div>
</template>
  
<script>

export default {
    data() {
        return {
            action: '',
            tableData: [],
            parts: [],
            totalCount: '',
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                trainingid: '',
                trainingtime: null, // 日期时间字符串，或者使用 JavaScript 的 Date 对象
                trainingcontent: '',
                participants: [],
                speaker: ''
                // 其他字段
            },

            rules: {
                trainingid: [
                    { required: true, message: '请输入培训记录ID', trigger: 'blur' }
                ],
                trainingtime: [{ required: true, message: '请选时间', trigger: 'change' }],
                trainingcontent: [
                    { required: true, message: '请输入培训内容', trigger: 'blur' }
                ],
                participants: [
                    { type: 'array', required: true, message: '请选择参训人员', trigger: 'change' }
                ],
                speaker: [
                    { required: true, message: '请输入主讲人', trigger: 'blur' }
                ]
            }
            ,
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    components: {

    },
    computed: {
        // 计算属性，实时更新库存总额
        computedTotalValue() {
            const quantity = parseFloat(this.form.quantityinstock);
            const unitPrice = parseFloat(this.form.unitprice);
            return isNaN(quantity) || isNaN(unitPrice) ? 0 : (quantity * unitPrice).toFixed(2);
        },

    },
    mounted() {
        this.getSeedlings(); // 在页面加载时获取苗种数据
        this.getPonds();
        this.getPart();
    },
    watch: {

    },
    methods: {

        getPonds() {
            console.log('9999' + this.searchKeyword)
            this.$axios.post(this.$httpUrl + '/pondmg/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""


            }).then(res => res.data).then(res => {
                console.log(res);
                const dataArray = res.data;

                this.ponds = dataArray.map(item => ({
                    pondid: item.pondid,
                    pondname: item.pondname,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));

            })
        },
        getPart() {
            console.log('9999' + this.searchKeyword)
            this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                console.log(res);
                const dataArray = res.data;

                this.parts = dataArray.map(item => ({
                    userid: item.userid,
                    legalrepresentative: item.legalrepresentative,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));

            })
        },
        handleInoutTypeChange() {
            this.generateRecordId();
        },
        getNextNumber(id) {
            // 使用过滤器查找数据中日期相同的记录数量
            const typeCount = this.tableData.filter(item => {
                const itemId = item.trainingid.substring(0, 8); // 截取ID中的日期部分
                return itemId === id
            }).length + 1;

            return typeCount;
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const id = `train${year}${month}${day}`;
            const number = this.getNextNumber(id); // 递增的数字
            // 生成记录ID
            this.form.trainingid = `train${year}${month}${day}${number}`;
        },
        getSeedlings() {
            // 调用后台接口获取苗种数据
            this.$axios.post(this.$httpUrl + '/feedmsg/listPage', {})
                .then(response => {
                    console.log(response.data.data);
                    const dataArray = response.data.data;
                    console.log(dataArray);
                    this.seedlings = dataArray.map(item => ({
                        seedlingid: item.seedlingid,
                        seedlingname: item.seedlingname,
                        // 其他字段省略，如果需要其他字段也可以在这里添加
                    }));

                })
                .catch(error => {
                    console.error('获取苗种数据失败:', error);
                });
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
        // 更新库存总额方法
        // updateTotalValue() {s
        //     this.form.totalvalue = this.computedTotalValue;
        // },
        add() {
            //清空表单
            this.action = 'add';

            console.log(this.action)
            this.form = {
                trainingtime: '', // 日期时间字符串，或者使用 JavaScript 的 Date 对象
                trainingcontent: '',
                participants: [],
                speaker: ''
                // 其他字段
            },
                this.generateRecordId();
            this.centerDialogVisible = true;






        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    this.form.participants = this.form.participants.join(',');
                    if (this.action === 'update') {

                        this.doMod();
                    } else {

                        this.doSave();
                    }
                } else {
                    console.log('submit error')
                }
            });
        },
        doMod() {
            console.log(5);
            this.$axios.post(this.$httpUrl + '/traininginformation/update', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.centerDialogVisible = false;
                    this.loadPost()
                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
            })
        },
        doSave() {
            console.log(this.form);
            this.$axios.post(this.$httpUrl + '/traininginformation/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.centerDialogVisible = false;
                    this.loadPost()
                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
            })
        },
        mod(row) {
            console.log(row)
            this.action = 'update';
            this.form.trainingtime = row.trainingtime; // 日期时间字符串，或者使用 JavaScript 的 Date 对象
            this.form.trainingcontent = row.trainingcontent;
            // this.form.participants = row.participants;
            this.form.speaker = row.speaker;
            this.form.trainingid = row.trainingid;
            if (row.participants) {
                this.form.participants = row.participants.split(',');
            } else {
                // 如果为空，设置默认值
                this.form.participants = [];
            }
            // 其他字段，根据需要添加

            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/traininginformation/del?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '删除成功!',
                        type: 'success'
                    })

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
            this.$axios.get(this.$httpUrl + '/traininginformation/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/traininginformation/listPage', {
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
  