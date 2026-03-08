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
            <el-table-column prop="recordid" label="操作批次" width="150" align="center">
            </el-table-column>
            <el-table-column prop="pondid" label="虾塘编号" width="150" align="center">
            </el-table-column>
            <el-table-column prop="changetime" label="操作时间" align="center" width="150">
                <template slot-scope="scope">
                    {{ formatDate(scope.row.changetime) }}
                </template>
            </el-table-column>
            <el-table-column prop="changemethod" label="换水方式" align="center">

            </el-table-column>

            <el-table-column prop="rolename" label="操作用户" align="center">
            </el-table-column>

            <el-table-column prop="addedwatervolume" label="液位控制(cm)" align="center">
            </el-table-column>
            <!-- <el-table-column prop="drainwatervolume" label="排水量" align="center">
            </el-table-column> -->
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

            <el-table-column prop="operate" label="操作" width="150" align="center">
                <template slot-scope="scope">

                    <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>

                    <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.recordid)">
                        <el-button slot="reference" size="small" type="danger">删除</el-button>
                    </el-popconfirm>
                </template>

            </el-table-column>

        </el-table>

        <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="55%" center>

            <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                <el-row>
                    <el-col :span="10">
                        <el-form-item label="排水或加水" prop="changemethod">
                            <el-select v-model="form.changemethod" placeholder="请选择换水方法"
                                @change="handleInoutTypeChange($event)">
                                <el-option label="排水" value="排水"></el-option>
                                <el-option label="进水" value="进水"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="记录编号">
                            <el-input v-model="form.recordid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>

                <!-- 第二行 -->
                <el-row>
                    <el-col :span="30">
                        <el-form-item label="虾塘编号" prop="pondid">
                            <el-col :span="18">
                                <el-checkbox-group v-model="form.pondid">
                                    <el-checkbox v-for="pond in ponds" :key="pond.pondid" :label="pond.pondname">{{
                                        pond.pondname
                                    }}</el-checkbox>
                                </el-checkbox-group>
                            </el-col>
                        </el-form-item>
                    </el-col>

                </el-row>

                <el-row>
                    <el-col :span="10">
                        <el-form-item label="换水时间" prop="changetime">
                            <el-date-picker type="datetime" v-model="form.changetime" value-format="yyyy-MM-ddTHH:mm:ss"
                                placeholder="点击选择日期时间"></el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item label="记录人员">
                            <el-col :span="14">
                                <el-input v-model="form.rolename"></el-input>
                            </el-col>
                        </el-form-item>
                    </el-col>
                </el-row>


                <!-- 一行 -->


                <el-form-item label="液位控制(cm)" prop="addedwatervolume" label-width="120px">
                    <el-input-number v-model.number="form.addedwatervolume" controls-position="right"></el-input-number>
                </el-form-item>

                <!-- <el-col :span="10">
                            <el-form-item label="排水量" prop="drainwatervolume">
                                <el-input-number v-model.number="form.drainwatervolume" controls-position="right"
                                    :disabled="disableFormElementsps"></el-input-number>
                            </el-form-item>
                        </el-col> -->



                <el-form-item label="备注" prop="remarks">
                    <el-col :span="15">
                        <el-input type="textarea" v-model="form.remarks" :rows="3" autosize></el-input>
                    </el-col>
                </el-form-item>
                <el-form-item label="图片" prop="imgsrc">
                    <el-col :span="15">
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

                    </el-col>
                </el-form-item>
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
            ponds: [],
            plan: 0,
            totalCount: '',
            disableFormElementsjs: true,
            disableFormElementsps: true,
            centerDialogVisible: false,
            form: {
                recordid: '',  // 与换水表的记录编号对应
                pondid: [],    // 与换水表的塘口编号对应
                changetime: '', // 与换水表的换水时间对应
                changemethod: '', // 与换水表的换水方法对应
                rolename: '',  // 与换水表的角色名称对应
                addedwatervolume: '', // 与换水表的加水量对应
                drainwatervolume: '', // 与换水表的排水量对应
                remarks: '',   // 与换水表的备注对应
                imgsrc: ''
            },
            rules: {
                changemethod: [{ required: true, message: '请选择换水方法', trigger: 'change' }],
                recordid: [{ required: true, message: '请输入记录编号', trigger: 'blur' }],
                pondid: [{ required: true, message: '请选择虾塘编号', trigger: 'change' }],
                changetime: [{ required: true, message: '请选择换水时间', trigger: 'change' }],
                rolename: [{ required: true, message: '请输入角色名称', trigger: 'blur' }],
                addedwatervolume: [{ required: true, message: '请输入进水量', trigger: 'blur' }],
                drainwatervolume: [{ required: true, message: '请输入排水量', trigger: 'blur' }],
            },
            searchKeyword: '',
            pageSize: 10,
            pageNum: 1,
            total: 0
        }
    },
    computed: {
        // 计算属性，实时更新库存总额
        ...mapState(['wateraction']),
        ...mapState(['actiondata']),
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
        handleInoutTypeChange(data) {
            // 如果是编辑操作
            if (this.action === 'update') {
                // 不执行生成记录编号的操作，直接返回
                return;
            }
            // 否则，执行生成记录编号的操作
            this.generateRecordId();
        },
        getNextNumber(type) {

            const typeCount = this.tableData.filter(item => item.changemethod === type).length + 1;
            return typeCount;
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            const type = this.form.changemethod;

            if (this.form.changemethod === '进水') {
                console.log('00000000000000000000', this.form.changemethod)
                const number = this.getNextNumber('进水'); // 递增的数字
                this.form.recordid = `change${year}${month}${day}${'B'}${number}`;
            } else {
                const number = this.getNextNumber('排水'); // 递
                this.form.recordid = `change${year}${month}${day}${'A'}${number}`;
            }


            // 生成记录ID

        },
        add() {
            //清空表单
            this.imgshow = false;
            this.action = 'add';
            console.log(this.action)
            this.form = {
                recordid: '',  // 与换水表的记录编号对应
                pondid: [],    // 与换水表的塘口编号对应
                changetime: '', // 与换水表的换水时间对应
                changemethod: '', // 与换水表的换水方法对应
                rolename: JSON.parse(sessionStorage.getItem('CurUser')).fullname,  // 与换水表的角色名称对应
                addedwatervolume: '', // 与换水表的加水量对应
                drainwatervolume: '', // 与换水表的排水量对应
                remarks: '',   // 与换水表的备注对应
                imgsrc: ''
            },

                this.centerDialogVisible = true;

        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    this.form.pondid = this.form.pondid.join(',');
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
            this.$axios.post(this.$httpUrl + '/waterchangerecords/update', this.form).then(res => res.data).then(res => {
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
        doSave() {
            console.log(6);
            this.$axios.post(this.$httpUrl + '/waterchangerecords/save', this.form).then(res => res.data).then(res => {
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
        mod(row) {
            console.log(row)
            this.action = 'update',
                this.form.recordid = row.recordid; // 换水表的记录编号
            // 判断 row.pondid 是否为空
            if (row.pondid) {
                this.form.pondid = row.pondid.split(',');
            } else {
                // 如果为空，设置默认值
                this.form.pondid = [];
            }
            this.form.changetime = row.changetime; // 换水表的换水时间
            this.form.changemethod = row.changemethod; // 换水表的换水方法
            this.form.rolename = row.rolename; // 换水表的角色名称
            this.form.addedwatervolume = row.addedwatervolume; // 换水表的加水量
            this.form.drainwatervolume = row.drainwatervolume; // 换水表的排水量
            this.form.remarks = row.remarks; // 换水表的备注
            this.form.imgsrc = row.imgsrc;
            if (this.form.imgsrc === '' || this.form.imgsrc === null) {
                this.imgshow = false;
            } else {
                this.imgshow = true;
            }

            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/waterchangerecords/del?id=' + id).then(res => res.data).then(res => {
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
            this.$axios.get(this.$httpUrl + '/waterchangerecords/listPage')
                .then(response => {
                    console.log(response.data);
                    this.tableData = response.data;
                })
                .catch(error => {
                    console.error('Error fetching data:', error);
                });
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/waterchangerecords/listPage', {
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
        this.getPonds()
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
        this.getPonds();
    },
    created() {
        if (this.wateraction === 1) {
            this.plan = 1;
            this.form.pondid = this.actiondata.pondid.split(',');
            this.form.changemethod = this.actiondata.changemethod;
            console.log('34444444444', this.form.changemethod)
            this.form.rolename = JSON.parse(sessionStorage.getItem('CurUser')).fullname;
            setTimeout(() => {
                this.generateRecordId();
            }, 1000);

            this.$nextTick(() => {
                // 在下一个事件循环中打开对话框
                this.centerDialogVisible = true
            });
        }
    }

}
</script>
  
<style scoped>
/* 也没有样式 */
</style>
  