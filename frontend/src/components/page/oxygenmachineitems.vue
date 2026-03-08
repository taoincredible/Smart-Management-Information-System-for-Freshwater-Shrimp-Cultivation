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
            <el-table-column prop="recordid" label="记录ID" width="140" align="center">
            </el-table-column>
            <el-table-column prop="id" label="增氧机ID" width="140" align="center">
            </el-table-column>
            <el-table-column prop="brand" label="品牌" align="center">
            </el-table-column>
            <el-table-column prop="model" label="型号" align="center">
            </el-table-column>
            <el-table-column prop="maintenancetime" label="记录时间" width="120" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.maintenancetime) }}
                </template>
            </el-table-column>
            <el-table-column prop="maintenancecontent" label="保养内容" align="center">
            </el-table-column>

            <el-table-column prop="repaircontent" label="维修内容" align="center">
            </el-table-column>
            <el-table-column prop="responsibleperson" label="负责人" align="center">
            </el-table-column>

            <!-- 其他字段根据需要添加 -->

            <el-table-column prop="operate" label="操作" width="150" align="center">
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
                <el-form-item label="记录ID" prop="recordid">
                    <el-col :span="10">
                        <el-input v-model="form.recordid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="增氧机ID" prop="id">
                    <el-col :span="15">

                        <el-select v-model="form.id" placeholder="选择设备" @change="handChange($event)">
                            <el-option v-for="seeds in seeds" :key="seeds.id" :label="seeds.id"
                                :value="seeds.id"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>
                <el-form-item label="品牌" prop="brand">
                    <el-col :span="10">
                        <el-input v-model="form.brand" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="型号" prop="model">
                    <el-col :span="10">
                        <el-input v-model="form.model" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="保养时间" prop="maintenancetime">
                    <el-col :span="15">
                        <el-date-picker v-model="form.maintenancetime" type="date" placeholder="选择日期"></el-date-picker>
                    </el-col>
                </el-form-item>
                <el-form-item label="保养内容" prop="maintenancecontent">
                    <el-col :span="10">
                        <el-select v-model="form.maintenancecontent" placeholder="选择项目">
                            <el-option label="清洁和润滑齿轮和传动系统" value="清洁和润滑齿轮和传动系统"></el-option>
                            <el-option label="检查和更换润滑油" value="检查和更换润滑油"></el-option>
                            <el-option label="检查电路连接和控制面板状态" value="检查电路连接和控制面板状态"></el-option>
                            <el-option label="清理电机风扇和冷却系统" value="清理电机风扇和冷却系统"></el-option>
                            <el-option label="检查传感器工作状态" value="检查传感器工作状态"></el-option>
                            <el-option label="检查和紧固连接线和电线" value="检查和紧固连接线和电线"></el-option>
                            <el-option label="清洁和维护投饵器和投饵系统" value="清洁和维护投饵器和投饵系统"></el-option>
                            <el-option label="检查部件磨损情况" value="检查部件磨损情况"></el-option>
                            <el-option label="系统性能测试" value="系统性能测试"></el-option>
                            <el-option label="其他保养内容" value="其他保养内容"></el-option>
                        </el-select>

                    </el-col>
                </el-form-item>

                <el-form-item label="维修内容" prop="repaircontent">
                    <el-col :span="10">
                        <el-select v-model="form.repaircontent" placeholder="选择项目">
                            <el-option label="电路故障" value="电路故障"></el-option>
                            <el-option label="机械故障" value="机械故障"></el-option>
                            <el-option label="润滑油漏" value="润滑油漏"></el-option>
                            <el-option label="电机故障" value="电机故障"></el-option>
                            <el-option label="齿轮损坏" value="齿轮损坏"></el-option>
                            <el-option label="控制面板故障" value="控制面板故障"></el-option>
                            <el-option label="传感器故障" value="传感器故障"></el-option>
                            <el-option label="连接线断裂" value="连接线断裂"></el-option>
                            <el-option label="按钮失灵" value="按钮失灵"></el-option>
                            <el-option label="其他维修内容" value="其他维修内容"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>
                <el-form-item label="负责人" prop="responsibleperson">
                    <el-col :span="5">
                        <el-input v-model="form.responsibleperson"></el-input>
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
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            seeds: [],
            form: {
                recordid: '',
                id: '', // 增氧机ID
                model: '',
                brand: '',
                equipmentname: '', // 设备名称（型号）
                maintenancetime: '', // 保养时间
                maintenancecontent: '', // 保养内容
                repairtime: '', // 维修时间
                repaircontent: '', // 维修内容
                responsibleperson: '', // 负责人
                // 其他字段
            },

            rules: {
                recordid: [{ required: true, message: '请输入记录ID', trigger: 'blur' }],
                id: [{ required: true, message: '请选择增氧机ID', trigger: 'change' }],
                brand: [{ required: true, message: '请选择品牌', trigger: 'change' }],
                model: [{ required: true, message: '请选择型号', trigger: 'change' }],
                maintenancetime: [{ required: true, message: '请选择保养时间', trigger: 'change' }],
            
                responsibleperson: [{ required: true, message: '请输入负责人', trigger: 'blur' }]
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
        handChange(id) {
            console.log(id)
            const seed = this.seeds.find(seed => seed.id === id);
            console.log(seed)
            this.form.brand = seed.brand;
            this.form.model = seed.model;
        },
        getSeeds() {
            console.log('9999' + this.searchKeyword)
            this.$axios.post(this.$httpUrl + '/aerationmachine/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                console.log(res);
                const dataArray = res.data;

                this.seeds = dataArray.map(item => ({
                    id: item.id,
                    brand: item.brand,
                    model: item.model
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));

            })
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
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const type = this.form.inouttype;
            const number = this.getNextNumber(type); // 递增的数字

            // 生成记录ID
            this.form.recordid = `InOut${year}${month}${day}${type}${number}`;
        },
        getNextNumber(type) {

            const typeCount = this.tableData.filter(item => item.inouttype === type).length + 1;
            return typeCount;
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
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');

            const today = `${year}${month}${day}`;
            const existingIds = this.tableData
                .filter(record => record.recordid.startsWith(today))
                .map(record => parseInt(record.recordid.slice(-2)));

            let number = 1;
            if (existingIds.length > 0) {
                number = Math.max(...existingIds) + 1;
            }

            // 生成记录ID
            this.form.recordid = `${today}${String(number).padStart(2, '0')}`;
        },
        add() {
            //清空表单
            this.action = 'add';
            console.log(this.action)
            this.form={
                recordid: '',
                id: '', // 增氧机ID
                model: '',
                brand: '',
                equipmentname: '', // 设备名称（型号）
                maintenancetime: '', // 保养时间
                maintenancecontent: '', // 保养内容
                repairtime: '', // 维修时间
                repaircontent: '', // 维修内容
                responsibleperson: '', // 负责人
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
            this.$axios.post(this.$httpUrl + '/aerationmachineitems/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/aerationmachineitems/save', this.form).then(res => res.data).then(res => {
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
            this.form.id = row.id;
            this.form.equipmentname = row.equipmentname;
            this.form.brand=row.brand;
            this.form.model=row.model;
            this.form.recordid=row.recordid;
            this.form.maintenancetime = row.maintenancetime;
            this.form.maintenancecontent = row.maintenancecontent;
            this.form.repairtime = row.repairtime;
            this.form.repaircontent = row.repaircontent;
            this.form.responsibleperson = row.responsibleperson;
            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/aerationmachineitems/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/aerationmachineitems/listPage', {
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

    },
    beforeMount() {
        this.loadPost()
        this.getSeeds()
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  