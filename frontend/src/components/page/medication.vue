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
            <el-table-column prop="medicationid" label="用药批次" width="180" align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘编号" width="80" align="center">
            </el-table-column>
            <el-table-column prop="medicationtime" label="用药时间" align="center" width="160">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.medicationtime) }}
                </template>
            </el-table-column>
            <el-table-column prop="rolename" label="操作人" align="center">
            </el-table-column>
            <el-table-column prop="medicationname" label="药品名称" align="center">
            </el-table-column>
            <el-table-column prop="size" label="虾塘面积(亩)" align="center">
            </el-table-column>
            <el-table-column prop="dosage" label="单位用量" align="center">
            </el-table-column>
            <el-table-column prop="medicationamount" label="用药数量" align="center">
            </el-table-column>
            <el-table-column prop="medicationmethod" label="用药方式" align="center">
            </el-table-column>
            <el-table-column label="图片" align="center">
                <template slot-scope="scope">
                    <img v-if="scope.row.imgsrc" :src="require(`../../../public/EQ/${scope.row.imgsrc}`)"
                        style="width:50px;height:50px; border-radius: 40%;" alt="">
                    <img v-else :src="require('../../../public/EQ/sb.jpg')"
                        style="width:50px;height:50px; border-radius: 40%;" alt="">
                </template>
            </el-table-column>
            <el-table-column prop="remarks" label="备注" align="center">
            </el-table-column>
            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">

                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>

                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.drugid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>

            </el-table-column>

        </el-table>
        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="60%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <!-- 第一行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="用药批次">
                            <el-input v-model="form.medicationid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="虾塘编号" prop="pondid">
                            <el-select v-model="form.pondid" placeholder="请选择虾塘" @change="handlpondChange($event)">
                                <el-option v-for="ponds in ponds" :key="ponds.pondid" :label="ponds.pondname"
                                    :value="ponds.pondid"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="池塘面积(亩)" prop="size">
                            <el-input v-model="form.size" readonly></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="单位用量" prop="dosage">
                            <el-input v-model="form.dosage" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第二行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="用药时间" prop="medicationtime">
                            <el-date-picker type="datetime" v-model="form.medicationtime" value-format="yyyy-MM-ddTHH:mm:ss"
                                placeholder="点击选择日期"></el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="8">
                        <el-form-item label="操作人" prop="rolename">
                            <el-input v-model="form.rolename"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第三行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="药品名称" prop="medicationname">
                            <el-select v-model="form.medicationname" placeholder="请选择药品" @change="handledrugChange($event)">
                                <el-option v-for="meds in meds" :key="meds.drugid" :label="meds.drugname"
                                    :value="meds.drugname"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="用药数量" prop="medicationamount">
                            <el-input-number v-model.number="form.medicationamount"
                                controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第四行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="用药方式" prop="medicationmethod">
                            <el-select v-model="form.medicationmethod" placeholder="请选择用药方式">
                                <el-option value="水中溶解">水中溶解</el-option>
                                <el-option value="投饵法">投饵法</el-option>
                                <el-option value="均匀撒播">均匀撒播</el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="5">
                        <el-form-item label="剩余数量" prop="stockquantity">
                            <el-input v-model="stockquantity" readonly></el-input>

                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 单独一行：上传图片 -->
                <el-row>
                    <el-col :span="24">
                        <el-form-item label="图片" prop="imgsrc">
                            <!-- 根据 currentUser.photourl 的值显示图片或上传组件 -->
                            <img v-if="form.imgsrc" :src="require(`../../../public/EQ/${form.imgsrc}`)"
                                style="position:relative;top:20px;width:150px;height:150px; border-radius: 40%;" alt="">
                            <el-upload v-else :action="uploadAction" accept="image/jpeg,image/jpg,image/png" multiple
                                list-type="picture-card" :file-list="fileImgList" :on-preview="onPreview"
                                :on-success="handleSuccess" :on-remove="handleRemove">
                                <i class="el-icon-plus"></i>
                            </el-upload>
                            <!-- 预览图片的弹窗 -->
                            <!-- <el-dialog :visible.sync="bigImgVisible">
                              <img :src="dialogImageUrl" style="width: 100%;" alt="">
                            </el-dialog> -->
                            <img v-if="imgshow" class="floating-image" src="../../assets/img/cha.png"
                                style="width: 30px; height: 30px;" @click="deleteImage" />
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第五行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="备注" prop="remarks">
                            <el-input type="textarea" v-model="form.remarks" :rows="3" autosize></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
            </el-form>

            <span slot="footer" class="dialog-footer">
                <el-button @click="quxiao">取 消</el-button>
                <el-button type="primary" @click="save">确 定</el-button>
            </span>
        </el-dialog>


        <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange" :current-page="pageNum"
            :page-sizes="[10, 15, 20, 25]" :page-size="pageSize" layout="total, sizes, prev, pager, next, jumper"
            :total="total">
        </el-pagination>

        <el-dialog :visible.sync="dialogVisible" title="事务预警" width="60%" min-height="500px" class="vertical-center">
            <alarm_records></alarm_records>
            <span slot="footer">
                <el-button @click="dialogVisible = false">取消</el-button>
            </span>
            <!-- <div class="system-icon-content"></div> -->
        </el-dialog>

    </div>
