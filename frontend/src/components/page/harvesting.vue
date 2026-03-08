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
            <el-table-column prop="recordid" label="收获批次" width="150" align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘名称" width="80" align="center">
            </el-table-column>
            <el-table-column prop="seedlingname" label="青虾名称" align="center">
            </el-table-column>
            <el-table-column prop="harvesttime" label="收获时间" width="140" align="center">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.harvesttime) }}
                </template>
            </el-table-column>


            <el-table-column prop="harvestmethod" label="收获方式" align="center" :formatter="formatHarvestMethod">
            </el-table-column>
            <el-table-column prop="smallshrimps" label="小虾重量" align="center">
            </el-table-column>

            <el-table-column prop="largeshrimps" label="大虾重量" align="center">
            </el-table-column>

            <el-table-column prop="totalweight" label="总重" align="center">
            </el-table-column>
            <el-table-column label="图片" align="center">
                <template slot-scope="scope">
                    <img v-if="scope.row.imgsrc" :src="require(`../../../public/EQ/${scope.row.imgsrc}`)"
                        style="width:50px;height:50px; border-radius: 40%;" alt="">
                    <img v-else :src="require('../../../public/EQ/sb.jpg')"
                        style="width:50px;height:50px; border-radius: 40%;" alt="">
                </template>
            </el-table-column>
            <el-table-column prop="rolename" label="操作用户" align="center">
            </el-table-column>
            <el-table-column prop="remarks" label="备注" align="center">
            </el-table-column>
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
                <!-- 第一行 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="收获方式" prop="harvestmethod">
                            <el-select v-model="form.harvestmethod" placeholder="请选择收获方法" @change="handleInoutTypeChange">
                                <el-option label="手工收获" value="A"></el-option>
                                <el-option label="机械收获" value="B"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="9">
                        <el-form-item label="收获批次">
                            <el-input v-model="form.recordid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第二行 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="虾塘名称" prop="pondid">
                            <el-select v-model="form.pondid" placeholder="请选择虾塘">
                                <el-option v-for="pond in ponds" :key="pond.pondid" :label="pond.pondname"
                                    :value="pond.pondid"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="青虾种类" prop="Seedlingname">
                            <el-select v-model="form.seedlingname" placeholder="青虾种类">
                                <el-option v-for="seeds in seeds" :key="seeds.seedlingname" :label="seeds.seedlingname"
                                    :value="seeds.seedlingname"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第三行 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="收获时间" prop="harvesttime">
                            <el-date-picker type="datetime" v-model="form.harvesttime" value-format="yyyy-MM-ddTHH:mm:ss"
                                placeholder="点击选择日期时间"></el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="9">
                        <el-form-item label="操作用户" prop="rolename">
                            <el-input v-model="form.rolename"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第四行 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="小虾重量(KG)" prop="smallshrimps" label-width="110px">
                            <el-input-number v-model.number="form.smallshrimps" controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item label="大虾重量(KG)" prop="largeshrimps" label-width="110px">
                            <el-input-number v-model.number="form.largeshrimps" controls-position="right"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第五行 -->
                <el-row>
                    <el-col :span="8">
                        <el-form-item label="总重(KG)" prop="totalweight">
                            <el-input v-model.number="form.totalweight" controls-position="right" 
                                :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第六行 -->
                <el-row>
                    <el-col :span="9">
                        <el-form-item label="备注" prop="remarks">
                            <el-input type="textarea" v-model="form.remarks" :rows="3" autosize></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第七行 -->
                <el-row>
                    <el-col :span="12">
                        <el-form-item label="图片" prop="imgsrc">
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
            uploadAction: this.$httpUrl + '/file/upload?module=EQ',
            imgshow: false,
            dialogImageUrl: null,//预览图片的地址
            bigImgVisible: false,//预览图片是否展示
            fileImgList: [],//上传的图片集合
            action: '',
            tableData: [],
            tableData2: [],
            ponds: [],
            plan: 0,
            seeds: [],
            totalCount: '',
            centerDialogVisible: false,
            form: {
                recordid: '',  // 收获批次
                pondid: '',    // 虾塘名称
                harvesttime: '', // 收获时间
                rolename: '',  // 操作用户
                harvestmethod: '', // 收获方式
                smallshrimps: '', // 小虾重量
                largeshrimps: '', // 大虾重量
                totalweight: '', // 总重
                remarks: '',   // 备注
                imgsrc: '', // 图片
                seedlingname: ''
            },

            rules: {
                harvestmethod: [{ required: true, message: '请选择收获方式', trigger: 'change' }],
                pondid: [{ required: true, message: '请选择虾塘名称', trigger: 'change' }],
                harvesttime: [{ required: true, message: '请选择收获时间', trigger: 'change' }],
                rolename: [{ required: true, message: '请输入操作用户', trigger: 'blur' }],
                smallshrimps: [{ required: true, message: '请输入小虾重量', trigger: 'blur' }],
                largeshrimps: [{ required: true, message: '请输入大虾重量', trigger: 'blur' }],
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
        'form.smallshrimps': function (newValue) {
            this.calculateTotalWeight();
        },
        'form.largeshrimps': function (newValue) {
            this.calculateTotalWeight();
        }
    },
    methods: {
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
        formatHarvestMethod(row) {
            if (row.harvestmethod === 'A') {
                return '手工收获';
            } else if (row.harvestmethod === 'B') {
                return '机械收获';
            } else {
                return '未知';
            }
        },
        qingkong() {
            this.searchKeyword = ''
            this.loadPost();
        },
        calculateTotalWeight() {
            this.form.totalweight = this.form.smallshrimps + this.form.largeshrimps;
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
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));
                console.log('545454', this.ponds);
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
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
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
        handleInoutTypeChange() {

            // 如果是编辑操作
            if (this.action === 'update') {
                // 不执行生成记录编号的操作，直接返回
                return;
            }
            // 否则，执行生成记录编号的操作
            this.generateRecordId();
        },
        getNextNumber(type) {

            const typeCount = this.tableData2.filter(item => item.harvestmethod === type).length + 1;
            return typeCount;
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const type = this.form.harvestmethod;
            const number = this.getNextNumber(type); // 递增的数字
            // 生成记录ID
            this.form.recordid = `harvest${year}${month}${day}${type}${number}`;
        },
        add() {
            //清空表单
            this.imgshow = false;
            this.action = 'add';
            console.log(this.action)
            this.form = {
                recordid: '',  // 收获批次
                pondid: '',    // 虾塘名称
                harvesttime: '', // 收获时间
                rolename: JSON.parse(sessionStorage.getItem('CurUser')).fullname,  // 操作用户
                harvestmethod: '', // 收获方式
                smallshrimps: '', // 小虾重量
                largeshrimps: '', // 大虾重量
                totalweight: '', // 总重
                remarks: '',   // 备注
                imgsrc: '', // 图片
                seedlingname: ''
            }
                ,

                this.centerDialogVisible = true;

        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    if (this.action === 'update') {
                        // 如果最后一条记录的 id 与新增的 id 相同，执行 doMod()
                        this.doMod();
                        this.fileImgList = []; // Clearing the file list

                    } else {
                        // 否则，执行 doSave()
                        this.doSave();
                        this.fileImgList = []; // Clearing the file list

                    }
                } else {
                    console.log('submit error')
                }
            });
        },
        doMod() {
            console.log(5);
            this.$axios.post(this.$httpUrl + '/harvest/update', this.form).then(res => res.data).then(res => {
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
            this.$axios.post(this.$httpUrl + '/harvest/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    if (this.plan === 1) {
                        this.$store.commit('setwateraction', 2);
                        this.actiondata.state = '已完成'
                        this.doplanMod()
                        this.plan = 0;
                        this.$store.commit('setwateraction', 2);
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
                this.form.recordid = row.recordid; // 收获批次
            this.form.pondid = row.pondid; // 虾塘名称
            this.form.harvesttime = row.harvesttime; // 收获时间
            this.form.rolename = row.rolename; // 操作用户
            this.form.harvestmethod = row.harvestmethod; // 收获方式
            this.form.smallshrimps = row.smallshrimps; // 小虾重量
            this.form.largeshrimps = row.largeshrimps; // 大虾重量
            this.form.totalweight = row.totalweight; // 总重
            this.form.remarks = row.remarks; // 备注
            this.form.imgsrc = row.imgsrc; // 图片
            this.form.seedlingname = row.seedlingname;

            if (this.form.imgsrc === '' || this.form.imgsrc === null) {
                this.imgshow = false;
            } else {
                this.imgshow = true;
            }

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/harvest/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/harvest/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/harvest/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.searchKeyword,


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;
                this.getPonds();

            })
        },
        loadPost2() {
            this.$axios.post(this.$httpUrl + '/harvest/listPage', {
                pageSize: 999,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData2 = res.data;


            })
        },
        quxiao(){
            this.centerDialogVisible = false;
            this.$store.commit('setwateraction', 2);
        }

    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
        this.loadPost2()
        this.getseeds();
    },
    created() {
        if (this.wateraction === 1) {
            this.plan = 1;
            this.form.rolename = JSON.parse(sessionStorage.getItem('CurUser')).fullname;
            this.form.pondid = this.actiondata.pondid;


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
  