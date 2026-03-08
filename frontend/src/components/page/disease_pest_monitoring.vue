<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success" @click="qingkong">重置</el-button>
            <el-button size="small" type="primary" @click="add">新增</el-button>
            <el-button size="small" type="warning" @click="showDialog">病虫害预案管理</el-button>
            <el-dialog :visible.sync="dialogVisible" title="病虫害预案管理" width="1200px">

                <incidentplan />


                <div slot="footer">
                    <el-button @click="dialogVisible = false">关闭</el-button>
                </div>
            </el-dialog>
        </div>
        <el-table :data="tableData" height="90%" border style="font-size: 14px;">
            <el-table-column prop="recordid" label="记录ID" width="140" align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘ID" width="80" align="center">
            </el-table-column>
            <el-table-column prop="recordtime" label="记录时间" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.recordtime) }}
                </template>
            </el-table-column>
            <el-table-column prop="pestdiseasetype" label="病虫害类型" align="center">
            </el-table-column>
            <el-table-column prop="drugname" label="药品名称" align="center" width="140">
            </el-table-column>
            <el-table-column prop="treatmentmeasures" label="处理措施" align="center" width="140">
            </el-table-column>
            <el-table-column prop="ph" label="pH" width="80" align="center"></el-table-column>
            <el-table-column prop="temperature" label=" 温度(°C)" width="80" align="center"></el-table-column>
            <el-table-column prop="liquidlevel" label="液位" width="80" align="center"></el-table-column>
            <el-table-column prop="turbidity" label="浊度" width="80" align="center"></el-table-column>
            <el-table-column prop="dissolvedoxygen" label="溶解氧" width="80" align="center"></el-table-column>
            <!-- <el-table-column prop="remarks" label="用药状态" align="center">
            </el-table-column> -->



            <el-table-column prop="operate" label="操作" width="150" align="center">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.recordid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>

            </el-table-column>

        </el-table>

        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="60%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="记录ID" prop="recordid">
                            <el-input v-model="form.recordid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="记录时间" prop="recordtime">
                            <el-date-picker type="datetime" v-model="form.recordtime" value-format="yyyy-MM-ddTHH:mm:ss"
                                @change="handldateChange($event)" placeholder="点击选择日期"></el-date-picker>
                        </el-form-item>
                    </el-col>
                </el-row>

                <el-row>
                    <el-col :span="10">
                        <el-form-item label="虾塘编号" prop="pondid">
                            <el-select v-model="form.pondid" placeholder="请选择虾塘" @change="handlpondChange($event)">
                                <el-option v-for="ponds in ponds" :key="ponds.pondid" :label="ponds.pondname"
                                    :value="ponds.pondname"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>

                    <el-col :span="10">
                        <el-form-item label="池塘面积(亩)" prop="size">
                            <el-input v-model="form.size" readonly></el-input>
                        </el-form-item>
                    </el-col>

                </el-row>

                <el-row>
                    <el-col :span="10">
                        <el-form-item label="防治方案" prop="pestdiseasetype">
                            <el-select v-model="form.pestdiseasetype" placeholder="选择方案" @change="handldisChange($event)">
                                <el-option v-for="ponds in tableData2" :key="ponds.id" :label="ponds.name"
                                    :value="ponds.name"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="药品名称" prop="drugname">
                            <el-input v-model="form.drugname" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-form-item label="参考单位用量" prop="dosage" label-width="120px">
                    <el-col :span="8">
                        <el-input v-model="form.dosage" readonly></el-input>
                    </el-col>
                </el-form-item>



                <!-- <el-form-item label="影响范围" prop="impactscope">
                    <el-col :span="10">
                        <el-input v-model="form.impactscope"></el-input>
                    </el-col>
                </el-form-item>
           -->

                <el-row>
                    <el-col :span="5">
                        <el-form-item label="pH" prop="ph">
                            <el-input v-model="form.ph" readonly></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="5">
                        <el-form-item label="温度(°C)" prop="temperature">
                            <el-input v-model="form.temperature" readonly></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="5">
                        <el-form-item label="液位" prop="liquidlevel">
                            <el-input v-model="form.liquidlevel" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="5">
                        <el-form-item label="浊度" prop="turbidity">
                            <el-input v-model="form.turbidity" readonly></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="5">
                        <el-form-item label="溶解氧" prop="dissolvedoxygen">
                            <el-input v-model="form.dissolvedoxygen" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-form-item label="处理措施" prop="treatmentmeasures">
                    <el-col :span="15">
                        <el-input type="textarea" v-model="form.treatmentmeasures"></el-input>
                    </el-col>
                </el-form-item>
                <!-- <el-form-item label="用药状态" prop="remarks">
                    <el-col :span="5">
                        <el-input v-model="form.remarks" readonly></el-input>
                    </el-col>
                </el-form-item> -->


            </el-form>


            <span slot="footer" class="dialog-footer">
                <el-button @click="centerDialogVisible = false">取 消</el-button>
                <el-button type="primary" @click="save" v-if="use">确 定</el-button>
                <el-button type="primary" @click="save" v-if="!use">去用药</el-button>
            </span>
        </el-dialog>

        <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange" :current-page="pageNum"
            :page-sizes="[10, 15, 20, 25]" :page-size="pageSize" layout="total, sizes, prev, pager, next, jumper"
            :total="total">
        </el-pagination>

    </div>