</template>
  
<script>
import { mapState } from 'vuex';
import alarm_records from './alarm_records.vue';
export default {
    data() {
        return {
            action: '',
            stockquantity: 0,
            tableData: [],
            level: 0,
            plan: 0,
            totalCount: '',
            ponds: [],
            tableData2: [],
            warningArray1: [],
            meds: [],
            dialogVisible: false,
            uploadAction: this.$httpUrl + '/file/upload?module=EQ',
            imgshow: false,
            dialogImageUrl: null,//预览图片的地址
            bigImgVisible: false,//预览图片是否展示
            fileImgList: [],//上传的图片集合
            eqForm: {
                imageUrl: '',//图片路径的拼接，是使用.逗号拼接成的字符串
            },
            centerDialogVisible: false,
            form: {
                medicationid: '',
                pondid: '',
                medicationtime: '',
                rolename: '',
                medicationname: '',
                medicationamount: '',
                medicationmethod: '',
                remarks: '',
                imgsrc: ''
            },
            drugstockform: {
                averageunitprice: 0,
                drugid: '',
                drugname: '',
                lastpurchasebatchid: '',
                lastpurchasedate: '',
                minstocklevel: 0,
                // stockquantity: 0,
                supplier: '',
                totalquantity: 0,
                totaltotalprice: 0,
                useage: '',
                usedquantity: 0
            },

            rules: {
                pondid: [{ required: true, message: '请选择虾塘编号', trigger: 'change' }],
                medicationtime: [{ required: true, message: '请选择用药时间', trigger: 'change' }],
                rolename: [{ required: true, message: '请输入角色名称', trigger: 'blur' }],
                medicationname: [{ required: true, message: '请选择药品名称', trigger: 'change' }],
                medicationamount: [
                    { required: true, message: '请输入用药数量', trigger: 'blur' },
                    {
                        validator: (rule, value, callback) => {
                            if (value > this.stockquantity) {
                                callback(new Error('用药数量不能大于剩余数量'));
                            } else {
                                callback();
                            }
                        },
                        trigger: 'blur'
                    }
                ],
                medicationmethod: [{ required: true, message: '请输入用药方式', trigger: 'blur' }],
            },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    computed: {
        ...mapState(['wateraction']),
        ...mapState(['actiondata']),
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
        handlpondChange(pondid) {

            const selectedPond = this.ponds.find(pond => pond.pondid === pondid);
            if (selectedPond) {
                this.form.size = selectedPond.size;
                this.form.materialusage = (parseFloat(this.form.size) * 20).toFixed(2);

            } else {
                this.form.size = ''; // 或者其他默认值，表示未找到相应的池塘
            }
        },
        quxiao() {
            this.centerDialogVisible = false;
            this.$store.commit('setwateraction', 2);
        },
        doplanMod() {

            this.$axios.post(this.$httpUrl + '/farmingplan/update', this.actiondata).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '计划已完成!',
                        type: 'success'
                    })


                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
            })
        },
        doplanMod2() {

            this.$axios.post(this.$httpUrl + '/pestdiseaserecord/update', this.actiondata).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '用药已完成!',
                        type: 'success'
                    })


                } else {
                    this.$message({
                        message: '用药失败!',
                        type: 'error'
                    })
                }
            })
        },
        takelevel(name, data) {
            // 获取当前时间
            const currentDateTime = new Date();

            // 格式化为后端所需的字符串格式（假设后端需要的格式为 'YYYY-MM-DD'）
            const formattedDateTime = `${currentDateTime.getFullYear()}-${(currentDateTime.getMonth() + 1).toString().padStart(2, '0')}-${currentDateTime.getDate().toString().padStart(2, '0')} ${currentDateTime.getHours().toString().padStart(2, '0')}:${currentDateTime.getMinutes().toString().padStart(2, '0')}:${currentDateTime.getSeconds().toString().padStart(2, '0')}`;
            var curUserString = sessionStorage.getItem("CurUser");
            var company = sessionStorage.getItem("Company");
            // 将 JSON 字符串转换为对象
            var curUser = JSON.parse(curUserString);
            var company = JSON.parse(company);
            console.log('777777777777', this.warningArray1);
            this.warningArray = []
            // 检查是否已经存在相同名称的警告
            const existingWarningIndex = this.warningArray1.findIndex(warning => warning.warningname === name);

            console.log('66666666666666666', existingWarningIndex);
            // 如果存在相同名称的警告，不进行保存
            if (existingWarningIndex !== -1) {
                console.log('警告已存在，不保存');
                return;
            }

            // 否则保存新的警告
            this.warningArray.push({
                warningname: name,
                stockquantity: data,
                alertlevel: this.level,
                warningtime: formattedDateTime,
                companyname: company.companyname,
                farmid: company.farmid,
                email: curUser.email,
                suggestion: '及时进货',
                warningtype: '药品不足'
            });
            this.warningArray1.push({
                warningname: name,
                stockquantity: data,
                alertlevel: this.level,
                warningtime: formattedDateTime,
                companyname: company.companyname,
                farmid: company.farmid,
                email: curUser.email,
                suggestion: '及时进货',
                warningtype: '药品不足'
            });
            console.log('9998888888888888', this.warningArray1)
            this.$axios.post(this.$httpUrl + '/warningtable/saveall', this.warningArray)
                .then(res => res.data)
                .then(res => {
                    console.log(res);
                    if (res.code == 200) {
                        this.warningArray = []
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

            setTimeout(() => {
                this.dialogVisible = true;
            }, 1000);



        },
        check() {
            this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                pageSize: 888,
                pageNum: 1,
                // 搜索参数
                searchKeyword: "",
            }).then(res => res.data).then(res => {
                console.log('444444444444', res.data)
                this.warningArray1 = res.data;

            });
        },
        handledrugChange(data) {

            console.log(data)//mingzi
            this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: data
            }).then(res => res.data).then(res => {
                this.stockquantity = res.data[0].stockquantity
                this.level = res.data[0].minstocklevel
                this.form.dosage = res.data[0].dosage
                console.log(res.data[0].stockquantity)

                const dosageString = this.form.dosage;
                const dosageNumber = parseFloat(dosageString.match(/\d+(\.\d+)?/)[0]);
                const usage = this.form.size * dosageNumber;
                this.form.medicationamount = parseFloat(usage.toFixed(1));

            })
        },
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
        },
        // 删除图片
        deleteImage() {
            this.form.imgsrc = ''; // Clearing the photo URL
            this.fileImgList = []; // Clearing the file list

            this.imgshow = false;
        },
        getImageUrl(fileName) {
            console.log('../../../public/EQ/' + fileName);
            return '../../../public/EQ/' + fileName;  // 这里假设 EQ 文件夹是在 public 目录下
        },
        //图片的预览方法：
        onPreview() {
            if (file.url) {
                this.dialogImageUrl = file.url;
                this.bigImgVisible = true;
            }
        },
        //图片的删除方法
        handleRemove(file, fileList) {
            //注意图片删除时，会改变图片的Url格式，但是不影响具体的使用。
            this.fileImgList = fileList;

        },
        //图片上传成功的回调
        handleSuccess(response, file, fileList) {
            this.fileImgList = fileList;
            this.form.imgsrc = this.fileImgList[0].name;
            console.log('99999', this.form)
        },
        //执行提交图片拼接字段的方法
        submitImg() {
            //在执行此方法时，可以对图片的路径进行拼接，最终拿到想要的数据
            if (this.fileImgList && this.fileImgList.length) {
                this.eqForm.imageUrl = '';
                this.fileImgList.forEach((file, fIndex) => {
                    if (fIndex != this.fileImgList.length - 1) {
                        this.eqForm.imageUrl += file.url + ',';
                    } else {
                        this.eqForm.imageUrl += file.url;
                    }
                })
            }
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const type = this.form.feedingmethod;
            const number = this.getNextNumber(type); // 递增的数字

            // 生成记录ID
            this.form.feedingid = `medication${year}${month}${day}${type}${number}`;
        },
        getNextNumber(type) {

            const typeCount = this.tableData.filter(item => item.feedingmethod === type).length + 1;
            return typeCount;
        },
        getPonds() {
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

            })
        },
        getMeds() {
            this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {

                const dataArray = res.data;

                this.meds = dataArray.map(item => ({
                    drugid: item.drugid,
                    drugname: item.drugname,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));

            })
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
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const today = `${year}${month}${day}`;
            const existingIds = this.tableData2
                .filter(record => record.medicationid.startsWith('medication' + today))
                .map(record => parseInt(record.medicationid.slice(-2)));

            let number = 1;
            if (existingIds.length > 0) {
                number = Math.max(...existingIds) + 1;
            }

            // 生成记录ID
            this.form.medicationid = `medication${today}${String(number).padStart(2, '0')}`;
        },

        add() {
            //清空表单
            this.imgshow = false;
            this.action = 'add';
            console.log(this.action)
            this.form = {
                medicationid: '',
                pondid: '',
                medicationtime: '',
                rolename: JSON.parse(sessionStorage.getItem('CurUser')).fullname,
                medicationname: '',
                medicationamount: '',
                medicationmethod: '',
                remarks: '',
                imgsrc: ''
            },
                this.generateRecordId();
            this.centerDialogVisible = true;

        },
        updateduruseamount() {
            this.$axios.post(this.$httpUrl + '/drugstock/update', this.drugstockform).then(res => res.data).then(res => {
                console.log('9898', this.drugstockform);
                if (res.code == 200) {
                    this.$message({
                        message: '库存表已使用数量更新成功!',
                        type: 'success'
                    })
                } else {
                    this.$message({
                        message: '库存表已使用数量更新失败!',
                        type: 'error'
                    })
                }
            })
            this.$axios.post(this.$httpUrl + '/drugin/execute-stored-procedure1').then(res => res.data).then(res => {

                if (res.code == 200) {
                    this.$message({
                        message: '库存数量更新成功!',
                        type: 'success'
                    })
                } else {
                    this.$message({
                        message: '库存数量更新失败!',
                        type: 'error'
                    })
                }
            })
        },
        serchdurid(id) {
            this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: id
            }).then(res => res.data).then(res => {
                console.log('123', res.data)
                if (this.form.medicationamount != res.data[0].usedquantity) {

                    this.drugstockform.averageunitprice = res.data[0].averageunitprice;
                    this.drugstockform.drugid = res.data[0].drugid;
                    this.drugstockform.drugname = res.data[0].drugname;
                    this.drugstockform.lastpurchasebatchid = res.data[0].lastpurchasebatchid;
                    this.drugstockform.lastpurchasedate = res.data[0].lastpurchasedate;
                    this.drugstockform.minstocklevel = res.data[0].minstocklevel;
                    // this.drugstockform.stockquantity = res.data[0].stockquantity;
                    this.drugstockform.supplier = res.data[0].supplier;
                    this.drugstockform.totalquantity = res.data[0].totalquantity;
                    this.drugstockform.totaltotalprice = res.data[0].totaltotalprice;
                    this.drugstockform.useage = res.data[0].useage;
                    this.drugstockform.usedquantity = this.form.medicationamount;
                    this.updateduruseamount()
                }


            })
        },
        async save() {
            this.$refs.form.validate((valid) => {
                console.log('000', this.form)
                if (valid) {
                    if (this.action === 'update') {
                        // 如果最后一条记录的 id 与新增的 id 相同，执行 doMod()
                        this.doMod();
                        console.log(this.form.medicationname)
                        this.serchdurid(this.form.medicationname)
                        this.fileImgList = []; // Clearing the file list

                    } else {
                        // 否则，执行 doSave()
                        this.doSave();
                        this.serchdurid(this.form.medicationname)
                        this.fileImgList = []; // Clearing the file list

                    }
                } else {
                    console.log('submit error')
                }
            });
        },
        doMod() {
            console.log(5);
            this.$axios.post(this.$httpUrl + '/medicationrecords/update', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {

                    const data = this.stockquantity - this.form.medicationamount
                    console.log('8888', this.stockquantity, this.form.medicationamount)
                    if (this.stockquantity - this.form.medicationamount <= this.level) {
                        this.$notify({
                            title: '库存数量不足',
                            message: this.form.medicationname + '数量不足，剩余：' + data
                        });
                        this.takelevel(this.form.medicationname, data);

                        this.check()
                    }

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
            this.$axios.post(this.$httpUrl + '/medicationrecords/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    if (this.plan === 1) {
                        this.$store.commit('setwateraction', 2);
                        this.actiondata.state = '已完成'
                        this.doplanMod()
                        this.plan = 0;
                    }
                    if (this.wateraction === 4) {
                        this.actiondata.remarks = '已完成'
                        this.doplanMod2();
                        this.wateraction === 3
                    }
                    const data = this.stockquantity - this.form.medicationamount
                    console.log('8888', this.stockquantity, this.form.medicationamount)
                    if (this.stockquantity - this.form.medicationamount <= this.level) {
                        this.$notify({
                            title: '库存数量不足',
                            message: this.form.medicationname + '数量不足，剩余：' + data
                        });
                        this.takelevel(this.form.medicationname, data);
                        this.check()
                    }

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
            this.action = 'update',
                this.form.medicationid = row.medicationid;
            this.form.pondid = row.pondid;
            this.form.medicationtime = row.medicationtime;
            this.form.rolename = row.rolename;
            this.form.size = row.size;
            this.form.dosage = row.dosage;
            this.form.medicationname = row.medicationname;
            this.form.medicationamount = row.medicationamount;
            this.form.medicationmethod = row.medicationmethod;
            this.form.remarks = row.remarks;
            this.form.imgsrc = row.imgsrc;
            if (this.form.imgsrc === '' || this.form.imgsrc === null) {
                this.imgshow = false;
            } else {
                this.imgshow = true;
            }

            this.handledrugChange(row.medicationname)
            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/medicationrecords/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/medicationrecords/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost2() {
            this.$axios.post(this.$httpUrl + '/medicationrecords/listPage', {
                pageSize: 999,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData2 = res.data;


            })
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/medicationrecords/listPage', {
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
    mounted() {
        this.getMeds();
        this.getPonds();
    },
    components: {
        alarm_records
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost()
    },
    created() {
        if (this.wateraction === 1) {
            this.loadPost2()
            this.plan = 1;
            this.form.rolename = JSON.parse(sessionStorage.getItem('CurUser')).fullname;
            this.form.pondid = this.actiondata.pondid;
            this.form.medicationamount = this.actiondata.materialusage;
            this.form.dosage = this.actiondata.methodordescription;
            this.form.feedingamount = this.actiondata.materialusage;
            // this.feedingtime = this.actiondata.plandate
            this.form.medicationname = this.actiondata.material
            this.form.size = this.actiondata.size;
            setTimeout(() => {
                this.generateRecordId();
            }, 1000);
            setTimeout(() => {
                this.handledrugChange(this.form.medicationname)
            }, 1000);
            this.centerDialogVisible = true
            // this.$nextTick(() => {
            //     // 在下一个事件循环中打开对话框

            // });
        } else if (this.wateraction === 4) {
            this.loadPost2()
            this.plan = 0;
            this.form.rolename = JSON.parse(sessionStorage.getItem('CurUser')).fullname;
            this.form.pondid = this.actiondata.pondid;
            this.form.dosage = this.actiondata.dosage;
            this.form.size = this.actiondata.size;
            const regex = /(\d+(\.\d+)?)/; // 匹配一个或多个数字，可能包含小数部分
            const match = this.actiondata.dosage.match(regex);
            if (match) {
                const dosageValue = parseFloat(match[0]);
                this.form.medicationamount = (dosageValue * this.form.size).toFixed(1);
            } else {
                console.log("未找到数值");
            }

            // this.feedingtime = this.actiondata.plandate
            this.form.medicationname = this.actiondata.drugname

            setTimeout(() => {
                this.generateRecordId();
            }, 1000);
            setTimeout(() => {
                this.handledrugChange(this.form.medicationname)
            }, 1000);
            this.centerDialogVisible = true
        }
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  