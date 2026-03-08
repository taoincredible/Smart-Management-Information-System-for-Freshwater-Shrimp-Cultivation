<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success" @click="qingkong">重置</el-button>
        </div>
        <el-table :data="tableData" height="90%" border style="font-size: 14px;">
            <el-table-column align="center" prop="drugid" label="药品编号" width="80"></el-table-column>
            <el-table-column align="center" prop="drugname" label="药品名称" width="180"></el-table-column>
            <el-table-column align="center" prop="totalquantity" label="入库数量"></el-table-column>
            <el-table-column align="center" prop="stockquantity" label="库存数量">
            </el-table-column>
            <el-table-column align="center" prop="averageunitprice" label="库存单价"></el-table-column>
            <el-table-column align="center" prop="totaltotalprice" label="库存总额"></el-table-column>
            <el-table-column align="center" prop="lastpurchasedate" label="药品过期日期"></el-table-column>
            <el-table-column align="center" prop="minstocklevel" label="最低警戒库存"></el-table-column>
            <el-table-column align="center" prop="usedquantity" label="已使用数量"></el-table-column>
            <el-table-column align="center" prop="useage" label="用途"></el-table-column>
            <!-- <el-table-column align="center" prop="useage" label="用途"></el-table-column> -->
            <el-table-column align="center"  prop="operate" label="操作" width="150">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.drugid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>


        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="55%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <!-- 第一行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="药品编号" align="center" prop="drugid">
                            <el-input v-model="form.drugid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="药品名称" prop="drugname">
                            <el-input v-model="form.drugname" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第二行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item align="center" label="入库数量" prop="totalquantity">
                            <el-input v-model="form.totalquantity" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="库存数量" prop="stockquantity">

                            <el-input v-model="form.stockquantity" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第三行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item align="center" label="库存单价" prop="averageunitprice">
                            <el-input v-model="form.averageunitprice" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="库存总额">
                            <el-input v-model="computedTotalValue" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第四行 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item align="center" label="过期日期" prop="lastpurchasedate">
                            <el-date-picker type="date" v-model="form.lastpurchasedate" value-format="yyyy-MM-dd"
                                placeholder="点击选择日期">
                            </el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item align="center" label="警戒库存" prop="minstocklevel">
                            <el-input-number v-model.number="form.minstocklevel"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第五行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item align="center" label="已使用数量" prop="usedquantity">
                            <el-input v-model="form.usedquantity" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                    <!-- <el-col :span="12">
                        <el-form-item align="center" label="用途" prop="useage">
                            <el-input v-model="form.useage"></el-input>
                        </el-form-item>
                    </el-col> -->
                </el-row>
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
            warningArray: [],
            totalCount: '',
            centerDialogVisible: false,
            form: {
                drugid: '',
                drugname: '',
                totalquantity: '', // 修改字段名称
                stockquantity: '', // 修改字段名称
                averageunitprice: '', // 修改字段名称
                expirydate: '',
                minstocklevel: '', // 添加字段
                usedquantity: '',
                totaltotalprice: '',
                useage: ''
            },

            rules: {
            
               
                lastpurchasedate: [
                    { required: true, message: '请选择过期日期', trigger: 'change' }
                ],
                minstocklevel: [
                    { required: true, message: '请输入最低警戒库存', trigger: 'blur' },
                    { type: 'number', message: '最低警戒库存必须为数字值', trigger: 'blur' }
                ],
            
                // useage: [
                //     { required: true, message: '请输入用途', trigger: 'blur' }
                // ]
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
            const quantity = parseFloat(this.form.stockquantity);
            const unitPrice = parseFloat(this.form.averageunitprice);
            return isNaN(quantity) || isNaN(unitPrice) ? 0 : (quantity * unitPrice).toFixed(2);
        },
        computedStockQuantity() {
            // 在这里计算库存数量，例如：
            return this.form.totalquantity - this.form.usedquantity;
        },
    },
    watch: {

    },
    methods: {
        takelevel(data) {
            // 获取当前时间
            const currentDateTime = new Date();

            // 格式化为后端所需的字符串格式（假设后端需要的格式为 'YYYY-MM-DD'）
            const formattedDateTime = `${currentDateTime.getFullYear()}-${(currentDateTime.getMonth() + 1).toString().padStart(2, '0')}-${currentDateTime.getDate().toString().padStart(2, '0')}`;

            data.forEach(item => {
                if (item.stockquantity <= item.minstocklevel) {
                    this.warningArray.push({
                        warningname: item.drugname,
                        stockquantity: item.stockquantity,
                        alertlevel: item.minstocklevel,
                        warningtime: formattedDateTime,
                        // companyname:
                        // farmid:
                    });
                }
            });
            console.log('99989787878787878', this.warningArray)
            this.$axios.post(this.$httpUrl + '/warningtable/saveall', this.warningArray).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '预警保存成功!',
                        type: 'success'
                    })

                } else {
                    this.$message({
                        message: '预警保存失败!',
                        type: 'error'
                    })
                }
            })

        },
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
        },
        UpdateDrugStock() {
            this.$axios.post(this.$httpUrl + '/drugin/execute-stored-procedure1')
                .then(res => {
                    console.log(res);
                    if (res.status === 200) {
                        this.loadPost()
                        this.$message({
                            message: '存储过程执行成功!',
                            type: 'success'
                        })
                    } else {
                        this.$message({
                            message: '存储过程执行失败!',
                            type: 'error'
                        })
                    }
                })
                .catch(error => {
                    console.error('存储过程执行出错:', error);
                    this.$message({
                        message: '存储过程执行出错，请查看控制台日志获取更多信息。',
                        type: 'error'
                    })
                });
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
            const nextId = this.totalCount + 1;
            // 格式化药品ID（假设有一个前缀，如“drug”和填充零）
            this.form.drugid = 'drug' + nextId;
        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    console.log('9090', this.form)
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
            this.$axios.post(this.$httpUrl + '/drugstock/update', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.centerDialogVisible = false;
                    this.UpdateDrugStock();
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
            this.$axios.post(this.$httpUrl + '/drugstock/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.centerDialogVisible = false;
                    this.UpdateDrugStock();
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
                this.form.drugid = row.drugid;
            this.form.drugname = row.drugname;
            this.form.lastpurchasedate = row.lastpurchasedate; // 修改为最近进货日期
            this.form.stockquantity = row.stockquantity;
            this.form.minstocklevel = row.minstocklevel;
            this.form.totalquantity = row.totalquantity; // 修改为总库存数量
            this.form.averageunitprice = row.averageunitprice; // 修改为平均库存单价
            this.form.useage = row.useage;
            this.form.totaltotalprice = row.totaltotalprice;
            this.form.usedquantity = row.usedquantity;

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/drugstock/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/drugstock/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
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
  