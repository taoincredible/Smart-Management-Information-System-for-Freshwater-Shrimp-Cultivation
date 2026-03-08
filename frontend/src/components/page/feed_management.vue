<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success" @click="qingkong">重置</el-button>

        </div>
        <el-table :data="tableData" height="90%" border style="width: 100%;font-size: 14px;">
            <el-table-column prop="feedingid" label="饲料编号" width="150" align="center">
            </el-table-column>
            <el-table-column prop="feedingname" label="饲料名称" width="200" align="center">
            </el-table-column>
            <el-table-column prop="totalquantity" label="总进货数量" align="center">
            </el-table-column>
            <el-table-column prop="stockquantity" label="库存数量" align="center">
            </el-table-column>
            <el-table-column prop="averageunitprice" label="库存单价" align="center">
            </el-table-column>
            <el-table-column prop="lastpurchasedate" label="饲料过期日期" align="center">
            </el-table-column>
            <el-table-column prop="totaltotalprice" label="库存总额" align="center">
            </el-table-column>
            <el-table-column prop="usedquantity" label="已使用数量" align="center">
            </el-table-column>

            <el-table-column prop="minstocklevel" label="最低警戒库存" width="80" align="center">
            </el-table-column>

            <el-table-column prop="operate" label="操作" width="150" align="center">
                <template slot-scope="scope">

                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>

                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.drugid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>

            </el-table-column>

        </el-table>

        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <!-- 第一行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="饲料编号" align="center" prop="feedingid">
                            <el-input v-model="form.feedingid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="饲料名称" prop="feedingname">
                            <el-input v-model="form.feedingname" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第二行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item align="center" label="总进货数量" prop="totalquantity">
                            <el-input v-model.number="form.totalquantity" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="库存数量" prop="stockquantity">
                            <el-input v-model.number="form.stockquantity" :readonly="true"></el-input>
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
                        <el-form-item align="center" label="过期日期" prop="lastpurchasedate">
                            <el-date-picker type="date" v-model="form.lastpurchasedate" value-format="yyyy-MM-dd"
                                placeholder="点击选择日期">
                            </el-date-picker>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第四行 -->
                <el-row>
                    <!-- <el-col :span="10">
                        <el-form-item align="center" label="库存总额" prop="totaltotalprice">
                            <el-input v-model="computedTotalValue" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col> -->
                    <el-col :span="11">
                        <el-form-item align="center" label="已使用数量" prop="usedquantity">
                            <el-input v-model.number="form.usedquantity" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第五行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item align="center" label="警戒库存" prop="minstocklevel">
                            <el-input-number v-model.number="form.minstocklevel"></el-input-number>
                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <!-- 这里添加第五行第二个字段 -->
                    </el-col>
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
            totalCount: '',
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            form: {
                feedingid: '', // 饲料编号
                feedingname: '', // 饲料名称
                totalquantity: 0, // 总进货数量
                stockquantity: 0, // 库存数量
                averageunitprice: 0, // 库存单价
                lastpurchasedate: '', // 饲料过期日期
                totaltotalprice: 0, // 库存总额
                usedquantity: 0, // 已使用数量
                minstocklevel: 0 // 最低警戒库存
            },
            rules: {
            
               
            lastpurchasedate: [
                { required: true, message: '请选择过期日期', trigger: 'change' }
            ],
            minstocklevel: [
                { required: true, message: '请输入最低警戒库存', trigger: 'blur' },
                { type: 'number', message: '最低警戒库存必须为数字值', trigger: 'blur' }
            ],
        
            useage: [
                { required: true, message: '请输入用途', trigger: 'blur' }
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
            this.form.totaltotalprice=(quantity * unitPrice).toFixed(2);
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
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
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


            if (this.form.inouttype) {
                this.generateRecordId();
            }


            // 从 sessionStorage 中获取当前用户信息
            const currentUser = JSON.parse(sessionStorage.getItem('CurUser'));
            console.log('9' + currentUser)
            // 判断 currentUser 是否存在以及是否包含角色名称
            if (currentUser && currentUser.fullname) {
                // 将角色名称赋值给 form.rolename
                this.form.rolename = currentUser.fullname;
            } else {
                // 如果无法获取到角色名称，可以进行默认处理或者提示用户
                // 这里演示默认值为 '未知角色'
                this.form.rolename = '未知角色';
            }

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
            this.$axios.post(this.$httpUrl + '/feedstock/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/feedstock/save', this.form).then(res => res.data).then(res => {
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
            this.form.feedingid = row.feedingid;
            this.form.feedingname = row.feedingname;
            this.form.totalquantity = row.totalquantity;
            this.form.stockquantity = row.stockquantity;
            this.form.averageunitprice = row.averageunitprice;
            this.form.lastpurchasedate = row.lastpurchasedate;
            // this.form.totaltotalprice = row.totaltotalprice;
            this.form.usedquantity = row.usedquantity;
            this.form.minstocklevel = row.minstocklevel;

            // 其他字段，根据需要添加

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/feedstock/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/feedstock/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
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
  