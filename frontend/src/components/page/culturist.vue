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
            <el-table-column prop="personid" label="人员编号" width="180" align="center">
            </el-table-column>
            <el-table-column prop="name" label="姓名" width="180" align="center">
            </el-table-column>
            <el-table-column prop="gender" label="性别" align="center">
            </el-table-column>
            <el-table-column prop="age" label="年龄" align="center">
            </el-table-column>
            <el-table-column prop="major" label="专业" align="center">
            </el-table-column>
            <el-table-column prop="education" label="学历" align="center">
            </el-table-column>
            <el-table-column prop="department" label="部门" align="center">
            </el-table-column>
            <el-table-column prop="position" label="职务" align="center">
            </el-table-column>
            <el-table-column prop="workexperience" label="工作年限" align="center">
            </el-table-column>

            <!-- 其他列根据实际需要进行调整 -->

            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.personid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>


        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-form-item label="人员编号">
                    <el-col :span="15">
                        <el-input v-model="form.personid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="姓名" prop="name">
                    <el-col :span="15">
                        <el-input v-model="form.name"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="性别" prop="gender">
                    <el-col :span="15">
                        <el-input v-model="form.gender"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="年龄" prop="age">
                    <el-col :span="15">
                        <el-input v-model.number="form.age"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="专业" prop="major">
                    <el-col :span="15">
                        <el-input v-model="form.major"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="学历" prop="education">
                    <el-col :span="15">
                        <el-input v-model="form.education"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="部门" prop="department">
                    <el-col :span="15">
                        <el-input v-model="form.department"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="职务" prop="position">
                    <el-col :span="15">
                        <el-input v-model="form.position"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="工作年限" prop="workexperience">
                    <el-col :span="15">
                        <el-input v-model.number="form.workexperience"></el-input>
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
            form: {
                personid: '',
                name: '',
                gender: '',
                age: '',
                major: '',
                education: '',
                department: '',
                position: '',
                workexperience: ''
            },

            rules: {
                name: [
                    { required: true, message: '请输入姓名', trigger: 'blur' }
                ],
                gender: [
                    { required: true, message: '请选择性别', trigger: 'change' }
                ],
                age: [
                    { required: true, message: '请输入年龄', trigger: 'blur' },
                    { type: 'number', message: '年龄必须为数字', trigger: 'blur' },
                    { min: 1, max: 150, message: '年龄必须在1到150之间', trigger: 'blur' }
                ],
                major: [
                    { required: true, message: '请输入专业', trigger: 'blur' }
                ],
                education: [
                    { required: true, message: '请输入学历', trigger: 'blur' }
                ],
                department: [
                    { required: true, message: '请输入部门', trigger: 'blur' }
                ],
                position: [
                    { required: true, message: '请输入职务', trigger: 'blur' }
                ],
                workexperience: [
                    { required: true, message: '请输入工作年限', trigger: 'blur' },
                    { type: 'number', message: '工作年限必须为数字', trigger: 'blur' },
                    { min: 0, max: 100, message: '工作年限必须在0到100之间', trigger: 'blur' }
                ]
            },

            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    computed: {
        // 计算属性，实时更新库存总额
        computedTotalValue() {
            const quantity = parseFloat(this.form.quantityinstock);
            const unitPrice = parseFloat(this.form.unitprice);
            return isNaN(quantity) || isNaN(unitPrice) ? 0 : (quantity * unitPrice).toFixed(2);


        },


    },
    watch: {

    },
    methods: {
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
        generateRecordId() {
            const maxIdNumber = this.findMaxFarmIdNumber(); // 查找已有的最大 farmid 中的数字

            // 生成记录ID，按顺序设置为 farm + 递增的数字
            const newFarmIdNumber = maxIdNumber + 1;
            this.form.personid = `p${String(newFarmIdNumber).padStart(2, '0')}`;
        },

        findMaxFarmIdNumber() {
            let maxIdNumber = 0;

            // 遍历 this.tableData 找到已有的最大 farmid 中的数字
            this.alldata.forEach(item => {
                const personid = item.personid;
                if (personid && personid.startsWith('p')) {
                    const number = parseInt(personid.substring(1));
                    if (!isNaN(number) && number > maxIdNumber) {
                        maxIdNumber = number;
                    }
                }
            });
            return maxIdNumber;
        },
        add() {
            //清空表单
            this.action = 'add';
            console.log(this.action)
            this.form = {
                name: '',
                gender: '',
                age: '',
                major: '',
                education: '',
                department: '',
                position: '',
                workexperience: ''
            },
                this.generateRecordId();
            this.centerDialogVisible = true;

        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    if (this.action === 'update') {
                        // 如果最后一条记录的 id 与新增的 id 相同，执行 doMod()
                        this.doMod();
                    } else {
                        // 否则，执行 doSave()
                        this.doSave();
                    }
                } else {
                    console.log('submit error')
                }
            });
        },
        doMod() {
            console.log(5);
            this.$axios.post(this.$httpUrl + '/culturist/update', this.form).then(res => res.data).then(res => {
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
            console.log(6);
            this.$axios.post(this.$httpUrl + '/culturist/save', this.form).then(res => res.data).then(res => {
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
            this.action = 'update',
                this.form.personid = row.personid;
            this.form.name = row.name;
            this.form.gender = row.gender;
            this.form.age = row.age;
            this.form.major = row.major;
            this.form.education = row.education;
            this.form.department = row.department;
            this.form.position = row.position;
            this.form.workexperience = row.workexperience;

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/culturist/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/culturist/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        getall() {
            this.$axios.post(this.$httpUrl + '/culturist/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                this.alldata = res.data;
                console.log('999999999999', this.alldata)
            })
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/culturist/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.searchKeyword,


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;
                this.getall();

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
  