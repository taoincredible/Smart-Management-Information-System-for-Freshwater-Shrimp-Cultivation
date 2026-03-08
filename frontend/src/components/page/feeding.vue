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
            <el-table-column prop="feedingid" label="投喂批次" width="180" align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘名称" width="80" align="center">
            </el-table-column>
            <el-table-column prop="feedname" label="饲料名称" align="center">
            </el-table-column>
            <el-table-column prop="feedingtime" label="投喂时间" align="center" width="160">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.feedingtime) }}
                </template>
            </el-table-column>
            <el-table-column prop="size" label="虾塘面积(亩)" align="center">
            </el-table-column>
            <el-table-column prop="specification" label="青虾规格" align="center">
            </el-table-column>
            <el-table-column prop="feedingunit" label="日均投喂量" align="center">
            </el-table-column>
            <el-table-column prop="feedername" label="投喂用户" align="center">
            </el-table-column>

            <el-table-column prop="feedingamount" label="数量(斤)" align="center">
            </el-table-column>
            <el-table-column prop="feedingmethod" label="投喂方法" align="center">
                <template slot-scope="scope">

                    {{ scope.row.feedingmethod === 'A' ? '自动投喂' : (scope.row.feedingmethod === 'B' ? '手动投喂' : '') }}
                </template>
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

        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="65%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="120px">
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="投喂方式" prop="feedingmethod">
                            <el-select v-model="form.feedingmethod" placeholder="请选择" @change="handleInoutTypeChange">
                                <el-option label="自动投喂" value="A"></el-option>
                                <el-option label="手动投喂" value="B"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="投喂编号">
                            <el-input v-model="form.feedingid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>

                <el-row>
                    <el-col :span="12">
                        <el-form-item label="虾塘名称" prop="pondid">
                            <el-select v-model="form.pondid" placeholder="请选择虾塘" @change="handlpondChange($event)">
                                <el-option v-for="pond in ponds" :key="pond.pondid" :label="pond.pondname"
                                    :value="pond.pondid"></el-option>
                            </el-select>

                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="池塘面积(亩)" prop="size">
                            <el-input v-model="form.size" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>

                <el-row>
                    <el-col :span="12">
                        <el-form-item label="青虾规格" prop="specification">
                            <el-select v-model="form.specification" placeholder="请选择青虾规格"
                                @change="handspecificationChange($event)">
                                <el-option label="虾苗小于1.2cm" value="虾苗小于1.2cm"></el-option>
                                <el-option label="成虾1.2cm-1.5cm" value="成虾1.2cm-1.5cm"></el-option>
                                <el-option label="成虾1.5cm-4cm" value="成虾1.5cm-4cm"></el-option>
                                <el-option label="成虾大于4cm" value="成虾大于4cm"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="单位面积投喂量" prop="feedingunit">
                            <el-input v-model="form.feedingunit" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第二行：投喂时间和饲料名称 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="投喂时间" prop="feedingtime">
                            <el-date-picker type="datetime" v-model="form.feedingtime" value-format="yyyy-MM-ddTHH:mm:ss"
                                placeholder="点击选择日期"></el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="饲料名称" prop="feedname">
                            <el-select v-model="form.feedname" placeholder="请选择饲料" @change="handledrugChange($event)">
                                <el-option v-for="feed in feeds" :key="feed.feedingid" :label="feed.feedname"
                                    :value="feed.feedname"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第三行：投喂员工 -->
        

                <!-- 第四行：投喂数量和备注 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="投喂数量(KG)" prop="feedingamount">
                            <el-input-number v-model.number="form.feedingamount"
                                controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="剩余数量(KG)" prop="stockquantity">
                            <el-input v-model="stockquantity" readonly></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="8">
                        <el-form-item label="投喂员工" prop="feedername">
                            <el-input v-model="form.feedername"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="备注" prop="remarks">
                            <el-input type="textarea" v-model="form.remarks" :rows="3" autosize></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="图片" prop="imgsrc">
                            <el-upload :action="uploadAction" accept="image/jpeg,image/jpg,image/png" multiple
                                list-type="picture-card" :file-list="fileImgList" :on-preview="onPreview"
                                :on-success="handleSuccess" :on-remove="handleRemove">
                                <i class="el-icon-plus"></i>
                            </el-upload>
                        </el-form-item>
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

        <!-- 对话框组件 -->
        <el-dialog :visible.sync="dialogVisible" title="事务预警" width="60%" min-height="500px" class="vertical-center">
            <alarm_records></alarm_records>
            <span slot="footer">
                <el-button @click="quxiao">取消</el-button>
            </span>
            <!-- <div class="system-icon-content"></div> -->
        </el-dialog>
    </div>
