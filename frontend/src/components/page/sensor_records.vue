<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success">重置</el-button>
            <el-button size="small" type="primary" @click="add">新增</el-button>
            <el-select v-model="selectedOption" placeholder="请选择虾塘" style="width: 120px;"  @change="handleSelectChange($event)">
                <el-option v-for="ponds in ponds" :key="ponds.pondid" :label="ponds.pondname"
                :value="ponds.pondid"></el-option>
            </el-select>
        </div>
        <el-table :data="tableData" height="90%" border style="font-size: 14px;">
            <!-- <el-table-column prop="id" label="水质信息ID" width="140">
            </el-table-column> -->
            <el-table-column prop="monitoringtime" label="监测时间" align="center"  width="150" >
                <template slot-scope="scope">
                    {{ formatDate(scope.row.monitoringtime) }}
                </template>
            </el-table-column>
            <el-table-column prop="ph" label="水温" align="center">
            </el-table-column>
            <el-table-column prop="dissolvedoxygen" label="pH值"  align="center">
            </el-table-column>
            <el-table-column prop="electricalconductivity" label="溶解氧"  align="center">
            </el-table-column>
            <el-table-column prop="turbidity" label="电导率"  align="center">
            </el-table-column>
            <el-table-column prop="permanganateindex" label="浊度"  align="center">
            </el-table-column>
            <el-table-column prop="ammonianitrogen" label="高锰酸盐指数"  align="center">
            </el-table-column>
            <el-table-column prop="totalphosphorus" label="氨氮"  align="center">
            </el-table-column>
            <el-table-column prop="totalnitrogen" label="总磷"  align="center">
            </el-table-column>
            <el-table-column prop="chlorophyll" label="总氮"  align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘编号"  align="center">
            </el-table-column>
            <el-table-column prop="operate" label="操作" width="150"  align="center">
                <template slot-scope="scope">

                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>

                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.id)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>

            </el-table-column>
        </el-table>


        <el-dialog title="新增" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">

                <el-form-item label="ID" prop="id">
                    <el-col :span="15">
                        <el-input v-model="form.id" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="监测时间" prop="monitoringtime">
                    <el-col :span="15">
                        <el-date-picker v-model="form.monitoringtime" type="datetime" placeholder="选择日期时间"></el-date-picker>
                    </el-col>
                </el-form-item>
            
            
            
                <el-form-item label="水温" prop="ph">
                    <el-col :span="15">
                        <el-input v-model="form.ph"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="PH值" prop="dissolvedoxygen">
                    <el-col :span="15">
                        <el-input v-model="form.dissolvedoxygen"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="溶解氧" prop="electricalconductivity">
                    <el-col :span="15">
                        <el-input v-model="form.electricalconductivity"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="电导率" prop="turbidity">
                    <el-col :span="15">
                        <el-input v-model="form.turbidity"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="浊度" prop="permanganateindex">
                    <el-col :span="15">
                        <el-input v-model="form.permanganateindex"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="高锰酸钾盐指数" prop="ammonianitrogen">
                    <el-col :span="15">
                        <el-input v-model="form.ammonianitrogen"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="氨氮" prop="totalphosphorus">
                    <el-col :span="15">
                        <el-input v-model="form.totalphosphorus"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="总磷" prop="totalnitrogen">
                    <el-col :span="15">
                        <el-input v-model="form.totalnitrogen"></el-input>
                    </el-col>
                </el-form-item>
            
                <el-form-item label="总氮" prop="chlorophyll">
                    <el-col :span="15">
                        <el-input v-model="form.chlorophyll"></el-input>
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
            selectedOption:'',
            tableData: [],
            totalCount: '',
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                id: '', // 记录ID
                sectionname: '', // 虾塘名称
                monitoringtime: '', // 监测时间，日期时间字符串，或者使用 JavaScript 的 Date 对象
                waterqualitycategory: '', // 水质类别
                ph: '', // pH值
                dissolvedoxygen: '', // 溶解氧
                electricalconductivity: '', // 电导率
                turbidity: '', // 浊度
                permanganateindex: '', // 高锰酸盐指数
                ammonianitrogen: '', // 氨氮
                totalphosphorus: '', // 总磷
                totalnitrogen: '', // 总氮
                chlorophyll: '', // 叶绿素
                // 其他字段
            },

            rules: {
                drugname: [
                    { required: true, message: '药品名称不能为空' },
                ],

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
        handleSelectChange(data) {
            console.log('9999999999999',data)
            this.$axios.post(this.$httpUrl + '/waterqualitymonitoring/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: data
            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;

            })
    },
        getPonds() {
            console.log('9999'+this.searchKeyword)
            this.$axios.post(this.$httpUrl + '/pondmg/listPage', {
                pageSize:999,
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
            this.$nextTick(() => {
                this.resetForm();
            });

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
            this.$axios.post(this.$httpUrl + '/waterqualitymonitoring/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/waterqualitymonitoring/save', this.form).then(res => res.data).then(res => {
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
            this.form.id = row.id; // 记录ID
         
            this.form.monitoringtime = row.monitoringtime; // 监测时间
            this.form.waterqualitycategory = row.waterqualitycategory; // 水质类别
            this.form.ph = row.ph; // pH值
            this.form.dissolvedoxygen = row.dissolvedoxygen; // 溶解氧
            this.form.electricalconductivity = row.electricalconductivity; // 电导率
            this.form.turbidity = row.turbidity; // 浊度
            this.form.permanganateindex = row.permanganateindex; // 高锰酸盐指数
            this.form.ammonianitrogen = row.ammonianitrogen; // 氨氮
            this.form.totalphosphorus = row.totalphosphorus; // 总磷
            this.form.totalnitrogen = row.totalnitrogen; // 总氮
            this.form.chlorophyll = row.chlorophyll; // 叶绿素
            this.form.remarks = row.remarks; // 备注

            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/waterqualitymonitoring/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/waterqualitymonitoring/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/waterqualitymonitoring/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.selectedOption,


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
  