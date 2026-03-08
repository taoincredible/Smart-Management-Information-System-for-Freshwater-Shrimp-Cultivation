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
            <el-table-column prop="farmid" label="养殖场ID" width="80" align="center">
            </el-table-column>
            <el-table-column prop="companyname" label="公司名称" width="150" align="center">
            </el-table-column>
            <el-table-column prop="basicinfo" label="基本信息" align="center" width="180">
            </el-table-column>
            <el-table-column prop="phonenumber" label="电话" align="center">
            </el-table-column>
            <el-table-column prop="legalrepresentative" label="法定代表人" align="center">
            </el-table-column>
            <el-table-column prop="address" label="地址" align="center" width="150">
            </el-table-column>
            <el-table-column prop="useraccount" label="用户账号" align="center">
            </el-table-column>
            <el-table-column prop="userid" label="用户id" align="center">
            </el-table-column>
            <el-table-column prop="totalponds" label="塘数" align="center">
            </el-table-column>
            <el-table-column prop="totalpondarea" label="池塘总面积(亩)" align="center">
            </el-table-column>
            <!-- Add other columns as needed -->
            <el-table-column prop="operate" label="操作" width="150" align="center">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.farmid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>

        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-form-item label="养殖场ID" prop="farmid">
                    <el-col :span="15">
                        <el-input v-model="form.farmid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="公司名称" prop="companyname">
                    <el-col :span="15">
                        <el-input v-model="form.companyname"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="基本信息" prop="basicinfo">
                    <el-col :span="15">
                        <el-input type="textarea" v-model="form.basicinfo"></el-input>
                    </el-col>
                </el-form-item>

                <el-form-item label="电话" prop="phonenumber">
                    <el-col :span="15">
                        <el-input v-model="form.phonenumber"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="法定代表人" prop="legalrepresentative">
                    <el-col :span="15">
                        <el-input v-model="form.legalrepresentative"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="地址" prop="address">
                    <el-col :span="15">
                        <el-input v-model="form.address"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="用户账号" prop="useraccount">
                    <el-col :span="15">
                        <el-input v-model="form.useraccount"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="用户id" prop="userid">
                    <el-col :span="15">
                        <el-input v-model="form.userid"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="塘数" prop="totalponds">
                    <el-col :span="15">
                        <el-input-number :min="0" v-model.number="form.totalponds" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="池塘总面积" prop="totalpondarea">
                    <el-col :span="15">
                        <el-input-number   :min="0" v-model.number="form.totalpondarea" controls-position="right"></el-input-number>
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
            alldata: [],
            totalCount: '',
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                userid: '', // 养殖场ID
                companyname: '', // 公司名称
                basicinfo: '', // 基本信息
                phonenumber: '', // 电话
                legalrepresentative: '', // 法定代表人
                address: '', // 地址
                useraccount: '', // 用户账号
                totalponds: 0, // 塘数，默认值，可以根据实际情况调整
                totalpondarea: 0, // 池塘总面积，默认值，可以根据实际情况调整
                useraccount: '',
                farmid: ''
                // 其他字段
            },
            rules: {
                companyname: [
                    { required: true, message: '请输入公司名称', trigger: 'blur' }
                ],
                basicinfo: [
                    { required: true, message: '请输入基本信息', trigger: 'blur' }
                ],
                phonenumber: [
                    { required: true, message: '请输入电话', trigger: 'blur' },
                    { pattern: /^[0-9]{11}$/, message: '电话号码必须为11位数字', trigger: 'blur' }
                ],
                legalrepresentative: [
                    { required: true, message: '请输入法定代表人', trigger: 'blur' }
                ],
                address: [
                    { required: true, message: '请输入地址', trigger: 'blur' }
                ],
                useraccount: [
                    { required: true, message: '请输入用户账号', trigger: 'blur' }
                ],
                userid: [
                    { required: true, message: '请输入用户ID', trigger: 'blur' }
                ],
                totalponds: [
                    { required: true, message: '请输入塘数', trigger: 'blur' },
               
                ],
                totalpondarea: [
                    { required: true, message: '请输入池塘总面积', trigger: 'blur' },
                 
                ]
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
        this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
            pageSize: 999,
            pageNum: 1,
            searchKeyword: ""
        }).then(res => res.data).then(res => {
            this.alldata = res.data;
        })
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

        handleInoutTypeChange() {
            this.generateRecordId();
        },
        generateRecordId() {
            const maxIdNumber = this.findMaxFarmIdNumber(); // 查找已有的最大 farmid 中的数字

            // 生成记录ID，按顺序设置为 farm + 递增的数字
            const newFarmIdNumber = maxIdNumber + 1;
            this.form.farmid = `farm${String(newFarmIdNumber).padStart(3, '0')}`;
        },

        findMaxFarmIdNumber() {
            let maxIdNumber = 0;

            // 遍历 this.tableData 找到已有的最大 farmid 中的数字
            this.alldata.forEach(item => {
                const farmId = item.farmid;
                if (farmId && farmId.startsWith('farm')) {
                    const number = parseInt(farmId.substring(4));
                    if (!isNaN(number) && number > maxIdNumber) {
                        maxIdNumber = number;
                    }
                }
            });
            return maxIdNumber;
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

            this.centerDialogVisible = true;

            this.form = {
                id: '', // 养殖场ID
                companyname: '', // 公司名称
                basicinfo: '', // 基本信息
                phonenumber: '', // 电话
                legalrepresentative: '', // 法定代表人
                address: '', // 地址
                useraccount: '', // 用户账号
                totalponds: 0, // 塘数，默认值，可以根据实际情况调整
                totalpondarea: 0, // 池塘总面积，默认值，可以根据实际情况调整
                useraccount: ''
                // 其他字段
            }
            this.generateRecordId();



        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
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
            this.$axios.post(this.$httpUrl + '/fishfarm/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/fishfarm/save', this.form).then(res => res.data).then(res => {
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
            this.form.userid = row.userid;
            this.form.companyname = row.companyname;
            this.form.basicinfo = row.basicinfo;
            this.form.phonenumber = row.phonenumber;
            this.form.legalrepresentative = row.legalrepresentative;
            this.form.address = row.address;
            this.form.useraccount = row.useraccount;
            this.form.totalponds = row.totalponds;
            this.form.totalpondarea = row.totalpondarea;
            this.form.farmid = row.farmid;
            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/fishfarm/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/fishfarm/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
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
  