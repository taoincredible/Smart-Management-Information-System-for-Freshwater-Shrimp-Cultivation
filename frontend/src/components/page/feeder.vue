<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success" @click="qingkong">重置</el-button>
            <el-button size="small" type="primary" @click="add">新增</el-button>
        </div>
        <el-table :data="tableData" height="90%" border style="font-size: 14px;">
            <el-table-column prop="id" label="投饵机ID" width="80" align="center">
            </el-table-column>
            <el-table-column prop="equipmenttype" label="设备类型" width="100" align="center">
            </el-table-column>
            <el-table-column prop="brand" label="品牌" align="center">
            </el-table-column>
            <el-table-column prop="model" label="型号" align="center">
            </el-table-column>
            <el-table-column prop="bincapacity" label="仓库容量(L)" align="center">
            </el-table-column>
            <el-table-column prop="maxfeedrate" label="最大喂食量(KG)" align="center">
            </el-table-column>
            <el-table-column prop="feedingarea" label="投放面积(亩)" align="center">
            </el-table-column>
            <el-table-column prop="feedsectorangle" label="投放扇形角度" align="center">
            </el-table-column>
            <el-table-column prop="power" label="功率(W)" align="center">
            </el-table-column>
            <el-table-column prop="voltage" label="电压(V)" align="center">
            </el-table-column>
            <el-table-column prop="manufacturingdate" label="生产日期" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.manufacturingdate) }}
                </template>
            </el-table-column>

            <!-- 其他字段根据需要添加 -->

            <el-table-column prop="operate" label="操作" width="150"  align="center">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.id)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>


        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-form-item label="设备ID" prop="id">
                    <el-col :span="15">
                        <el-input v-model="form.id" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="设备类型" prop="equipmenttype">
                    <el-select v-model="form.equipmenttype" placeholder="请选择">
                        <!-- 根据实际情况添加和修改 el-option -->
                        <el-option label="全自动投饵机" value="全自动投饵机"></el-option>
                        <el-option label="半自动投饵机" value="半自动投饵机"></el-option>
                        <el-option label="智能投饵机" value="智能投饵机"></el-option>
                    </el-select>
                </el-form-item>
                <el-form-item label="品牌" prop="brand">
                    <el-col :span="15">
                        <el-input v-model="form.brand"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="型号" prop="model">
                    <el-col :span="15">
                        <el-input v-model="form.model"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="仓库容量" prop="bincapacity">
                    <el-col :span="15">
                        <el-input-number v-model.number="form.bincapacity" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="最大喂食量" prop="maxfeedrate">
                    <el-col :span="15">
                        <el-input-number v-model.number="form.maxfeedrate" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="投放面积" prop="feedingarea">
                    <el-col :span="15">
                        <el-input-number v-model.number="form.feedingarea" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="投放扇形角度" prop="feedsectorangle">
                    <el-col :span="15">
                        <el-input-number v-model.number="form.feedsectorangle" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="功率" prop="power">
                    <el-col :span="15">
                        <el-input-number v-model.number="form.power" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="电压" prop="voltage">
                    <el-col :span="15">
                        <el-input-number v-model.number="form.voltage" controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="生产日期" prop="manufacturingdate">
                    <el-col :span="15">
                        <el-date-picker v-model="form.manufacturingdate" type="date" placeholder="选择日期"></el-date-picker>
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
            totalCount: '',
            data:[],
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                id: '', // 投饵机基本信息管理表中对应的字段名
                equipmenttype: '', // 投饵机基本信息管理表中对应的字段名
                brand: '', // 投饵机基本信息管理表中对应的字段名
                model: '', // 投饵机基本信息管理表中对应的字段名
                bincapacity: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                maxfeedrate: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                feedingarea: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                feedsectorangle: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                power: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                voltage: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                manufacturingdate: '', // 投饵机基本信息管理表中对应的字段名
                rolename: '', // 投饵机基本信息管理表中对应的字段名
                shrimpcount: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                shrimptype: '', // 投饵机基本信息管理表中对应的字段名
                remarks: '',
                // 其他字段
            },
            rules: {
            equipmenttype: [{ required: true, message: '请选择设备类型', trigger: 'blur' }],
            brand: [{ required: true, message: '请输入品牌', trigger: 'blur' }],
            model: [{ required: true, message: '请输入型号', trigger: 'blur' }],
            bincapacity: [{ required: true, message: '请输入仓库容量', trigger: 'blur' }],
            maxfeedrate: [{ required: true, message: '请输入最大喂食量', trigger: 'blur' }],
            feedingarea: [{ required: true, message: '请输入投放面积', trigger: 'blur' }],
            feedsectorangle: [{ required: true, message: '请输入投放扇形角度', trigger: 'blur' }],
            power: [{ required: true, message: '请输入功率', trigger: 'blur' }],
            voltage: [{ required: true, message: '请输入电压', trigger: 'blur' }],
            manufacturingdate: [{ type: 'date', required: true, message: '请选择生产日期', trigger: 'change' }]
        },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,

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
    },
    props: {
        data: Array, // 假设你的 data 是数组类型
        total: Number, // 接收 total 属性
    },
    watch: {

    },
    methods: {
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
        },
        search() {
            // 触发事件，将参数传递给父组件
            this.$emit('search', {
                searchKeyword: this.searchKeyword,
                pageSize: this.pageSize,
                pageNum: this.pageNum
            });
        },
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

            const number = this.getNextNumber(); // 递增的数字

            // 生成记录ID
            this.form.id = `p${number}`;
        },
        getNextNumber() {
            // 提取所有ID中的数字部分
            const numbers = this.data.map(item => parseInt(item.id.slice(1)));
            // 找到最大的数字
            console.log('0000',numbers)
            const maxNumber = Math.max(...numbers.filter(number => !isNaN(number)));
            // 返回最大数字加1，如果没有有效数字，则返回1
            return isNaN(maxNumber) ? 1 : maxNumber + 1;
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
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()}`;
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
                id: '', // 投饵机基本信息管理表中对应的字段名
                equipmenttype: '', // 投饵机基本信息管理表中对应的字段名
                brand: '', // 投饵机基本信息管理表中对应的字段名
                model: '', // 投饵机基本信息管理表中对应的字段名
                bincapacity: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                maxfeedrate: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                feedingarea: 0, // 
                feedsectorangle: 0, // 
                power: 0, // 默认值，
                voltage: 0, // 默认值，
                manufacturingdate: '', // 投饵机基本信息管理表中对应的字段名
                rolename: '', // 投饵机基本信息管理表中对应的字段名
                shrimpcount: 0, // 默认值，可以根据实际情况调整，投饵机基本信息管理表中对应的字段名
                shrimptype: '', // 投饵机基本信息管理表中对应的字段名
                remarks: '',
                // 其他字段
            },
                this.generateRecordId()
            this.centerDialogVisible = true;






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
            this.$axios.post(this.$httpUrl + '/feedermachine/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/feedermachine/save', this.form).then(res => res.data).then(res => {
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
            this.form.id = row.id; // 投饵机基本信息管理表中对应的字段名
            this.form.equipmenttype = row.equipmenttype; // 投饵机基本信息管理表中对应的字段名
            this.form.brand = row.brand; // 投饵机基本信息管理表中对应的字段名
            this.form.model = row.model; // 投饵机基本信息管理表中对应的字段名
            this.form.bincapacity = row.bincapacity; // 如果 bincapacity 是整数或浮点数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.maxfeedrate = row.maxfeedrate; // 如果 maxfeedrate 是整数或浮点数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.feedingarea = row.feedingarea; // 如果 feedingarea 是整数或浮点数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.feedsectorangle = row.feedsectorangle; // 如果 feedsectorangle 是整数或浮点数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.power = row.power; // 如果 power 是整数或浮点数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.voltage = row.voltage; // 如果 voltage 是整数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.manufacturingdate = row.manufacturingdate; // 投饵机基本信息管理表中对应的字段名
            this.form.rolename = row.rolename; // 投饵机基本信息管理表中对应的字段名
            this.form.shrimpcount = row.shrimpcount; // 如果 shrimpcount 是整数类型，可以直接赋值；如果是其他类型，需要进行类型转换
            this.form.shrimptype = row.shrimptype; // 投饵机基本信息管理表中对应的字段名
            this.form.remarks = row.remarks; // 投饵机基本信息管理表中对应的字段名
            // 其他字段的赋值

            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/feedermachine/del?id=' + id).then(res => res.data).then(res => {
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
        loadPost() {
            this.$axios.post(this.$httpUrl + '/feedermachine/listPage', {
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
        },
        getall() {
            this.$axios.post(this.$httpUrl + '/feedermachine/listPage', {
                pageSize:999,
                pageNum: 1,
                // 搜索参数
                searchKeyword:''
            }).then(res => res.data).then(res => {
                console.log(res);
                this.data = res.data;
             
              

            })
        }
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
        this.getall()
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  