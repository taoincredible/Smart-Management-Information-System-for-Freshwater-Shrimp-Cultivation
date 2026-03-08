<template>
    <div style="height: 100%">
        <div style="margin-bottom: 5px;">
            <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                style="width:200px"></el-input>
            <el-button type="primary" @click="loadPost">查询</el-button>
            <el-button type="success" @click="qingkong">重置</el-button>
            <el-button size="small" type="primary" @click="add">苗种入池</el-button>
        </div>
        <el-table :data="tableData" height="90%" border style="font-size: 14px;">
            <el-table-column prop="batchid" label="苗种批次" width="100" align="center">
            </el-table-column>
            <el-table-column prop="indate" label="入库时间" width="100" align="center">
            </el-table-column>
            <el-table-column prop="pondname" label="虾塘名称" width="100" align="center">
            </el-table-column>
            <el-table-column prop="size" label="池塘面积(亩)" width="100" align="center">
            </el-table-column>
            <!-- <el-table-column prop="dosage" label="单位用量" width="100" align="center">
            </el-table-column> -->
            <el-table-column prop="seedlingname" label="苗种名称" align="center">
            </el-table-column>
            <el-table-column prop="fishage" label="鱼龄" align="center">
            </el-table-column>
            <el-table-column prop="quantity" label="数量(千克)" align="center">
            </el-table-column>
            <el-table-column prop="sizecm" label="规格(cm)" align="center">
            </el-table-column>
            <el-table-column prop="seedlingprice" label="苗种价格" align="center">
            </el-table-column>
            <el-table-column label="检验证明" align="center">
                <template slot-scope="scope">
                    <img v-if="scope.row.imgsrc" :src="require(`../../../public/EQ/${scope.row.imgsrc}`)"
                        style="width:50px;height:50px; border-radius: 40%;" alt="">
                    <img v-else :src="require('../../../public/EQ/sb.jpg')"
                        style="width:50px;height:50px; border-radius: 40%;" alt="">
                </template>
            </el-table-column>
            <el-table-column prop="supplier" label="供应商" align="center">
            </el-table-column>

            <el-table-column prop="operate" label="操作" width="150">
                <template slot-scope="scope">
                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.seedlingid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>
            </el-table-column>
        </el-table>



        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="50%" center>
            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <!-- 第一行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="入库批次" prop="batchid">
                            <el-input v-model="form.batchid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="入库时间" prop="indate">
                            <el-date-picker type="date" v-model="form.indate" value-format="yyyy-MM-dd"
                                placeholder="点击选择日期"></el-date-picker>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-form-item label="虾塘编号" prop="pondname">
                    <el-col :span="18">
                        <el-select v-model="form.pondname" placeholder="请选择虾塘" @change="handlpondChange($event)">
                            <el-option v-for="pond in ponds" :key="pond.pondid" :label="pond.pondname"
                                :value="pond.pondname"></el-option>
                        </el-select>
                    </el-col>
                </el-form-item>

                <el-row>
                    <el-col :span="10">
                        <el-form-item label="池塘面积(亩)" prop="size">
                            <el-input v-model="form.size" readonly></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="参考值" prop="dosage">
                            <el-input v-model="form.dosage"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第二行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="苗种名称" prop="seedlingname">
                            <el-input v-model="form.seedlingname"></el-input>
                        </el-form-item>
                    </el-col>

                    <el-col :span="12">
                        <el-form-item label="龄期(天)" prop="fishage">
                            <el-input-number v-model.number="form.fishage" controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第三行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="苗种供应商" prop="supplier">
                            <el-input v-model="form.supplier"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="苗种数量(KG)" prop="quantity" label-width="120px">
                            <el-input-number v-model.number="form.quantity" controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第四行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="苗种规格(cm)" prop="sizecm" label-width="120px">
                            <el-input v-model="form.sizecm" controls-position="right"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="苗种产地" prop="origin">
                            <el-input v-model="form.origin"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第五行 -->
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="苗种价格(元/KG)" prop="seedlingprice" label-width="140px">
                            <el-input-number v-model.number="form.seedlingprice"
                                controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="检验检疫证明" prop="imgsrc">
                            <el-col :span="15">
                                <img v-if="form.imgsrc" :src="require(`../../../public/EQ/${form.imgsrc}`)"
                                    style="position:relative;top:20px;width:150px;height:150px; border-radius: 40%;" alt="">
                                <el-upload v-else :action="uploadAction" accept="image/jpeg,image/jpg,image/png" multiple
                                    list-type="picture-card" :file-list="fileImgList" :on-preview="onPreview"
                                    :on-success="handleSuccess" :on-remove="handleRemove">
                                    <i class="el-icon-plus"></i>
                                </el-upload>
                                <img v-if="imgshow" class="floating-image" src="../../assets/img/cha.png"
                                    style="width: 30px; height: 30px;" @click="deleteImage" />
                            </el-col>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 其他表单项... -->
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


    </div>
