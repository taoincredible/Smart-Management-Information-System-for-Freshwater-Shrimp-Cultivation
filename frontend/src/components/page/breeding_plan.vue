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
            <el-table-column prop="planid" label="计划编码" width="140" align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘名称" width="80" align="center">
            </el-table-column>
            <el-table-column prop="plandate" label="开始时间" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.plandate) }}
                </template>
            </el-table-column>
            <el-table-column prop="enddate" label="结束时间" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.enddate) }}
                </template>
            </el-table-column>
            <el-table-column prop="plantype" label="计划类型" align="center">
            </el-table-column>
            <el-table-column prop="material" label="物料" align="center">
            </el-table-column>
            <el-table-column prop="materialusage" label="用量" align="center">
            </el-table-column>
            <el-table-column prop="state" label="状态" align="center">
            </el-table-column>
            <el-table-column prop="methodordescription" label="备注" align="center">
            </el-table-column>

            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">

                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>

                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.planid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>

            </el-table-column>

        </el-table>

        <el-dialog title="编辑框" :visible.sync="centerDialogVisible" width="60%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="开始时间" prop="plandate">
                            <el-date-picker type="datetime" @change="handlDateChange($event)" v-model="form.plandate"
                                value-format="yyyy-MM-ddTHH:mm:ss" placeholder="点击选择日期">
                            </el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="结束时间" prop="enddate">
                            <el-date-picker type="datetime" v-model="form.enddate" value-format="yyyy-MM-ddTHH:mm:ss"
                                placeholder="点击选择日期">
                            </el-date-picker>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-form-item label="计划类型" prop="plantype">
                    <el-select v-model="form.plantype" placeholder="选择计划类型" @change="handleSelectChange($event)">
                        <el-option v-for="types in types" :key="types.typeid" :label="types.plantype"
                            :value="types.plantype"></el-option>
                    </el-select>
                </el-form-item>
                <el-form-item label="计划编号" prop="planid">
                    <el-col :span="8">
                        <el-input v-model="form.planid" :readonly="true"></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="虾塘编号" prop="pondid">
                    <el-col :span="18">
                        <el-checkbox-group v-if="tag" v-model="form.pondid">
                            <el-checkbox v-for="pond in ponds" :key="pond.pondid" :label="pond.pondname">{{ pond.pondname
                            }}</el-checkbox>
                        </el-checkbox-group>
                        <el-select v-else v-model="form.pondid" placeholder="请选择虾塘" @change="handlpondChange($event)">
                            <el-option v-for="pond in ponds" :key="pond.pondid" :label="pond.pondname"
                                :value="pond.pondname"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>

                <el-row>
                    <el-col :span="10">
                        <el-form-item label="池塘面积(亩)" prop="size" v-if="tag2">
                            <el-input v-model="form.size" readonly></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="参考单位用量" prop="dosage" v-if="tag5" label-width="120px">
                            <el-input v-model="form.dosage" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>



                <el-row>
                    <el-col :span="10">
                        <el-form-item label="青虾规格" prop="specification" v-if="tag3">
                            <el-select v-model="form.specification" placeholder="请选择青虾规格"
                                @change="handspecificationChange($event)">
                                <el-option label="虾苗小于1.2cm" value="虾苗小于1.2cm"></el-option>
                                <el-option label="成虾1.2cm-1.5cm" value="成虾1.2cm-1.5cm"></el-option>
                                <el-option label="成虾1.5cm-4cm" value="成虾1.5cm-4cm"></el-option>
                                <el-option label="成虾大于4cm" value="成虾大于4cm"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="日均投喂量" prop="feedingunit" label-width="100px" v-if="tag3">
                            <el-input v-model="form.feedingunit" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="物料" prop="material">
                            <el-select v-model="form.material" placeholder="选择物料" :disabled="disableFormElements"
                                @change="handldrugChange($event)">
                                <el-option v-for="wuliaodata in wuliaodata" :key="wuliaodata.id" :label="wuliaodata.name"
                                    :value="wuliaodata.name"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="用量" prop="materialusage">
                            <el-input v-model="form.materialusage" :disabled="disableFormElements"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- <el-form-item label="间隔天数" prop="intervaldays">
                    <el-col :span="5">
                        <el-input v-model.number="form.intervaldays"></el-input>
                    </el-col>
                </el-form-item> -->
                <el-form-item label="状态" prop="state">
                    <el-select v-model="form.state" placeholder="选择状态">
                        <el-option value="未完成">未完成</el-option>
                        <el-option value="已完成">已完成</el-option>
                    </el-select>
                </el-form-item>
                <el-form-item label="备注" prop="methodordescription">
                    <el-col :span="15">
                        <el-input v-model="form.methodordescription"></el-input>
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
import { mapState } from 'vuex';
export default {
    data() {
        return {
            action: '',
            tableData: [],
            size: '',
            tag: true,
            tag2: true,
            tag3: true,
            tag5: true,
            wuliaodata: [],
            ponds: [],
            tableData2: [],
            totalCount: '',
            disableFormElements: false,
            types: [],
            centerDialogVisible: false,
            form: {
                planid: '',
                pondid: [],
                plandate: '',
                enddate: '',
                plantype: '',
                rolename: '',
                material: '',
                materialusage: '',
                intervaldays: '',
                methodordescription: '',
                state: '',
                size: '',
                specification: '',
                feedingunit: '',
                currentmaterialusage: '',
                dosage: ''
            },
            date: '',
            rules: {
                plantype: [{ required: true, message: '请选择计划类型', trigger: 'change' }],
                planid: [{ required: true, message: '请输入计划编号', trigger: 'blur' }],
                // pondid: [{ required: true, type: 'array', min: 1, message: '请选择至少一个虾塘编号', trigger: 'change' }],
                plandate: [{ required: true, message: '请选择计划日期', trigger: 'change' }],
                enddate: [{ required: true, message: '请选择结束日期', trigger: 'change' }],

                intervaldays: [{ required: true, message: '请输入间隔天数', trigger: 'blur' }],
            },

            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0,
            currentpoid: '',
            currentspecification: '',
            currentfeedingunit: 0,
            currenttime: 1,
            currentplantype: '',
            tableData3: []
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
        handlDateChange(date) {
            // 创建一个新的Date对象，将日期字符串传递给构造函数
            const selectedDate = new Date(date);

            // 使用Date对象的方法获取年、月、日和小时
            const year = selectedDate.getFullYear();
            // 月份是从0开始计数的，所以要加1，并且如果月份或日期小于10，前面补0
            const month = String(selectedDate.getMonth() + 1).padStart(2, '0');
            const day = String(selectedDate.getDate()).padStart(2, '0');
            const hour = selectedDate.getHours();

            // 判断当前时间是上午还是下午
            const currenttime = hour < 12 ? 0.33 : 0.66;

            // 组合年、月和日成为 YYYY-MM-DD 格式的字符串
            const formattedDate = `${year}-${month}-${day}`;
            this.date = formattedDate;
            // 设置当前时间
            this.currenttime = currenttime;

            // 输出提取的年、月和日
            console.log(formattedDate); // 输出：2024-04-27
        },

        handspecificationChange(data) {
            if (this.form.plantype != '投喂') {
                return
            }
            const matchedItem = this.tableData2.find(item => item.plantype === '投喂');
            console.log('99999999999999999', matchedItem);
            if (matchedItem) {

                const materialusage = matchedItem.materialusage;
                console.log('34343434', materialusage);
                this.form.specification = matchedItem.specification
                if (data === "虾苗小于1.2cm") {
                    this.form.feedingunit = '0.5千克/每亩'
                    this.form.materialusage = this.form.size * 0.5 - this.currentmaterialusage;
                } else if (data === "成虾1.2cm-1.5cm") {
                    this.form.feedingunit = '1千克/每亩'
                    this.form.materialusage = this.form.size * 1 - this.currentmaterialusage;
                } else if (data === "成虾1.5cm-4cm") {
                    this.form.feedingunit = '1.5千克/每亩'
                    this.form.materialusage = this.form.size * 1.5 - this.currentmaterialusage;
                } else {
                    this.form.feedingunit = '2.5千克/每亩'
                    this.form.materialusage = this.form.size * 2.5 - this.currentmaterialusage;
                }
            } else {
                if (data === "虾苗小于1.2cm") {
                    this.form.feedingunit = '0.5千克/每亩'
                    this.form.materialusage = (this.form.size * 0.5 * this.currenttime).toFixed(2);

                } else if (data === "成虾1.2cm-1.5cm") {
                    this.form.feedingunit = '1千克/每亩'
                    this.form.materialusage = (this.form.size * 1 * this.currenttime).toFixed(2);

                } else if (data === "成虾1.5cm-4cm") {
                    this.form.feedingunit = '1.5千克/每亩'
                    this.form.materialusage = (this.form.size * 1.5 * this.currenttime).toFixed(2);
                } else {
                    this.form.feedingunit = '2.5千克/每亩'
                    this.form.materialusage = (this.form.size * 2.5 * this.currenttime).toFixed(2);
                }
                console.log("No matching plantype found.");
            }
            if (this.currentplantype != '投喂')
                return
            if (this.currenttime === 0.33) {
                this.form.methodordescription = '青虾规格:' + this.form.specification + ';' + '虾塘面积:' + this.form.size + '亩;日均投喂量:' + this.form.feedingunit + ';上午投喂量占1/3'

            } else {
                this.form.methodordescription = '青虾规格:' + this.form.specification + ';' + '虾塘面积:' + this.form.size + '亩;日均投喂量:' + this.form.feedingunit + ';下午投喂量占2/3'

            }
            if (this.currentplantype === '澄清水质' || this.currentplantype === '施肥' || this.currentplantype === '调水质' ||
                this.currentplantype === '防疾') {
                this.form.methodordescription = this.form.dosage
            }
        },
        handlpondChange(pondid) {
            if (this.form.plantype === '捕捞' || this.form.plantype === '整塘' || this.form.plantype === '投放' || this.form.plantype === '晒塘' || this.form.plantype === '水草种植'
                || this.form.plantype === '设备维护' || this.form.plantype === '设备维护') {
                return
            }

            const selectedPond = this.ponds.find(pond => pond.pondname === pondid);
            if (selectedPond) {
                this.form.size = selectedPond.size;
                this.form.materialusage = (parseFloat(this.form.size) * 20).toFixed(2);

            } else {
                this.form.size = ''; // 或者其他默认值，表示未找到相应的池塘
            }
            if (this.currentpoid === pondid) {
                console.log('1111111111111111111', pondid)
                this.form.specification = this.currentspecification;
                this.form.feedingunit = this.currentfeedingunit;
                if (this.form.specification === "虾苗小于1.2cm") {
                    const usage = parseFloat(this.form.size * 0.5 - this.currentmaterialusage);
                    this.form.materialusage = parseFloat(usage.toFixed(2));
                    console.log(this.form.size, this.currentmaterialusage, 0.5 * parseFloat(this.form.size) - parseFloat(parseFloat(this.currentmaterialusage)))
                } else if (this.form.specification === "成虾1.2cm-1.5cm") {
                    const usage = this.form.size * 1 - this.currentmaterialusage;
                    this.form.materialusage = parseFloat(usage.toFixed(2));
                } else if (this.form.specification === "成虾1.5cm-4cm") {
                    const usage = this.form.size * 1.5 - this.currentmaterialusage;
                    this.form.materialusage = parseFloat(usage.toFixed(2));
                } else {
                    const usage = this.form.size * 2.5 - this.currentmaterialusage;
                    this.form.materialusage = parseFloat(usage.toFixed(2));
                }
            }
            if (this.currentplantype != '投喂')
                return
            if (this.currenttime === 0.33) {
                this.form.methodordescription = '青虾规格:' + this.form.specification + ';' + '虾塘面积:' + this.form.size + '亩;日均投喂量:' + this.form.feedingunit + ';上午投喂量占1/3'

            } else {
                this.form.methodordescription = '青虾规格:' + this.form.specification + ';' + '虾塘面积:' + this.form.size + '亩;日均投喂量:' + this.form.feedingunit + ';下午投喂量占2/3'

            }
            if (this.currentplantype === '澄清水质' || this.currentplantype === '施肥' || this.currentplantype === '调水质' ||
                this.currentplantype === '防疾') {
                this.form.methodordescription = this.form.dosage
            }

        },
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
        },
        generatePlanId(data) {
            this.serachdate2();
            const currentDate = new Date();
            const year = currentDate.getFullYear();
            let month = '' + (currentDate.getMonth() + 1);
            let day = '' + currentDate.getDate();

            if (month.length < 2) month = '0' + month;
            if (day.length < 2) day = '0' + day;

            const formattedDate = [year, month, day].join('');

            const suffixMap = new Map([
                ['整塘', 'A'],
                ['晒塘', 'B'],
                ['进水', 'C'],
                ['水草种植', 'D'],
                ['调水质', 'E'],
                ['施肥', 'F'],
                ['虾苗入池', 'G'],
                ['采购', 'H'],
                ['投放', 'I'],
                ['投喂', 'J'],
                ['设备维护', 'K'],
                ['澄清水质', 'L'],
                ['防疾', 'M'],
                ['捕捞', 'N']
            ]);

            const suffix = suffixMap.get(data);

            // 查找匹配的计划ID
            let count = 1;
            let planId = formattedDate + suffix + count;
            while (this.tableData3.some(item => item.planid === planId)) {
                count++;
                planId = formattedDate + suffix + count;
            }

            return planId;
        },

        serachdate() {
            this.$axios.post(this.$httpUrl + '/farmingplan/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: this.date,
            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData2 = res.data;
                this.currentdate()
            })
        },
        serachdate2() {
            this.$axios.post(this.$httpUrl + '/farmingplan/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: '',
            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData3 = res.data;

            })
        },
        currentdate() {
            const matchedItem = this.tableData2.find(item => item.plantype === '投喂');
            if (matchedItem) {
                console.log('555555555555', matchedItem)
                this.currentpoid = matchedItem.pondid;
                this.currentspecification = matchedItem.specification;
                this.currentfeedingunit = matchedItem.feedingunit;
                this.currentmaterialusage = matchedItem.materialusage;
            } else {

                console.log("No matching plantype found.");
            }

        },
        handleSelectChange(data) {
            this.currentplantype = data;
            this.tag = true;

            console.log('77777777', data)

            if (data === '施肥' || data === '调水质' || data === '澄清水质' || data === '防疾') {
                this.tag = false;
                this.tag2 = true;
                this.tag3 = false;
                this.tag5 = true;
                this.disableFormElements = false;
                this.getdrug()
            } else if (data === '施肥' || data === '投喂') {
                if (data === '投喂') {
                    this.serachdate()
                    this.tag = false;
                    this.tag3 = true;
                    this.tag2 = true;
                    this.tag5 = true;
                    console.log('44444', this.tableData2);
                }
                this.disableFormElements = false;
                this.getfeed()
            } else if (data === '捕捞') {
                this.tag = false;
                this.tag2 = false;
                this.tag3 = false;
                this.tag5 = false;
            } else if (data === '虾苗入池') {
                this.tag = false;
                this.tag2 = true;
                this.tag3 = false;
                this.tag5 = true;
                this.form.dosage = '每亩0.7万尾~3万尾(10kg~20kg)'
                this.form.methodordescription = '每亩0.7万尾~3万尾(10kg~20kg)';

            } else {
                this.tag2 = false;
                this.tag3 = false;
                this.tag5 = false;
                this.disableFormElements = true; // 禁用表单元素
                this.form.material = '';
            }
            // 自动生成 planid
            this.form.planid = this.generatePlanId(data);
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
        handldrugChange(drugname) {

            console.log(this.currentplantype)
            if (this.currentplantype === '澄清水质' || this.currentplantype === '施肥' || this.currentplantype === '调水质' ||
                this.currentplantype === '防疾') {
                console.log(drugname)
                const foundDrug = this.wuliaodata.find(item => item.name === drugname);
                if (foundDrug) {
                    this.form.dosage = foundDrug.dosage;
                    this.form.methodordescription = this.form.dosage
                }
                const dosageString = this.form.dosage;
                const dosageNumber = parseFloat(dosageString.match(/\d+(\.\d+)?/)[0]);
                const usage = this.form.size * dosageNumber;
                this.form.materialusage = parseFloat(usage.toFixed(2));
            }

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
        getfeed() {
            this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {

                const dataArray = res.data;

                this.wuliaodata = dataArray.map(item => ({
                    id: item.feedingid,
                    name: item.feedingname,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));
                console.log('545454', this.wuliaodata);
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
        add() {
            this.tag = true;
            //清空表单
            // 重置表单数据
            this.form = {
                planid: '',
                pondid: [],
                plandate: '',
                enddate: '',
                plantype: '',
                rolename: '',
                material: '',
                materialusage: '',
                intervaldays: '',
                methodordescription: '',
                state: '未完成'
            };

            this.action = 'add';
            this.handleSelectChange();
            console.log(this.action)


            this.centerDialogVisible = true;

        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    if (this.tag === true) {
                        this.form.pondid = this.form.pondid.join(',');
                    }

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
            console.log(this.form);
            delete this.form.currentmaterialusage;
            delete this.form.dosage;
            this.$axios.post(this.$httpUrl + '/farmingplan/update', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    console.log('99999999999999999999999999999')
                    this.$store.commit('setwateraction', 2);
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
            this.$axios.post(this.$httpUrl + '/farmingplan/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$store.commit('setwateraction', 2);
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
            this.handleSelectChange();
            console.log(row)
            this.action = 'update',
                this.form.planid = row.planid;
            // 判断 row.pondid 是否为空
            if (this.tag === false) {
                if (row.pondid) {
                    this.form.pondid = row.pondid.split(',');
                } else {
                    // 如果为空，设置默认值
                    this.form.pondid = [];
                }
            } else {
                this.form.pondid = row.pondid;
            }

            const data = row.plantype;
            if (data === '进水' || data === '调水质' || data === '澄清水质' || data === '防疾') {
                this.disableFormElements = false;
                this.tag = false;
                this.getdrug()
            } else if (data === '施肥' || data === '投喂') {
                // if(data==='投喂'){
                //     this.tag=false;
                // }
                this.disableFormElements = false;
                this.getfeed()
            } else {
                this.disableFormElements = true; // 禁用表单元素
                this.form.material = '';
            }

            if (data === '施肥' || data === '调水质' || data === '澄清水质' || data === '防疾') {
                this.tag = false;
                this.tag2 = true;
                this.tag3 = false;
                this.tag5 = true;
            } else if (data === '施肥' || data === '投喂') {
                if (data === '投喂') {
                    this.tag = false;
                    this.tag3 = true;
                }
            } else if (data === '捕捞' || data === '整塘' || data === '投放' || data === '晒塘' || data === '水草种植'
                || data === '设备维护' || data === '设备维护') {
                this.tag = false;
                this.tag2 = false;
                this.tag3 = false;

            } else if (data === '虾苗入池') {
                this.wuliaodata = [{
                    name: '太湖一号',
                    id: '太湖一号'
                },
                {
                    name: '太湖二号',
                    id: '太湖二号'
                },
                {
                    name: '太湖三号',
                    id: '太湖三号'
                }]
                this.disableFormElements = false;
                this.tag = false;
                this.tag2 = true;
                this.tag5 = true;
                this.tag3 = false;
            } else {
                this.tag2 = false;
                this.tag3 = false;
            }
            this.form.plandate = row.plandate;
            this.form.enddate = row.enddate;
            this.form.plantype = row.plantype;
            this.form.rolename = row.rolename;
            this.form.material = row.material;
            this.form.state = row.state;
            this.form.materialusage = row.materialusage;
            this.form.intervaldays = row.intervaldays;
            this.form.size = row.size;
            this.form.specification = row.specification;
            this.form.feedingunit = row.feedingunit;
            this.form.currentmaterialusage = row.currentmaterialusage;
            this.form.methodordescription = row.methodordescription;
            console.log('44444444', this.form.pondid)
            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/farmingplan/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/farmingplan/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/farmingplan/listPage', {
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
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },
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
  