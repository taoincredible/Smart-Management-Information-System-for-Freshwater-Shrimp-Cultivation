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
            <el-table-column prop="purchasebatchid" label="订单编号" width="140" align="center"></el-table-column>
            <el-table-column prop="purchasedate" label="采购日期" width="140" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.purchasedate) }}
                </template>
            </el-table-column>
            <el-table-column prop="suppliername" label="养殖户名称" width="150" align="center"> </el-table-column>
            <el-table-column prop="shrimpspecies" label="虾的品种" width="120" align="center"></el-table-column>
            <el-table-column prop="origin" label="产地" width="120" align="center"></el-table-column>
            <el-table-column prop="weight" label="重量(KG)" width="100" align="center"></el-table-column>
            <el-table-column prop="inspectiondate" label="检测日期" width="140" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.inspectiondate) }}
                </template>
            </el-table-column>
            <el-table-column prop="appearancecheck" label="外观检查" width="150" align="center"></el-table-column>
            <el-table-column prop="colorcheck" label="色泽检查" width="150" align="center"></el-table-column>
            <el-table-column prop="texturecheck" label="体表检查" width="150" align="center"></el-table-column>
            <el-table-column prop="musclecheck" label="肌肉检查" width="150" align="center"></el-table-column>
            <el-table-column prop="odorcheck" label="气味检查" width="150" align="center"></el-table-column>
            <el-table-column prop="chemicalcheck" label="化学检测" width="150" align="center"></el-table-column>
            <el-table-column prop="ispass" label="是否合格" width="100" align="center">
                <template slot-scope="scope">
                    <span v-if="scope.row.ispass">是</span>
                    <span v-else>否</span>
                </template>
            </el-table-column>
            <el-table-column prop="remarks" label="备注" width="150" align="center"></el-table-column>
            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.purchasebatchid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>


        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="65%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <!-- 第一行 -->
                <el-row>
                    <el-col :span="8">
                        <!-- 第一个字段 -->
                        <el-form-item label="采购批次编号" prop="purchasebatchid">
                            <el-input v-model="form.purchasebatchid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <!-- 第二个字段 -->
                        <el-form-item label="采购日期" prop="purchasedate">
                            <el-date-picker v-model="form.purchasedate" type="date" placeholder="选择日期"></el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <!-- 第三个字段 -->
                        <el-form-item label="养殖户" prop="suppliername">
                            <el-select v-model="form.suppliername" placeholder="请选择养殖户">
                                <el-option v-for="feeds in feeds" :key="feeds.companyname" :label="feeds.companyname"
                                    :value="feeds.companyname"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第二行 -->
                <el-row>
                    <el-col :span="8">
                        <!-- 第一个字段 -->
                        <el-form-item label="青虾种类" prop="shrimpspecies">
                            <el-select v-model="form.shrimpspecies" placeholder="青虾种类">
                                <el-option v-for="seeds in seeds" :key="seeds.seedlingname" :label="seeds.seedlingname"
                                    :value="seeds.seedlingname"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <!-- 第二个字段 -->
                        <el-form-item label="产地" prop="origin">
                            <el-input v-model="form.origin"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <!-- 第三个字段 -->
                        <el-form-item label="重量(KG)" prop="weight">
                            <el-input-number v-model.number="form.weight" controls-position="right" :min="0"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第三行 -->
                <el-row>
                    <el-col :span="8">
                        <!-- 第一个字段 -->
                        <el-form-item label="检测日期" prop="inspectiondate">
                            <el-date-picker v-model="form.inspectiondate" type="date" placeholder="选择日期"></el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <!-- 第二个字段 -->
                        <el-form-item label="外观检查" prop="appearancecheck">
                            <el-select v-model="form.appearancecheck" placeholder="请选择">
                                <el-option label="正常" value="正常"></el-option>
                                <el-option label="异常" value="异常"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <!-- 第三个字段 -->
                        <el-form-item label="色泽检查" prop="colorcheck">
                            <el-select v-model="form.colorcheck" placeholder="请选择">
                                <el-option label="正常" value="正常"></el-option>
                                <el-option label="异常" value="异常"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="8">
                        <el-form-item label="体表检查" prop="texturecheck">
                            <el-select v-model="form.texturecheck" placeholder="请选择">
                                <el-option label="正常" value="正常"></el-option>
                                <el-option label="异常" value="异常"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <!-- 第二个字段 -->
                    <el-col :span="8">
                        <el-form-item label="肌肉检查" prop="musclecheck">
                            <el-select v-model="form.musclecheck" placeholder="请选择">
                                <el-option label="正常" value="正常"></el-option>
                                <el-option label="异常" value="异常"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <!-- 第三个字段 -->
                    <el-col :span="8">
                        <el-form-item label="气味检查" prop="odorcheck">
                            <el-select v-model="form.odorcheck" placeholder="请选择">
                                <el-option label="正常" value="正常"></el-option>
                                <el-option label="异常" value="异常"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="化学检测" prop="chemicalcheck">
                            <el-select v-model="form.chemicalcheck" placeholder="请选择">
                                <el-option label="正常" value="正常"></el-option>
                                <el-option label="异常" value="异常"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="是否合格" prop="ispass">
                            <el-switch v-model="form.ispass" active-text="是" inactive-text="否"></el-switch>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-form-item label="备注" prop="remarks">
                    <el-col :span="15">
                        <el-input type="textarea" v-model="form.remarks"></el-input> </el-col>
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
            feeds: [],
            form: {
                purchasebatchid: '',
                purchasedate: '', // 日期字符串，或者使用 JavaScript 的 Date 对象
                suppliername: '',
                shrimpspecies: '',
                origin: '',
                weight: 0, // 默认值，根据实际情况调整
                inspectiondate: '', // 日期字符串，或者使用 JavaScript 的 Date 对象
                appearancecheck: '',
                colorcheck: '',
                texturecheck: '',
                musclecheck: '',
                odorcheck: '',
                chemicalcheck: '',
                ispass: false, // 默认值，根据实际情况调整
                remarks: ''
            },

            rules: {
                purchasebatchid: [ // 采购批次编号验证规则
                    { required: true, message: '请输入采购批次编号', trigger: 'blur' }
                    // 可以根据需要添加其他规则，比如长度限制等
                ],
                purchasedate: [ // 采购日期验证规则
                    { required: true, message: '请选择采购日期', trigger: 'change' }
                    // 这里的 trigger 可以根据需要修改，比如 'blur' 或者 'change'
                ],
                suppliername: [ // 养殖户验证规则
                    { required: true, message: '请选择养殖户', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                shrimpspecies: [ // 青虾种类验证规则
                    { required: true, message: '请选择青虾种类', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                origin: [ // 产地验证规则
                    { required: true, message: '请输入产地', trigger: 'blur' }
                    // 可以根据需要添加其他规则
                ],
                weight: [ // 重量验证规则
                    { required: true, message: '请输入重量', trigger: 'blur' },
                    // 可以根据需要添加其他规则
                ],
                inspectiondate: [ // 检测日期验证规则
                    { required: true, message: '请选择检测日期', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                appearancecheck: [ // 外观检查验证规则
                    { required: true, message: '请选择外观检查结果', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                colorcheck: [ // 色泽检查验证规则
                    { required: true, message: '请选择色泽检查结果', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                texturecheck: [ // 体表检查验证规则
                    { required: true, message: '请选择体表检查结果', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                musclecheck: [ // 肌肉检查验证规则
                    { required: true, message: '请选择肌肉检查结果', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                odorcheck: [ // 气味检查验证规则
                    { required: true, message: '请选择气味检查结果', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                chemicalcheck: [ // 化学检测验证规则
                    { required: true, message: '请选择化学检测结果', trigger: 'change' }
                    // 可以根据需要添加其他规则
                ],
                remarks: [ // 备注验证规则
                    // 可以根据需要添加规则，如最大长度等
                ]
            },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0,
            seeds: []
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
        this.getseeds();
        this.getfeeds();
    },
    watch: {

    },
    methods: {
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
                purchasebatchid: '',
                purchasedate: '', // 日期字符串，或者使用 JavaScript 的 Date 对象
                suppliername: '',
                shrimpspecies: '',
                origin: '',
                weight: 0, // 默认值，根据实际情况调整
                inspectiondate: '', // 日期字符串，或者使用 JavaScript 的 Date 对象
                appearancecheck: '',
                colorcheck: '',
                texturecheck: '',
                musclecheck: '',
                odorcheck: '',
                chemicalcheck: '',
                ispass: false, // 默认值，根据实际情况调整
                remarks: ''
            },
                //清空表单
                this.action = 'add';
            console.log(this.action)


            this.centerDialogVisible = true;

            this.generateRecordId()




        },
        getNextNumber(id) {


            // 使用过滤器查找数据中日期相同的记录数量
            const typeCount = this.tableData.filter(item => {
                const itemId = item.purchasebatchid.substring(0, 8); // 截取ID中的日期部分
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
            this.form.purchasebatchid = `PB${year}${month}${day}${number}`;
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
            this.$axios.post(this.$httpUrl + '/shrimpquality/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/shrimpquality/save', this.form).then(res => res.data).then(res => {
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
            this.form.purchasebatchid = row.purchasebatchid;
            this.form.purchasedate = row.purchasedate;
            this.form.suppliername = row.suppliername;
            this.form.shrimpspecies = row.shrimpspecies;
            this.form.origin = row.origin;
            this.form.weight = row.weight;
            this.form.inspectiondate = row.inspectiondate;
            this.form.appearancecheck = row.appearancecheck;
            this.form.colorcheck = row.colorcheck;
            this.form.texturecheck = row.texturecheck;
            this.form.musclecheck = row.musclecheck;
            this.form.odorcheck = row.odorcheck;
            this.form.chemicalcheck = row.chemicalcheck;
            this.form.ispass = row.ispass;
            this.form.remarks = row.remarks;


            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },

        del(id) {

            this.$axios.delete(this.$httpUrl + '/shrimpquality/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/shrimpquality/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/shrimpquality/listPage', {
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
  