</template>
  
<script>
import { mapState } from 'vuex';
import incidentplan from './incidentplan.vue'
export default {
    components: {
        incidentplan
    },
    data() {
        return {
            use: true,
            activeStep: 0, // 控制当前步骤的索引
            dialogVisible2: false, // 控制对话框显示与隐藏
            dialogWidth: '50%', // 设置对话框宽度
            dialogHeight: '60%', // 设置对话框高度
            dialogVisible: false, // 控制对话框显示与隐藏
            action: '',
            tableData: [],
            wuliaodata: [],
            tableData2: [],
            ponds: [],
            totalCount: '',
            disableFormElements: false,
            types: [],
            centerDialogVisible: false,
            form: {
                recordid: '',
                pondid: '',
                recordtime: '',
                pestdiseasetype: '',
                impactscope: '',
                treatmentmeasures: '',
                remarks: '',
                ph: '',
                temperature: '',
                liquidlevel: '',
                turbidity: '',
                dissolvedoxygen: ''
            },
            rules: {
                recordid: [
                    { required: true, message: '请输入记录ID', trigger: 'blur' }
                ],
                pondid: [
                    { required: true, message: '请选择虾塘ID', trigger: 'change' }
                ],
                recordtime: [
                    { required: true, message: '请选择记录时间', trigger: 'change' }
                ],
                impactscope: [
                    { required: true, message: '请输入影响范围', trigger: 'blur' }
                ],


            },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    computed: {
        ...mapState(['newox']),
        ...mapState(['newph']),
        ...mapState(['newtemp']),
        ...mapState(['newntu']),
        ...mapState(['newhigh']),

        ...mapState(['alarmopen']),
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
     
        handldateChange() {
            this.form.ph = this.newph;
            this.form.temperature = this.newtemp;
            this.form.liquidlevel = this.newhigh;
            this.form.turbidity = this.newntu;
            this.form.dissolvedoxygen = this.newox;
        },
        handldisChange(name) {
            const selectedPond = this.tableData2.find(pond => pond.name === name);
            if (selectedPond) {
                this.form.drugname = selectedPond.drugname;
                this.form.treatmentmeasures = selectedPond.otheractions;
                this.form.dosage =selectedPond.dosage;

            }
        },
        handlpondChange(pondid) {

            const selectedPond = this.ponds.find(pond => pond.pondname === pondid);
            if (selectedPond) {
                this.form.size = selectedPond.size;
                this.form.materialusage = (parseFloat(this.form.size) * 20).toFixed(2);

            } else {
                this.form.size = ''; // 或者其他默认值，表示未找到相应的池塘
            }
        },
        handup() {

        },
        handleCancel() {
            // 关闭对话框
            this.dialogVisible2 = false;
            // 重置步骤条到第一步
            this.activeStep = 0;
        },
        handleConfirm() {
            // 这里可以编写确认按钮的点击逻辑
            // 例如：提交表单数据、触发某个事件等
            console.log('确认按钮被点击');
            if (this.activeStep < 3) {
                this.activeStep++;
            } else {
                // 如果当前步骤已经是最后一步，则关闭对话框
                this.dialogVisible2 = false;
                // 重置步骤条到第一步
                this.activeStep = 0;
            }
            // // 关闭对话框
            // this.dialogVisible2 = false;
        },
        // 处理对话框关闭前的事件
        handleClose(done) {
            // 如果需要在对话框关闭前进行一些操作，可以在这里处理
            // 例如：数据校验、提示用户等
            done(); // 调用 done() 表示关闭对话框
        },
        showDialog() {
            this.dialogVisible = true; // 点击按钮时显示对话框
        },
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
        },
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },

        getPonds() {
            console.log('9999' + this.searchKeyword)
            this.$axios.post(this.$httpUrl + '/pondmg/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                const dataArray = res.data;
                this.ponds = dataArray.map(item => ({
                    pondid: item.pondid,
                    pondname: item.pondname,
                    size: item.size
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));
                console.log('545454', this.ponds);
            })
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
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));
                console.log('545454', this.ponds);
            })
        },
        getfeed() {
            this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {

                const dataArray = res.data;

                this.ponds = dataArray.map(item => ({
                    id: item.feedingid,
                    name: item.feedingname,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));
                console.log('545454', this.ponds);
            })
        },
        getPlan() {
            this.$axios.post(this.$httpUrl + '/farmingplanitems/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                console.log('8888888', res);
                const dataArray = res.data;

                this.types = dataArray.map(item => ({
                    typeid: item.typeid,
                    plantype: item.plantype,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));
                this.getPonds();
            })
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
            // 重置表单数据
            this.use = false;
            this.form = {
                recordid: '',
                pondid: [],
                recordtime: '',
                pestdiseasetype: '',
                impactscope: '',
                treatmentmeasures: '',
                remarks: '',
                ph: '',
                temperature: '',
                liquidlevel: '',
                turbidity: '',
                dissolvedoxygen: ''
            },
                this.action = 'add';
            this.generateRecordId()
            console.log(this.action)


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
            this.$axios.post(this.$httpUrl + '/pestdiseaserecord/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/pestdiseaserecord/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$store.commit('setwateraction', 4);
                    this.$router.push('medication')
                    this.$store.commit('setactiondata', this.form);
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
            this.generateRecordId();
            console.log(row)
            this.use = true;
            this.action = 'update',
                this.form.recordid = row.recordid;
            // 判断 row.pondid 是否为空

            this.form.pondid = row.pondid;

            this.form.recordtime = row.recordtime;
            this.form.pestdiseasetype = row.pestdiseasetype;
            this.form.impactscope = row.impactscope;
            this.form.treatmentmeasures = row.treatmentmeasures;
            this.form.remarks = row.remarks;
            this.form.ph = row.ph;
            this.form.temperature = row.temperature;
            this.form.liquidlevel = row.liquidlevel;
            this.form.turbidity = row.turbidity;
            this.form.dissolvedoxygen = row.dissolvedoxygen;

            console.log('44444444', this.form.pondid)
            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/pestdiseaserecord/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/pestdiseaserecord/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/pestdiseaserecord/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.searchKeyword,
            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;
                this.getPlan();

            })
        },
        loaddis() {
            this.$axios.post(this.$httpUrl + '/incidentplan/listPage', {
                pageSize: 999,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',
            }).then(res => res.data).then(res => {
                console.log(res);

                this.tableData2 = res.data.map(item => ({
                    id: item.planid,
                    name: item.planname,
                    drugname: item.drugname,
                    otheractions: item.otheractions,
                    dosage:item.dosage
                }));
            })
        }
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
        this.loaddis();

    },
    created() {
        // console.log('787878', this.alarmopen)
        // if (this.alarmopen) {
        //     this.$nextTick(() => {
        //         // 在下一个事件循环中打开对话框
        //         this.centerDialogVisible = true
        //         this.activeStep = 2;
        //     });
        // }
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  