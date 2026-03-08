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
            <el-table-column prop="signingid" label="签约编号" width="140" align="center"></el-table-column>
            <el-table-column prop="farmername" label="养殖户" width="120" align="center"></el-table-column>
            <el-table-column prop="farmerid" label="负责人" width="100" align="center"></el-table-column>
            <el-table-column prop="signingdate" label="签订日期" width="120" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.signingdate) }}
                </template>
            </el-table-column>
            <el-table-column prop="contractstartdate" label="合同起始日期" width="140" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.contractstartdate) }}
                </template>
            </el-table-column>
            <el-table-column prop="contractenddate" label="合同结束日期" width="140" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.contractenddate) }}
                </template>
            </el-table-column>
            <el-table-column prop="shrimpspecies" label="虾的品种" width="120" align="center"></el-table-column>
            <el-table-column prop="deliveryquantity" label="交付数量(KG)" width="100" align="center"></el-table-column>
            <el-table-column prop="deliveryperiod" label="交付周期" width="120" align="center"></el-table-column>
            <el-table-column prop="purchaseprice" label="收购价(元/KG)" width="100" align="center"></el-table-column>
            <el-table-column prop="totalamount" label="总价款" width="100" align="center"></el-table-column>
            <el-table-column prop="paymentmethod" label="付款方式" width="120" align="center"></el-table-column>
            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.signingid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>


        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="35%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-form-item label="签约编号" prop="signingid">
                    <el-col :span="6">
                        <el-input v-model="form.signingid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="养殖户" prop="farmername">
                    <el-select v-model="form.farmername" placeholder="请选择养殖户" @change="handleInoutTypeChange($event)">
                        <el-option v-for="feeds in feeds" :key="feeds.companyname" :label="feeds.companyname"
                            :value="feeds.companyname"></el-option>
                    </el-select>
                </el-form-item>
                <el-form-item label="负责人" prop="farmerid">
                    <el-col :span="8">
                        <el-input v-model.number="form.farmerid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="签订日期" prop="signingdate">
                    <el-col :span="10">
                        <el-date-picker v-model="form.signingdate" type="date" placeholder="选择日期"
                            style="width: 100%;"></el-date-picker>
                    </el-col>
                </el-form-item>
                <el-form-item label="合同起始日期" prop="contractstartdate">
                    <el-col :span="10">
                        <el-date-picker v-model="form.contractstartdate" type="date" placeholder="选择日期"
                            style="width: 100%;"></el-date-picker>
                    </el-col>
                </el-form-item>
                <el-form-item label="结束日期" prop="contractenddate">
                    <el-col :span="10">
                        <el-date-picker v-model="form.contractenddate" type="date" placeholder="选择日期"
                            style="width: 100%;"></el-date-picker>
                    </el-col>
                </el-form-item>
                <el-form-item label="虾的品种" prop="shrimpspecies">

                    <el-col :span="10">
                        <el-select v-model="form.shrimpspecies" placeholder="青虾种类">
                            <el-option v-for="seeds in seeds" :key="seeds.seedlingname" :label="seeds.seedlingname"
                                :value="seeds.seedlingname"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>
                <el-form-item label="交付数量" prop="deliveryquantity">
                    <el-col :span="15">
                        <el-input-number :min="0" v-model.number="form.deliveryquantity" controls-position="right"
                            @change="calculateTotalAmount"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="交付周期" prop="deliveryperiod">
                    <el-col :span="10">
                        <el-select v-model="form.deliveryperiod">
                            <el-option label="每天" value="每天"></el-option>
                            <el-option label="每周" value="每周"></el-option>
                            <el-option label="每月" value="每月"></el-option>
                            <el-option label="每季度" value="每季度"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>
                <el-form-item label="收购价" prop="purchaseprice">
                    <el-col :span="15">
                        <el-input-number :min="0" @change="calculateTotalAmount" v-model.number="form.purchaseprice"
                            controls-position="right"></el-input-number>
                    </el-col>
                </el-form-item>
                <el-form-item label="总价款" prop="totalamount">
                    <el-col :span="10">
                        <el-input v-model.number="form.totalamount" controls-position="right" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="付款方式" prop="paymentmethod">
                    <el-col :span="10">
                        <el-select v-model="form.paymentmethod">
                            <el-option label="支付宝" value="支付宝"></el-option>
                            <el-option label="微信" value="微信"></el-option>
                            <el-option label="银行转账" value="银行转账"></el-option>
                        </el-select>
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
            feeds: [],
            seeds: [],
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                signingid: '',
                farmername: '',
                farmerid: '',
                signingdate: '', // 日期字符串或 JavaScript Date 对象
                contractstartdate: '', // 日期字符串或 JavaScript Date 对象
                contractenddate: '', // 日期字符串或 JavaScript Date 对象
                shrimpspecies: '',
                deliveryquantity: 0, // 默认值，可以根据实际情况调整
                deliveryperiod: '',
                purchaseprice: 0, // 默认值，可以根据实际情况调整
                totalamount: 0, // 默认值，可以根据实际情况调整
                paymentmethod: '',
                contractphoto: ''
            },


            rules: {
                farmername: [
                    { required: true, message: '请选择养殖户', trigger: 'change' }
                ],
                farmerid: [
                    { required: true, message: '请输入负责人', trigger: 'blur' }
                ],
                signingdate: [
                    { required: true, message: '请选择签订日期', trigger: 'change' }
                ],

                shrimpspecies: [
                    { required: true, message: '请选择虾的品种', trigger: 'change' }
                ],
                deliveryquantity: [
                    { required: true, message: '请输入交付数量', trigger: 'change' },

                ],
                deliveryperiod: [
                    { required: true, message: '请选择交付周期', trigger: 'change' }
                ],
                purchaseprice: [
                    { required: true, message: '请输入收购价', trigger: 'change' },

                ],
                totalamount: [
                    { required: true, message: '请输入总价款', trigger: 'change' },

                ],
                paymentmethod: [
                    { required: true, message: '请选择付款方式', trigger: 'change' }
                ],
                contractenddate: [
                    { required: true, message: '请选择合同结束日期', trigger: 'change' },
                    {
                        validator: (rule, value, callback) => {
                            if (value && this.form.contractstartdate) {
                                const startDate = new Date(this.form.contractstartdate);
                                const endDate = new Date(value);
                                if (endDate <= startDate) {
                                    callback(new Error('结束日期必须大于开始日期'));
                                } else {
                                    callback();
                                }
                            } else {
                                callback();
                            }
                        },
                        trigger: 'change'
                    }
                ],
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
        this.getfeeds();
    },
    watch: {

    },
    methods: {
        calculateTotalAmount() {
            // 计算总价款
            this.form.totalamount = this.form.deliveryquantity * this.form.purchaseprice;
        },
        getseeds() {
            this.$axios.post(this.$httpUrl + '/feedmsg/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                const dataArray = res.data;

                // 使用 reduce 方法进行分组汇总
                const groupedSeeds = dataArray.reduce((acc, item) => {
                    if (!acc[item.seedlingname]) {
                        acc[item.seedlingname] = 0;
                    }
                    acc[item.seedlingname] += 1; // 假设这里是要统计每种青虾的数量
                    return acc;
                }, {});

                // 将分组汇总后的数据转换为数组形式
                this.seeds = Object.keys(groupedSeeds).map(seedlingname => ({
                    seedlingname,
                    count: groupedSeeds[seedlingname]
                }));
            });
        },
        getfeeds() {
            this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                this.getseeds();
                console.log('999' + res);
                const dataArray = res.data;
                this.feeds = dataArray.map(item => ({
                    companyname: item.companyname,
                    legalrepresentative: item.legalrepresentative,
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

        handleInoutTypeChange(id) {
            this.form.farmerid = (this.feeds.find(item => item.companyname === id)).legalrepresentative;
            if (this.action === 'update') {
                return
            }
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
            this.form = {
                signingid: '',
                farmername: '',
                farmerid: '',
                signingdate: '', // 日期字符串或 JavaScript Date 对象
                contractstartdate: '', // 日期字符串或 JavaScript Date 对象
                contractenddate: '', // 日期字符串或 JavaScript Date 对象
                shrimpspecies: '',
                deliveryquantity: 0, // 默认值，可以根据实际情况调整
                deliveryperiod: '',
                purchaseprice: 0, // 默认值，可以根据实际情况调整
                totalamount: 0, // 默认值，可以根据实际情况调整
                paymentmethod: '',
                contractphoto: ''
            }


            //清空表单
            this.action = 'add';
            console.log(this.action)
            this.centerDialogVisible = true;
            this.generateRecordId()
        },
        getNextNumber(id) {


            // 使用过滤器查找数据中日期相同的记录数量
            const typeCount = this.tableData.filter(item => {
                const itemId = item.signingid.substring(0, 8); // 截取ID中的日期部分
                return itemId === id
            }).length + 1;

            return typeCount;
        },

        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const id = `SM${year}${month}${day}`;
            const number = this.getNextNumber(id); // 递增的数字
            // 生成记录ID
            this.form.signingid = `SM${year}${month}${day}${number}`;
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
            this.$axios.post(this.$httpUrl + '/signingmanagement/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/signingmanagement/save', this.form).then(res => res.data).then(res => {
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
            console.log(row);
            this.action = 'update';
            this.form.signingid = row.signingid;
            this.form.farmername = row.farmername;
            this.form.farmerid = row.farmerid;
            this.form.signingdate = row.signingdate; // 如果 row.signingdate 是日期时间字符串，或者使用 JavaScript 的 Date 对象
            this.form.contractstartdate = row.contractstartdate;
            this.form.contractenddate = row.contractenddate;
            this.form.shrimpspecies = row.shrimpspecies;
            this.form.deliveryquantity = row.deliveryquantity;
            this.form.deliveryperiod = row.deliveryperiod;
            this.form.purchaseprice = row.purchaseprice;
            this.form.totalamount = row.totalamount;
            this.form.paymentmethod = row.paymentmethod;
            this.form.contractphoto = row.contractphoto;
            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },

        del(id) {

            this.$axios.delete(this.$httpUrl + '/signingmanagement/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/signingmanagement/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/signingmanagement/listPage', {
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
  