</template>
  
<script>
import alarm_records from './alarm_records.vue';
import { mapState } from 'vuex';
export default {
    data() {
        return {
            action: '',
            stockquantity: 0,
            level: 0,
            plan: 0,
            rules: {
                feedingmethod: [{ required: true, message: '请选择投喂方式', trigger: 'change' }],
                pondid: [{ required: true, message: '请选择虾塘名称', trigger: 'change' }],
                feedname: [{ required: true, message: '请选择饲料名称', trigger: 'change' }],
                feedingtime: [{ required: true, message: '请选择投喂时间', trigger: 'change' }],
                feedername: [{ required: true, message: '请输入投喂员工', trigger: 'blur' }],
                feedingamount: [{ required: true, message: '请输入投喂数量(斤)', trigger: 'blur' },
                {
                    validator: (rule, value, callback) => {
                        if (value > this.stockquantity) {
                            callback(new Error('投喂数量不能大于剩余数量'));
                        } else {
                            callback();
                        }
                    },
                    trigger: 'blur'
                }
                ],
            },
            up: '',
            tableData: [],
            warningArray: [],
            uploadAction: this.$httpUrl + '/file/upload?module=EQ',
            imgshow: false,
            dialogImageUrl: null,//预览图片的地址
            bigImgVisible: false,//预览图片是否展示
            fileImgList: [],//上传的图片集合
            eqForm: {
                imageUrl: '',//图片路径的拼接，是使用.逗号拼接成的字符串
            },
            totalCount: '',
            ponds: [],
            feeds: [],
            drugstockform: {},
            centerDialogVisible: false,
            form: {
                feedingid: '',
                pondid: '',
                feedname: '',
                feedingtime: null,
                feedername: '',
                feedingamount: '',
                feedingmethod: '',
                remarks: '',
                specification:'',
                imgsrc: ''

            },
            size: '',
            unit:0,
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0,
            dialogVisible: false,
            warningArray1: []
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
        quxiao(){
            this.centerDialogVisible = false;
            this.$store.commit('setwateraction', 2);
        },
        handspecificationChange(data) {
            this.updateFeedingAmount()
            if (data === "虾苗小于1.2cm") {
                this.form.feedingunit = '0.5千克/每亩'
                this.unit=0.5;
            } else if (data === "成虾1.2cm-1.5cm") {
                this.form.feedingunit = '1千克/每亩'
                this.unit=1;
            } else if (data === "成虾1.5cm-4cm") {
                this.form.feedingunit = '1.5千克/每亩'
                this.unit=1.5;
            } else {
                this.form.feedingunit = '2.5千克/每亩'
                this.unit=2.5;
            }
        },
        handlpondChange(pondid) {
            const selectedPond = this.ponds.find(pond => pond.pondid === pondid);
            if (selectedPond) {
                this.form.size = selectedPond.size;
                this.updateFeedingAmount()
            } else {
                this.form.size = ''; // 或者其他默认值，表示未找到相应的池塘
            }
        },
        updateFeedingAmount() {
          
            this.form.feedingamount = this.form.size * this.unit;
        },
        handledrugChange(data) {
            console.log(data)//mingzi
            this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: data
            }).then(res => res.data).then(res => {
                this.stockquantity = res.data[0].stockquantity
                this.level = res.data[0].minstocklevel
                console.log(res.data[0])

            })
        },
        qingkong() {
            this.searchKeyword = '';
            this.loadPost()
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
                warningtype: '饲料不足'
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
                warningtype: '饲料不足'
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

        handleInoutTypeChange() {

            // 如果是编辑操作
            if (this.action === 'update') {
                // 不执行生成记录编号的操作，直接返回
                return;
            }
            // 否则，执行生成记录编号的操作
            this.generateRecordId();
        },
        updateduruseamount() {
            this.$axios.post(this.$httpUrl + '/feedstock/update', this.drugstockform).then(res => res.data).then(res => {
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
            // this.$axios.post(this.$httpUrl + '/feedstock/execute-stored-procedure1').then(res => res.data).then(res => {

            //     if (res.code == 200) {
            //         this.$message({
            //             message: '库存数量更新成功!',
            //             type: 'success'
            //         })
            //     } else {
            //         this.$message({
            //             message: '库存数量更新失败!',
            //             type: 'error'
            //         })
            //     }
            // })
        },
        serchdurid(id) {
            this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: id
            }).then(res => res.data).then(res => {
                console.log('123', res.data)

                this.drugstockform.feedingid = res.data[0].feedingid;


                this.drugstockform.feedingname = res.data[0].feedingname;
                this.drugstockform.totalquantity = res.data[0].totalquantity;
                this.drugstockform.averageunitprice = res.data[0].averageunitprice;
                this.drugstockform.lastpurchasebatchid = res.data[0].lastpurchasebatchid;
                this.drugstockform.lastpurchasedate = res.data[0].lastpurchasedate;

                this.drugstockform.supplier = res.data[0].supplier;
                // this.drugstockform.stockquantity = res.data[0].stockquantity;
                this.drugstockform.minstocklevel = res.data[0].minstocklevel;
                this.drugstockform.useage = res.data[0].useage;

                this.drugstockform.usedquantity = res.data[0].usedquantity + this.form.feedingamount;
                this.drugstockform.stockquantity = res.data[0].stockquantity - this.form.feedingamount;
                this.drugstockform.totaltotalprice = this.drugstockform.averageunitprice * this.drugstockform.stockquantity;
                console.log('9898', this.drugstockform);
                this.updateduruseamount()
            })
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const type = this.form.feedingmethod;
            const number = this.getNextNumber(type); // 递增的数字

            // 生成记录ID
            this.form.feedingid = `feeding${year}${month}${day}${type}${number}`;
        },
        getNextNumber(type) {

            const typeCount = this.tableData.filter(item => item.feedingmethod === type).length + 1;
            return typeCount;
        },
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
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
        getfeeds() {
            this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                console.log('999' + res);
                const dataArray = res.data;
                this.feeds = dataArray.map(item => ({
                    feedingid: item.feedingid,
                    feedname: item.feedingname,
                }));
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
            //清空表单
            this.imgshow = false;
            this.form = {
                feedingid: '',
                pondid: '',
                feedname: '',
                feedingtime: null,
                feedername: JSON.parse(sessionStorage.getItem('CurUser')).fullname,
                feedingamount: '',
                feedingmethod: '',
                remarks: '',
                imgsrc: ''
            },
                this.action = 'add';
            console.log(this.action)


            this.centerDialogVisible = true;


            // 从 sessionStorage 中获取当前用户信息
            const currentUser = JSON.parse(sessionStorage.getItem('CurUser'));
            console.log('9' + currentUser)
            // 判断 currentUser 是否存在以及是否包含角色名称
            if (currentUser && currentUser.fullname) {
                // 将角色名称赋值给 form.rolename
                this.form.feedername = currentUser.fullname;
            } else {
                // 如果无法获取到角色名称，可以进行默认处理或者提示用户
                // 这里演示默认值为 '未知角色'
                this.form.feedername = '未知角色';
            }

        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    if (this.action === 'update') {
                        // 如果最后一条记录的 id 与新增的 id 相同，执行 doMod()
                        this.doMod();
                        this.serchdurid(this.form.feedname)
                        this.fileImgList = []; // Clearing the file list


                    } else {
                        // 否则，执行 doSave()
                        this.doSave();
                        this.serchdurid(this.form.feedname)
                        this.fileImgList = []; // Clearing the file list
                        this.check()

                    }
                } else {
                    console.log('submit error')
                }
            });
        },
        doMod() {
            console.log(5);
            this.$axios.post(this.$httpUrl + '/feedingrecords/update', this.form).then(res => res.data).then(res => {
                console.log('this.form' + this.form);
                if (res.code == 200) {
                    const data = this.stockquantity - this.form.feedingamount
                    console.log('8888', this.stockquantity, this.form.feedingamount)
                    if (this.stockquantity - this.form.feedingamount <= this.level) {
                        this.$notify({
                            title: '库存数量不足',
                            message: this.form.feedname + '数量不足，剩余：' + data
                        });
                        this.check()
                        this.takelevel(this.form.feedname, data);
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
            this.$axios.post(this.$httpUrl + '/feedingrecords/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    if (this.plan === 1) {
                        this.$store.commit('setwateraction', 2);
                        this.actiondata.state = '已完成'
                        this.doplanMod()
                        this.plan = 0;
                    }
                    const data = this.stockquantity - this.form.feedingamount
                    console.log('8888', data)
                    if (this.stockquantity - this.form.feedingamount <= this.level) {
                        this.$notify({
                            title: '库存数量不足',
                            message: this.form.feedname + '数量不足，剩余：' + data
                        });
                        this.check()
                        this.takelevel(this.form.feedname, data);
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
            this.handlpondChange(this.form.pondid)
            this.action = 'update',
                this.form.feedingid = row.feedingid;
                this.form.size = row.size;
            this.form.specification = row.specification;
            this.form.feedingunit = row.feedingunit;
            this.form.pondid = row.pondid;
            this.form.feedname = row.feedname;
            this.form.feedingtime = row.feedingtime;
            this.form.feedername = row.feedername;
            this.form.feedingamount = row.feedingamount;
            this.form.feedingmethod = row.feedingmethod;
            this.form.remarks = row.remarks;
            this.form.imgsrc = row.imgsrc;
            if (this.form.imgsrc === '' || this.form.imgsrc === null) {
                this.imgshow = false;
            } else {
                this.imgshow = true;
            }
            this.handledrugChange(row.feedname)
            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/feedingrecords/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/feedingrecords/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/feedingrecords/listPage', {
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
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
        this.check()


    }
    ,
    mounted() {
        this.getfeeds()
        this.getPonds();

    },
    components: {
        alarm_records
    },
    created() {
        if (this.wateraction === 1) {
            this.plan = 1;
            this.form.feedername = JSON.parse(sessionStorage.getItem('CurUser')).fullname;
            this.form.pondid = this.actiondata.pondid;
            this.form.feedname = this.actiondata.material;
            this.form.feedingtime = this.actiondata.feedingtime;

            this.form.feedingamount = this.actiondata.materialusage;
            // this.feedingtime = this.actiondata.plandate
            this.form.remarks = this.actiondata.methodordescription;
            this.form.feedingunit = this.actiondata.feedingunit;
            this.form.size = this.actiondata.size;
            this.form.specification = this.actiondata.specification;
            setTimeout(() => {
                this.handledrugChange(this.form.feedname)
            }, 1000);
            this.centerDialogVisible = true
            // this.$nextTick(() => {
            //     // 在下一个事件循环中打开对话框

            // });
        }
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  