</template>
  
<script>
import { mapState } from 'vuex';
export default {
    data() {
        return {
            action: '',
            uploadAction: this.$httpUrl + '/file/upload?module=EQ',
            tableData: [],
            tableData2: [],
            plan: 0,
            totalCount: '',
            centerDialogVisible: false,
            seedlings: [], // 存储苗种数据
            ponds: [], // 存储苗种数据
            imgshow: false,
            form: {
                batchid: '',
                pondname: '',
                indate: null,                // 对应 Java 的 seedlingid
                origin: '',                     // 对应 Java 的 origin
                fishage: 0,                      // 对应 Java 的 fishage
                supplier: '',                   // 对应 Java 的 supplier
                quantity: 0,                    // 对应 Java 的 quantity
                sizecm: '',                       // 对应 Java 的 sizecm
                seedlingname: '',                // 对应 Java 的 Seedlingname
                seedlingprice: 0,                // 对应 Java 的 seedlingprice
                imgsrc: '',
                dosage: '',
                size: 0
                // 其他字段
            },
            dialogImageUrl: null,//预览图片的地址
            bigImgVisible: false,//预览图片是否展示
            fileImgList: [],//上传的图片集合
            eqForm: {
                imageUrl: '',//图片路径的拼接，是使用.逗号拼接成的字符串
            },


            rules: {
                batchid: [{ required: true, message: '请输入入库批次', trigger: 'blur' }],
                indate: [{ required: true, message: '请选择入库时间', trigger: 'change' }],
                seedlingname: [{ required: true, message: '请输入苗种名称', trigger: 'blur' }],
                fishage: [{ required: true, message: '请输入苗种鱼龄', trigger: 'blur' }],
                supplier: [{ required: true, message: '请输入苗种供应商', trigger: 'blur' }],
                quantity: [{ required: true, message: '请输入苗种数量', trigger: 'blur' }],
                sizecm: [{ required: true, message: '请输入苗种规格(cm)', trigger: 'blur' }],
                origin: [{ required: true, message: '请输入苗种产地', trigger: 'blur' }],
                seedlingprice: [{ required: true, message: '请输入苗种价格', trigger: 'blur' }],
            },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    components: {

    },
    created() {

    },
    computed: {
        ...mapState(['wateraction']),
        ...mapState(['actiondata']),
        // 计算属性，实时更新库存总额
        computedTotalValue() {
            const quantity = parseFloat(this.form.quantitypurchased);
            const unitPrice = parseFloat(this.form.purchaseprice);
            return isNaN(quantity) || isNaN(unitPrice) ? 0 : (quantity * unitPrice).toFixed(2);

        },

    },
    mounted() {


    },
    watch: {

    },
    methods: {
        quxiao(){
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
        handlpondChange(pondid) {
            const selectedPond = this.ponds.find(pond => pond.pondname === pondid);
            if (selectedPond) {
                this.form.size = selectedPond.size;
            } else {
                this.form.size = ''; // 或者其他默认值，表示未找到相应的池塘
            }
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
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },


        handleInoutTypeChange() {
            this.generateRecordId();
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');

            const today = `${year}${month}${day}`;
            const existingIds = this.tableData2
                .filter(record => record.batchid.startsWith(today))
                .map(record => parseInt(record.batchid.slice(-2)));

            let number = 1;
            if (existingIds.length > 0) {
                number = Math.max(...existingIds) + 1;
            }

            // 生成记录ID
            this.form.batchid = `${today}${String(number).padStart(2, '0')}`;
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

        updateTotalValue() {
            this.form.totalpurchasevalue = this.computedTotalValue;
        },
        add() {
            //清空表单
            this.action = 'add';
            console.log(this.action)
            this.form = {
                batchid: '',
                indate: null,                // 对应 Java 的 seedlingid
                origin: '',                     // 对应 Java 的 origin
                fishage: 0,                      // 对应 Java 的 fishage
                supplier: '',                   // 对应 Java 的 supplier
                quantity: 0,                    // 对应 Java 的 quantity
                sizecm: '',                       // 对应 Java 的 sizecm
                seedlingname: '',                // 对应 Java 的 Seedlingname
                seedlingprice: 0,                // 对应 Java 的 seedlingprice
                imgsrc: '',
                // 其他字段
            },

                this.centerDialogVisible = true;



            this.generateRecordId();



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
            this.updateTotalValue();
            this.$refs.form.validate((valid) => {
                if (valid) {

                    // this.doSaveimg();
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
            console.log('66', this.form);
            this.$axios.post(this.$httpUrl + '/feedmsg/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/feedmsg/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    if (this.plan === 1) {
                        this.$store.commit('setwateraction', 2);
                        this.actiondata.state = '已完成'
                        this.doplanMod()
                        this.plan = 0;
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
        doSaveimg() {
            // 创建 FormData 对象
            const formData = new FormData();

            // 将文件添加到 FormData
            formData.append('file', this.fileImgList[0].row);

            // 将其他数据添加到 FormData
            formData.append('module', 'EQ');  // 例如，这里添加模块参数

            // 将 FormData 发送到后端
            this.$axios.post(this.$httpUrl + '/file/upload', formData, {
                headers: {
                    'Content-Type': 'multipart/form-data',  // 设置请求头
                },
            }).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '图片上传成功!',
                        type: 'success'
                    });
                    this.centerDialogVisible = false;
                    this.loadPost();
                } else {
                    this.$message({
                        message: '图片上传失败!',
                        type: 'error'
                    });
                }
            });
        },

        mod(row) {
            console.log(row)
            this.action = 'update';
            this.form.dosage = row.dosage;
            this.form.size = row.size;
            this.form.batchid = row.batchid;
            this.form.indate = row.indate;
            this.form.pondname = row.pondname;
            this.form.origin = row.origin;
            this.form.fishage = row.fishage;
            this.form.supplier = row.supplier;
            this.form.quantity = row.quantity;
            this.form.sizecm = row.sizecm;
            this.form.seedlingname = row.seedlingname;
            this.form.seedlingprice = row.seedlingprice;
            this.form.imgsrc = row.imgsrc;
            if (this.form.imgsrc === '' || this.form.imgsrc === null) {
                this.imgshow = false;
            } else {
                this.imgshow = true;
            }


            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/feedmsg/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/feedmsg/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/feedmsg/listPage', {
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
        loadPost2() {
            this.$axios.post(this.$httpUrl + '/feedmsg/listPage', {
                pageSize:999,
                pageNum: 1,
                // 搜索参数
                searchKeyword:'',


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData2 = res.data;
       
            })
        }
    },
    beforeMount() {
        // this.loadGet();
        this.getPonds()
        this.loadPost();
        this.loadPost2()
    },
    created() {
        //根据回显的图片路径通过,逗号拼接的图片路径字符串，来实现图片的回显，则可以将图片路径字符串转化为一个fileList格式的数组才可以。
        if (this.eqForm.imageUrl) {
            var arr = this.eqForm.imageUrl.split(',');
            arr && arr.forEach(a => {
                this.fileImgList.push({
                    //由于图片
                    name: a.length > 6 ? a.substring(a.length - 6) : a,
                    url: a,
                })
            })
            console.log('初始list', this.fileImgList);
        }
        if (this.wateraction === 1) {
            this.plan = 1;
            this.generateRecordId();
            // this.loadPost2()
            // this.plan = 1;
            // this.form.rolename = JSON.parse(sessionStorage.getItem('CurUser')).fullname;
            this.form.pondname = this.actiondata.pondid;
            // this.form.medicationamount = this.actiondata.materialusage;
            this.form.dosage = this.actiondata.methodordescription;
            this.form.quantity = this.actiondata.materialusage;
            this.form.seedlingname=this.actiondata.material;
            // this.form.feedingamount = this.actiondata.materialusage;
            // // this.feedingtime = this.actiondata.plandate
            // this.form.medicationname = this.actiondata.material
            this.form.size = this.actiondata.size;
            // setTimeout(() => {
            //     this.generateRecordId();
            // }, 1000);
            // setTimeout(() => {
            //     this.handledrugChange(this.form.medicationname)
            // }, 1000);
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
  