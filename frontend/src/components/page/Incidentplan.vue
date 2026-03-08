<template>
    <div style="height: 100%;">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success">重置</el-button>
            <el-button size="small" type="primary" @click="add">新增</el-button>
        </div>
        <el-table :data="tableData" height="400px" border style="font-size: 14px;" :row-style="{ height: '0' }"
            :cell-style="{ padding: '3px' }" :header-cell-style="{ background: '#eef1f6', color: '#606266' }">
            <el-table-column prop="planid" label="预案ID" width="100" align="center"></el-table-column>
            <el-table-column prop="planname" label="预案名称" width="100" align="center"></el-table-column>
            <el-table-column prop="drugid" label="药品ID" width="100" align="center"></el-table-column>
            <el-table-column prop="drugname" label="药品名称" width="150" align="center"></el-table-column>
            <el-table-column prop="dosage" label="单位用量" align="center"></el-table-column>
            <el-table-column prop="otheractions" label="其他措施" align="center" width="350"></el-table-column>
           
         -->
            <el-table-column prop="operate" label="操作" width="150" align="center">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.planid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>



        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">

                <el-form-item label="预案ID" prop="planid">
                    <el-col :span="15">
                        <el-input v-model="form.planid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>

                <el-form-item label="预案名称" prop="planname">
                    <el-col :span="15">
                        <el-input v-model="form.planname"></el-input>
                    </el-col>
                </el-form-item>

                <el-form-item label="药品ID" prop="drugid">
                    <el-col :span="15">
                        <el-input v-model="form.drugid"></el-input>
                    </el-col>
                </el-form-item>

                <el-form-item label="药品名称" prop="drugname">
                    <el-col :span="15">
                        <el-select v-model="form.drugname" placeholder="选择药品" @change="handldrugChange($event)">
                            <el-option v-for="wuliaodata in wuliaodata" :key="wuliaodata.id" :label="wuliaodata.name"
                                :value="wuliaodata.name"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>

                <el-form-item label="参考单位用量" prop="dosage" label-width="120px">
                    <el-col :span="8">
                        <el-input v-model="form.dosage" readonly></el-input>
                    </el-col>
                </el-form-item>


                <el-form-item label="其他措施" prop="otheractions">
                    <el-col :span="15">
                     
                        <el-input type="textarea" v-model="form.otheractions" :rows="3" autosize></el-input>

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
            form: {
                planid: "", // 对应 Java 类中的 planid
                planname: "", // 对应 Java 类中的 planname
                drugid: "", // 对应 Java 类中的 drugid
                drugname: "", // 对应 Java 类中的 drugname
                emergencysupplies: "", // 对应 Java 类中的 emergencysupplies
                otheractions: "", // 对应 Java 类中的 otheractions
                description: "" // 对应 Java 类中的 description
            },


            rules: {
              

                quantityinstock: [
                    { required: true, message: '库存数量不能为空' },
                    { type: 'number', message: '库存数量必须为数字值' }
                ],
                unitprice: [
                    { required: true, message: '单价不能为空' },
                    { type: 'number', message: '单价必须为数字值' }
                ],
                expirydate: [
                    { required: true, message: '日期不能为空' },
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
    },
    watch: {

    },
    methods: {
        handldrugChange(drugname) {
            const foundDrug = this.wuliaodata.find(item => item.name === drugname);
            if (foundDrug) {
                this.form.dosage = foundDrug.dosage;
                this.form.methodordescription = this.form.dosage
                this.form.drugid =  foundDrug.id;
            }
            const dosageString = this.form.dosage;
            const dosageNumber = parseFloat(dosageString.match(/\d+(\.\d+)?/)[0]);
            const usage = this.form.size * dosageNumber;
            this.form.materialusage = parseFloat(usage.toFixed(2));


        },
        getdrug() {
            this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                const dataArray = res.data;
                this.wuliaodata = dataArray.map(item => ({
                    id: item.drugid,
                    name: item.drugname,
                    dosage: item.dosage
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
                planid: "", // 对应 Java 类中的 planid
                planname: "", // 对应 Java 类中的 planname
                drugid: "", // 对应 Java 类中的 drugid
                drugname: "", // 对应 Java 类中的 drugname
                emergencysupplies: "", // 对应 Java 类中的 emergencysupplies
                otheractions: "", // 对应 Java 类中的 otheractions
                description: "" // 对应 Java 类中的 description
            }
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
            this.$axios.post(this.$httpUrl + '/incidentplan/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/incidentplan/save', this.form).then(res => res.data).then(res => {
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
            this.form.planid = row.planid; // 记录ID
            this.form.planname = row.planname; // 监测时间
            this.form.drugid = row.drugid; // 水温
            this.form.drugname = row.drugname; // pH值
            this.form.emergencysupplies = row.emergencysupplies; // 溶解氧
            this.form.dosage = row.dosage; // 电导率
            this.form.otheractions = row.otheractions; // 电导率
            this.form.description = row.description; // 浊度
            this.form.remarks = row.remarks; // 高锰酸盐指数
            // 其他字段，根据需要添加
            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/incidentplan/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/incidentplan/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/incidentplan/listPage', {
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
        this.getdrug()
    }

}
</script>
  
<style scoped></style>
  