<template>
    <div @click="OptionCardClose">
        <el-dialog :visible.sync="dialogVisible" title="药品入库" width="80%">
            <!-- 第一部分：入库批号、入库日期、经办人 -->
            <el-form :model="entryForm" label-width="100px" style="display: flex; margin: 0; padding: 10px;">
                <el-form-item label="入库批号">
                    <el-input v-model="entryForm.purchasebatchid" disabled></el-input>
                </el-form-item>
                <el-form-item label="入库日期">
                    <el-date-picker v-model="entryForm.purchasedate" type="date"></el-date-picker>
                </el-form-item>
                <el-form-item label="经办人">
                    <el-input v-model="entryForm.agent" ></el-input>
                </el-form-item>
            </el-form>
            <el-table align="center" ref="entryTable" :key="randomKey" @cell-dblclick="editData" :data="entryTableData"
                border style="height: 250px; overflow-y: auto;">
                <!-- 表格列配置 -->
                <el-table-column type="selection" width="55">
                </el-table-column>
                <el-table-column align="center" label="入库批号" prop="purchasebatchid">
                </el-table-column>
                <el-table-column align="center" label="饲料ID" prop="feedingid">

                </el-table-column>
                <el-table-column align="center" label="饲料名称" prop="feedingname">
                    <template slot-scope="scope">
                        <!-- <el-input :ref="scope.column.property"
                            v-model="scope.row.drugname" @blur="alterData(scope.row, scope.column)"></el-input> -->
                        <el-select v-if="scope.row[scope.column.property + 'isShow']" v-model="scope.row.feedingname"
                            :ref="scope.column.property" placeholder="请选择药品"
                            @change="handledrugChange($event, scope, scope.row)">
                            <el-option v-for="feeds in feeds" :key="feeds.feedingid" :label="feeds.feedname"
                                :value="feeds.feedname"></el-option>
                        </el-select>
                        <span v-else>{{ scope.row.feedingname }}</span>
                    </template>
                </el-table-column>

                <el-table-column label="入库数量" property="quantity" width="140" align="center">
                    <template slot-scope="scope">
                        <el-input v-if="scope.row[scope.column.property + 'isShow']" :ref="scope.column.property"
                            v-model="scope.row.quantity" @blur="alterData(scope.row, scope.column)"></el-input>
                        <span v-else>{{ scope.row.quantity }}</span>
                    </template>
                </el-table-column>

                <el-table-column label="单价" property="unitprice" width="140" align="center">
                    <template slot-scope="scope">
                        <el-input v-if="scope.row[scope.column.property + 'isShow']" :ref="scope.column.property"
                            v-model="scope.row.unitprice" @blur="alterData(scope.row, scope.column)"></el-input>
                        <span v-else>{{ scope.row.unitprice }}</span>
                    </template>
                </el-table-column>


                <el-table-column align="center" label="总价" prop="totalprice">
                    <template slot-scope="scope">
                        <span>{{ calculateTotalPrice(scope.row) }}</span>
                    </template>
                </el-table-column>

                <el-table-column align="center" label="有效期" property="expirydate" prop="expirydate">
                    <template slot-scope="scope">
                        <el-date-picker v-if="scope.row[scope.column.property + 'isShow']" v-model="scope.row.expirydate"
                            :ref="scope.column.property" value-format="yyyy-MM-dd" @blur="alterData(scope.row, scope.column)"></el-date-picker>
                        <span v-else>
                            {{ scope.row.expirydate }}
                        </span>
                    </template>
                </el-table-column>
                <el-table-column prop="supplier" label="供应商" width="200" align="center">
                    <template slot-scope="scope">
                    <el-input v-if="scope.row[scope.column.property + 'isShow']" :ref="scope.column.property"
                        v-model="scope.row.supplier" @blur="alterData(scope.row, scope.column)"></el-input>
                    <span v-else>{{ scope.row.supplier }}</span>
                </template>
                </el-table-column>



            </el-table>

            <!-- 表格下面的按钮区域 -->
            <div style="text-align: right; margin-top: 10px;">
                <el-button :disabled="isEditing" @click="addEntryRecord">增加记录</el-button>
                <el-button @click="deleteEntryRecord">删除记录</el-button>
            </div>
            <!-- 第三部分：总金额 -->
            <div style="text-align: right; margin-top: 10px;">
                <span>总金额：</span>
                <el-input v-model="calculateTotalAmount" disabled style="width: 100px;"></el-input>
            </div>

            <!-- 第四部分：确定和取消按钮 -->
            <span slot="footer" class="dialog-footer">
                <el-button @click="dialogVisible = false">取消</el-button>
                <el-button type="primary" @click="confirmDrugEntry">确定</el-button>
            </span>
        </el-dialog>



        <el-container style="height: 100%">
            <!-- 左侧树形节点部分 -->
            <el-aside width="200px" class="custom-tree"
                style="background-color:white; box-sizing: border-box; height: 80vh;">
                <div @contextmenu.prevent.capture>
                    <el-tree :node-key="nodeKey" :data="treeData" @node-click="handleTreeNodeClick"
                        @node-contextmenu="rightClick">
                        <template slot-scope="{ node, data }">
                            <span>
                                <!-- <i class="iconfont icon-xia" width="20px" height="20px"></i>  -->
                                <span style="width:20px; height:20px">
                                    <svg t="1709887449133" class="icon" viewBox="0 0 1024 1024" version="1.1"
                                        xmlns="http://www.w3.org/2000/svg" p-id="8012" width="20" height="20">
                                        <path
                                            d="M781.9 804.1c-180.6 19.6-361.2 19.6-541.8 0-6.6-0.7-12.6-6.7-13.3-13.3-19.1-185.8-19.1-371.7 0-557.5 0.7-6.6 6.7-12.6 13.3-13.3 180.6-19.6 361.2-19.6 541.8 0 6.6 0.7 12.6 6.7 13.3 13.3 19.1 185.8 19.1 371.7 0 557.5-0.7 6.6-6.7 12.6-13.3 13.3z"
                                            fill="#ED626A" p-id="8013"></path>
                                        <path
                                            d="M228.1 205.2c28.5-4.6 205.8-18.6 279.9-18.6s252.6 14.2 276.6 18.6c21.9-13.2 13.4-38.6 2.1-51.9-18.6-13.5-31.8-9.2-54.8-13-24-4-24.8-22.4-45.8-26.9-21-4.5-36.5 7.6-60.5 7.6s-35.9-26.9-67.4-26.9-33.4 15.2-71.4 15.9c-30.6 0.5-46.9-8.9-73.3-8-22.3 0.8-24 22-51.3 24-28.1 2.1-37.9-13.9-61.9-10.9s-20.6 18.9-35.6 26.4c-12.7 6.4-26.3 2.2-38.4 11.9-24.8 19.6 1.8 51.8 1.8 51.8zM228.1 818.8c28.5 4.6 205.8 18.6 279.9 18.6s252.6-14.2 276.6-18.6c21.9 13.2 18.6 41 7.2 54.3-18.6 13.5-18.2 11.8-41.2 15.6-24 4-31.6 16.3-52.6 20.8s-48.5-6.5-72.5-6.5-35.9 26.9-67.4 26.9-33.4-15.2-71.4-15.9c-30.6-0.5-30.3 16.8-56.7 15.9-22.3-0.8-38.7-24.6-66-26.6-28.1-2.1-31.5 8.9-55.5 5.9s-33-16-46.5-20.5-29.9 0.5-41.3-10c-11.5-10.5 7.4-59.9 7.4-59.9z"
                                            fill="#ED626A" p-id="8014"></path>
                                        <path
                                            d="M379.9 491.2c-3.3 9-7.2 14.5-11.7 16.7-4.5 2.1-10.5 1.9-18.1-0.7-5.2-2.6-8.9-6.3-11-11.2-2.1-4.8-1.1-12.5 3.2-22.9 7.3-17.7 13.9-36 19.9-54.8 5.9-18.8 10.5-37.1 13.8-54.8 1.9-9.2 5-15.1 9.2-17.6 4.3-2.5 9.7-3.4 16.3-2.7 6.6 0.5 11.3 3.3 14 8.3 2.7 5.1 3 11.9 0.9 20.4-0.7 2.6-1.4 5.3-2 8.2-0.6 2.8-1.2 5.6-2 8.2h32.3c12.8 0 21.7 2.5 26.9 7.6 5.2 5.1 7 14 5.3 26.8-1.2 8.7-3 17.1-5.5 25-2.5 7.9-5.7 15.8-9.8 23.6-5.2 9.5-10.2 15.1-14.9 16.8-4.7 1.8-10.3 1.1-16.7-2-6.4-3.3-9.9-7-10.6-11.2-0.7-4.1 1.1-10.3 5.3-18.6 2.6-4.7 4.7-9.1 6.2-13.1s2.8-7.6 3.7-10.6c0.7-2.4 0.6-3.8-0.4-4.4-0.9-0.6-3.1-0.9-6.4-0.9h-26.2c-3.3 10.6-6.7 21.2-10.3 31.6-3.5 10.4-7.4 21.3-11.7 32.6v-0.3zM470.4 594c11.6 8.7 12.3 19.3 2.1 31.6-4.3 5.4-8.2 10.3-11.9 14.5-3.7 4.3-7.3 8.2-10.8 11.7-3.5 3.5-7.2 7-11 10.5-3.8 3.4-8 7-12.8 10.8-6.6 5.2-13 7.8-19.1 7.8-7.6 0-13-2.4-16.3-7.3-3.3-4.8-5-11.8-5-20.7V499.7c0-6.1 1.3-11.1 3.9-14.9 2.6-3.8 8.2-5.7 16.7-5.7 6.6 0 11.6 2.1 15.1 6.2 3.4 4.1 5.1 8.9 5.1 14.4v108.9c0 3.8 0.2 6 0.7 6.6 0.5 0.6 1.4-0.1 2.8-2s3.1-3.9 5-6 3.8-4.4 5.7-6.7c5.4-6.1 10.3-9.9 14.7-11.2 4.4-1.4 9.4 0.2 15.1 4.7z m146.8-151.7c0 6.9-1.8 11.5-5.3 14s-8.4 3.7-14.5 3.7h-96.1c-6.2 0-11-1.2-14.5-3.7s-5.3-7.1-5.3-14c0-7.1 1.8-11.9 5.3-14.5 3.5-2.6 8.4-3.9 14.5-3.9h96.1c6.1 0 11 1.3 14.5 3.9 3.5 2.5 5.3 7.4 5.3 14.5z m-9.6 133.3c0 13.5-2.2 23-6.7 28.7-4.5 5.7-12.4 8.5-23.8 8.5H525c-11.3 0-20.2-3-26.6-8.9-6.4-5.9-9.6-15.4-9.6-28.4v-59.9c0-13.5 3.2-23 9.6-28.5 6.4-5.6 15.2-8.3 26.6-8.3h52.1c11.3 0 19.3 2.8 23.8 8.3 4.5 5.6 6.7 15.1 6.7 28.5v60z m57.1 56.7c0 13.2-3.6 24.2-10.8 33-7.2 8.7-19.2 13.6-36 14.5-8.7 0.5-17.7 0.3-26.8-0.5-9.1-0.8-19.3-3.4-30.7-7.6-7.8-3.1-12.9-6.8-15.4-11.2-2.5-4.4-2.1-10.2 1.2-17.6 2.6-5.9 6-9.5 10.1-10.8 4.1-1.3 10.3-0.7 18.6 1.9 10.2 3.3 18.4 5.6 24.6 6.7 6.3 1.2 11.1 1.3 14.5 0.4 3.4-0.9 5.7-3 6.9-6 1.2-3.1 1.8-7.2 1.8-12.4v-211c0-3.3-0.5-5.6-1.6-6.9-1.1-1.3-3-2-5.9-2H511.5c-6.4 0-11.3-1.2-14.9-3.7-3.5-2.5-5.3-7.5-5.3-15.1 0-7.1 1.8-12.2 5.3-15.2 3.5-3.1 8.5-4.6 14.9-4.6h117c7.8 0 14.1 0.5 18.8 1.6 4.7 1.1 8.4 3.1 11 6.2 2.6 3.1 4.3 7.3 5.1 12.6 0.8 5.3 1.2 12.2 1.2 20.7v227z m-98.6-105.6c0-4.3-0.9-7.1-2.7-8.7-1.8-1.5-4.4-2.3-8-2.3h-14.9c-4.3 0-7.1 1-8.5 3-1.4 2-2.1 5.3-2.1 9.8v34c0 4.7 0.6 8.2 1.9 10.3 1.3 2.1 4 3.2 8 3.2h14.9c4.7 0 7.8-0.9 9.2-2.8 1.4-1.9 2.1-6.3 2.1-13.1v-33.4z"
                                            fill="#FFFFFF" p-id="8015"></path>
                                    </svg>
                                </span>
                                {{ node.label }}

                            </span>
                        </template>


                    </el-tree>
                    <div :style="{
                        'z-index': 9999,//防止被覆盖
                        position: 'fixed',
                        left: optionCardX + 'px',
                        top: optionCardY + 'px',
                        width: 100 + 'px',
                        background: 'white',
                    }" v-show="optionCardShow" id="option-button-group">

                        <el-button class="option-card-button" @click="deleteList">删除</el-button>

                    </div>
                </div>




            </el-aside>

            <!-- 右侧信息展示部分 -->
            <el-main style="padding:0">
                <el-button @click="openDrugEntryDialog">饲料入库</el-button>
                <el-button @click="openEditDialog">编辑</el-button>

                <el-container direction="vertical" style=" box-sizing: border-box;">

                    <!-- 上半部分用 el-form 显示入库批号的信息 -->
                    <el-aside width="100%" style=" box-sizing: border-box;">
                        <el-form :model="form" ref="form" label-width="100px"
                            style="display: flex; margin: 0; padding: 10px;">
                            <el-form-item label="入库批号" style="flex: 1; margin-right: 10px;">
                                <el-input v-model="form.purchasebatchid" disabled style="width: 150px;"></el-input>
                            </el-form-item>
                            <el-form-item label="入库日期" style="flex: 1; margin-right: 10px;">
                                <el-input v-model="form.purchasedate" disabled style="width: 150px;"></el-input>
                            </el-form-item>
                            <el-form-item label="经办人" style="flex: 1;">
                                <el-input v-model="form.agent" disabled style="width: 150px;"></el-input>
                            </el-form-item>
                            <el-form-item label="总金额" style="flex: 1;">
                                <el-input v-model="form.totalprice" disabled style="width: 150px;"></el-input>
                            </el-form-item>
                        </el-form>
                    </el-aside>

                    <!-- 下半部分用 el-table 显示入库批次下的药品信息 -->
                    <el-main style="padding:0">
                        <el-table :data="tableData" height="300px" border style="width: 100%">
                            <el-table-column align="center" prop="feedingid" label="饲料ID" width="120"></el-table-column>
                            <el-table-column align="center" prop="feedingname" label="饲料名称" width="160"></el-table-column>
                            <el-table-column align="center" prop="quantity" label="入库数量" width="100"></el-table-column>
                            <el-table-column align="center" prop="expirydate" label="有效期" width="120"></el-table-column>
                            <el-table-column align="center" prop="purchasebatchid" label="进货批次ID"
                                width="140"></el-table-column>
                            <el-table-column align="center" prop="totalprice" label="总价值" width="120"></el-table-column>
                            <el-table-column align="center" prop="unitprice" label="单价" width="100"></el-table-column>
                            <el-table-column align="center" prop="supplier" label="供应商" width="120"></el-table-column>
                        </el-table>
                    </el-main>
                </el-container>
            </el-main>

        </el-container>
        <!-- 右键菜单 --> 

    </div>
</template>
  
  <!-- 其他代码 -->

  
<script>
export default {
    data() {

        return {
            isEditing: false,
            randomKey: Math.random(),
            expandDefault: [], //默认选中第一项
            regionList: [],
            defaultPropsB: {
                children: "childrenEquipmentGroupModelList",
                label: "groupName",
            },
            action: '',
            optionCardX: "",
            optionCardY: "",
            optionCardShow: false,
            optionData: [],
            node: null,
            tree: null,
            level: null,
            patientId: null,
            del_groupName: "",
            filterText: "",
            feeds: [],
            groupName: "",
            entryForm: {
                purchasebatchid: '', // 根据需要修改生成规则
                purchasedate: new Date().toISOString().slice(0, 10), // 获取 "yyyy-mm-dd" 部分                agent: '默认经办人', // 根据需要修改
                totalprice: 0,
                agent: JSON.parse(sessionStorage.getItem('CurUser')).fullname,
            },
            entryTableData: [
                // 入库明细表格数据
                // 示例：{ drugId: '001', drugName: '药品1', quantity: 10, price: 20, total: 200, editable: false }
            ],
            dialogVisible: false,
            treeData: [], // 左侧树形节点数据
            nodeKey: 'label', // 树节点的字段名，表示文本
            form: {
                purchasebatchid: '',
                purchasedate: '',
                agent: '',
                totalprice: 0
            },
            tableData: [], // 右侧表格数据
        };
    },
    computed: {
        // 计算总金额
        calculateTotalAmount() {
            return this.entryTableData.reduce((total, row) => total + row.totalprice, 0);
        },
    },
    methods: {
        handledrugChange(selectedDrugName, scope, row) {

            // console.log(selectedDrugName, this.$refs)
            // this.$refs.drugname.$refs.reference.blur();

            // 在这里根据选择的药品名称（selectedDrugName），找到对应的药品对象
            const selectedDrug = this.feeds.find(feeds => feeds.feedname === selectedDrugName);
            if (selectedDrug) {
                // 如果找到了对应的药品，更新当前行的药品ID和其他相关数据
                row.feedingid = selectedDrug.feedingid;

            }
            this.$set(row, scope.column.property + 'isShow', false);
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

        alterData(row, prop) {
            // 处理失去焦点事件，这里可以添加保存数据的逻辑
            row.editable = false;
        },

        editData(row, column) {
            row[column.property + "isShow"] = true
            //refreshTable是table数据改动时，刷新table的
            this.refreshTable()
            this.$nextTick(() => {
                this.$refs[column.property] && this.$refs[column.property].focus()
            })


        },
        alterData(row, column) {
            row[column.property + "isShow"] = false
            this.refreshTable()
        },
        refreshTable() {
            this.randomKey = Math.random()
        },



        openEditDialog() {
            this.action = 'update';
            this.isEditing = false;
            this.dialogVisible = true;
            this.entryForm = this.form;

            this.entryTableData = this.tableData
            console.log('55454', this.tableData)

        },
        deleteList() {
            // 隐藏上下文菜单
            this.optionCardShow = false;

            if (!this.node || typeof this.node.data.type === 'undefined') {
                console.error('未定义节点或节点类型');
                return;
            }

            // 获取节点类型
            const nodeType = this.node.data.type;
            console.error('8888', this.node.data.type);
            if (nodeType === 'date') {
                // 如果是日期节点，删除该节点及其所有子节点
                const parentNode = this.node.parent;
                const nodeIndex = parentNode.childNodes.indexOf(this.node);
                parentNode.childNodes.splice(nodeIndex, 1);

                // 获取所有子节点的 label
                const childLabels = this.node.childNodes.map(child => child.data.label);
                console.log('7777', childLabels)
                // 调用接口传递删除信息
                this.$axios.delete(this.$httpUrl + '/feedpuritems/deleteDateNode', { params: { childLabels: childLabels.join(',') } }).then(response => {
                    // 处理接口返回的结果
                    if (response.status == 200) {
                        // 假设this.node.data.label是一个包含日期字符串的变量
                        var dateString = this.node.data.label;
                        this.deldate(this.node.data.label.replace(/年|月/g, '-').replace(/日/, ''));

                    } else {

                        this.$message({
                            message: '删除失败!',
                            type: 'error'
                        })
                    }
                }).catch(error => {
                    console.error('删除日期节点时出错:', error);
                });

            } else if (nodeType === 'batch') {
                // 如果是批次节点，删除该节点
                const parentNode = this.node.parent;
                const nodeIndex = parentNode.childNodes.indexOf(this.node);
                parentNode.childNodes.splice(nodeIndex, 1);
                console.log('6666', this.node.data.label)
                // 调用接口传递删除信息
                this.$axios.delete(this.$httpUrl + '/feedpuritems/pcdel?purchasebatchid=' + this.node.data.label)
                    .then(response => {
                        // 处理接口返回的结果
                        console.log(response);
                        if (response.status == 200) {
                            this.delpur(this.node.data.label);
                        } else {
                            this.$message({
                                message: '删除失败!',
                                type: 'error'
                            })
                        }
                    }).catch(error => {
                        console.error('删除批次节点时出错:', error);
                    });

            } else {
                console.error('未知节点类型:', nodeType);
            }
        },
        delpur(id) {
            this.$axios.delete(this.$httpUrl + '/feedpur/del?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '删除成功!',
                        type: 'success'
                    })
                } else {
                    this.$message({
                        message: '删除失败!',
                        type: 'error'
                    })
                }
            })

        },
        deldate(id) {
            this.$axios.delete(this.$httpUrl + '/feedpur/pcdel?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '删除成功!',
                        type: 'success'
                    })
                } else {
                    this.$message({
                        message: '删除失败!',
                        type: 'error'
                    })
                }
            })

        },
        rightClick(e, data, n, t) {
            this.optionCardShow = false;
            this.optionCardX = e.x; // 让右键菜单出现在鼠标右键的位置
            this.optionCardY = e.y;
            this.optionData = data;
            this.node = n; // 将当前节点保存
            this.tree = t;
            this.optionCardShow = true; // 展示右键菜单
            this.level = data.level;
            this.del_groupName = data.groupName;
        },
        OptionCardClose(event) {
            var currentCli = document.getElementById("option-button-group");
            if (currentCli) {
                if (!currentCli.contains(event.target)) {
                    //点击到了id为option-button-group以外的区域，就隐藏菜单
                    this.optionCardShow = false;
                }
            }
        },
        calculateTotalPrice(row) {
            // 计算每行的总价
            row.totalprice = row.quantity * row.unitprice;
            return row.totalprice;
        },

        addEntryRecord() {
            // 增加一条空白记录

            this.entryTableData.push({ purchasebatchid: this.entryForm.purchasebatchid, feedingid: '', feedingname: '', quantity: 0, unitprice: 0, totalprice: 0, supplier: '', editable: true });
        },
        deleteEntryRecord() {
            // 获取选中的行的索引数组
            const selectedIndexes = this.$refs.entryTable.selection.map(selection => selection.$index);

            // 检查是否有选中的行
            if (selectedIndexes.length === 0) {
                this.$message({
                    message: '请先选中要删除的记录',
                    type: 'warning'
                });
                return;
            }

            // 根据选中的索引删除对应的行
            selectedIndexes.sort((a, b) => b - a); // 降序排序以防删除时索引错乱
            selectedIndexes.forEach(index => {
                this.entryTableData.splice(index, 1);
            });

            // 清空表格的选中状态
            this.$refs.entryTable.clearSelection();
        },

        // 关闭对话框
        UpdateDrugStock() {
            this.$axios.post(this.$httpUrl + '/feedpuritems/execute-stored-procedure')
                .then(res => {
                    console.log('999999999999', res);
                    if (res.status === 200) {
                        this.$message({
                            message: '存储过程执行成功!',
                            type: 'success'
                        })
                        this.$axios.post(this.$httpUrl + '/feedpuritems/execute-stored-procedure1')
                            .then(res => {
                                console.log('999999999999', res);
                                if (res.status === 200) {
                                    this.$message({
                                        message: '存储过程2执行成功!',
                                        type: 'success'
                                    })
                                } else {
                                    this.$message({
                                        message: '存储过程执行失败!',
                                        type: 'error'
                                    })
                                }
                            })
                            .catch(error => {
                                console.error('存储过程2执行出错:', error);
                                this.$message({
                                    message: '存储过程执行出错，请查看控制台日志获取更多信息。',
                                    type: 'error'
                                })
                            });
                    } else {
                        this.$message({
                            message: '存储过程执行失败!',
                            type: 'error'
                        })
                    }
                })
                .catch(error => {
                    console.error('存储过程执行出错:', error);
                    this.$message({
                        message: '存储过程执行出错，请查看控制台日志获取更多信息。',
                        type: 'error'
                    })
                });

        },


        confirmDrugEntry() {
            // 将表格中的字段整合到entryForm中
            if (this.action === 'add') {
                // 调用保存请求
                if (!this.entryTableData || this.entryTableData.length === 0) {
                    this.$message({
                        message: '饲料为空!',
                        type: 'error'
                    });
                } else {
                    this.entryForm.totalprice = this.calculateTotalAmount;
                    console.log('4545', this.entryForm)
                    this.$axios.post(this.$httpUrl + '/feedpur/save', this.entryForm)
                        .then(res => res.data)
                        .then(res => {
                            console.log(res);
                            if (res.code == 200) {

                                this.$message({
                                    message: '保存成功!',
                                    type: 'success'
                                });

                            } else {
                                this.$message({
                                    message: '保存失败!',
                                    type: 'error'
                                });
                            }
                        });
                    console.log('789', this.entryTableData)
                    this.$axios.post(this.$httpUrl + '/feedpuritems/saveall', this.entryTableData)
                        .then(res => res.data)
                        .then(res => {
                            console.log(res);
                            if (res.code == 200) {
                                this.UpdateDrugStock();
                                this.$message({
                                    message: '保存成功!',
                                    type: 'success'
                                });
                                this.loadtreedata();
                            } else {
                                this.$message({
                                    message: '保存失败!',
                                    type: 'error'
                                });
                            }
                        });

                    this.dialogVisible = false;

                }
            } else {
                if (!this.entryTableData || this.entryTableData.length === 0) {
                    this.$message({
                        message: '药品为空!',
                        type: 'error'
                    });
                } else {
                    this.entryForm.totalprice = this.calculateTotalAmount;
                    console.log('45452', this.entryForm)
                    this.$axios.post(this.$httpUrl + '/feedpur/update', this.entryForm)
                        .then(res => res.data)
                        .then(res => {
                            console.log(res);
                            if (res.code == 200) {
                                this.$message({
                                    message: '更新成功!',
                                    type: 'success'
                                });

                            } else {
                                this.$message({
                                    message: '保存失败!',
                                    type: 'error'
                                });
                            }
                        });
                    console.log('7892', this.entryTableData)
                    this.$axios.post(this.$httpUrl + '/feedpuritems/updateall', this.entryTableData)
                        .then(res => res.data)
                        .then(res => {
                            console.log(res);
                            if (res.code == 200) {
                                this.UpdateDrugStock();
                                this.$message({
                                    message: '更新成功2!',
                                    type: 'success'
                                });
                                this.loadtreedata();
                            } else {
                                this.$message({
                                    message: '保存失败!',
                                    type: 'error'
                                });
                            }
                        });

                    this.dialogVisible = false;
                }
            }



        },
        openDrugEntryDialog() {
            // 生成入库批号
            this.action = 'add';
            const currentDate = new Date();
            const formattedDate = currentDate.toLocaleDateString('zh-CN', { year: 'numeric', month: '2-digit', day: '2-digit' }).replace(/\//g, '');
            this.entryTableData = [];
            // 获取当前日期的批次计数
            const batchCount = this.treeData.reduce((count, dateNode) => {
                const nodeDate = dateNode.type === 'date' ? dateNode.label.replace(/年|月|日/g, '') : '';
                if (nodeDate === formattedDate) {
                    count += dateNode.children.length;
                }
                return count;
            }, 0);

            // 将批次计数加一，并格式化为两位数字
            let batchNumber = (batchCount + 1).toString().padStart(2, '0');
            let newPurchaseBatchId = formattedDate + batchNumber;

            // 检查是否有重复的入库编号
            while (this.hasDuplicateBatchId(newPurchaseBatchId)) {

                batchNumber = (parseInt(batchNumber) + 1).toString().padStart(2, '0');
                newPurchaseBatchId = formattedDate + batchNumber;
            }

            // 设置入库批号
            this.entryForm.purchasebatchid = newPurchaseBatchId;

            // 打开对话框
            this.dialogVisible = true;
        },
        hasDuplicateBatchId(newPurchaseBatchId) {
            // 检查是否有重复的入库编号
            console.log('123');
            return this.treeData
                .filter(dateNode => dateNode.type === 'date')
                .some(dateNode => {
                    return dateNode.children.some(batchNode => {
                        return batchNode.type === 'batch' && batchNode.label === newPurchaseBatchId;
                    });
                });
        },



        // 处理树节点点击事件
        handleTreeNodeClick(node) {
            console.log('1111', node)
            // 判断节点类型，执行相应的操作
            if (node.type === 'batch') {
                // 加载批次信息
                console.log('1111', node)
                this.loadBatchInfo(node);
                // 加载批次下药品信息
                this.loadBatchDrugs(node);
            }
        },
        // 加载入库批次信息
        loadBatchInfo(node) {
            console.log('000', node);
            // 根据 node.id 或其他标识加载批次信息，更新 this.form 中的数据
            this.form.purchasebatchid = node.label;
            this.form.purchasedate = node.batchInfo.purchasedate;
            this.form.agent = node.batchInfo.agent;
            this.form.totalprice = node.batchInfo.totalprice;
        },
        // 新增 formatDate 方法用于格式化日期
        formatDate(dateString) {
            const options = { year: 'numeric', month: '2-digit', day: '2-digit' };
            const date = new Date(dateString);
            return date.toLocaleDateString('zh-CN', options).replace(/\//g, '-');
        },
        // 新增 formatDisplayDate 方法用于格式化显示的日期
        formatDisplayDate(dateString) {
            const [year, month, day] = dateString.split('-');
            return `${year}年${month}月${day}日`;
        },
        // 加载批次下药品信息
        loadBatchDrugs(node) {
            const batchId = node.label;
            console.log(node.label);
            this.$axios.post(this.$httpUrl + '/feedpuritems/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: batchId
            }).then(res => res.data).then(res => {
                console.log('777', res);
                this.tableData = res.data;
            })
        },
        loadtreedata() {
            this.$axios.post(this.$httpUrl + '/feedpur/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            })
                .then(res => res.data)
                .then(res => {
                    console.log('535353535353535', res);

                    // 初始化树形节点数据
                    const treeData = [];
                    // 使用 Map 进行年份分组
                    const yearMap = new Map();
                    res.data.forEach(item => {
                        const year = new Date(item.purchasedate).getFullYear();
                        if (!yearMap.has(year)) {
                            yearMap.set(year, new Map());
                        }
                        const monthMap = yearMap.get(year);
                        const month = new Date(item.purchasedate).getMonth() + 1;
                        if (!monthMap.has(month)) {
                            monthMap.set(month, []);
                        }
                        monthMap.get(month).push(item);
                    });

                    // 构建树形节点
                    yearMap.forEach((monthMap, year) => {
                        const yearNode = { label: year.toString() + '年', children: [] };
                        monthMap.forEach((batchList, month) => {
                            const monthNode = { label: month.toString() + '月', children: [] };
                            batchList.forEach(item => {
                                const batchNode = { label: item.purchasebatchid, type: 'batch', batchInfo: item };
                                monthNode.children.push(batchNode);
                            });
                            yearNode.children.push(monthNode);
                        });
                        treeData.push(yearNode);
                    });

                    console.log('66', treeData);
                    this.treeData = treeData;
                    console.log(this.treeData)
                })
                .catch(error => {
                    console.error('Error fetching tree data:', error);
                });
        }
    },
    created() {
        // 示例：加载左侧树形节点数据 drugpur
        this.loadtreedata();
        this.getfeeds()
    },
};
</script>
  
<style scoped>
/* 设置树节点字体大小 */
.custom-tree .el-tree-node__label {
    font-size: 18px;
    /* 调整字体大小为16px，根据需要调整大小 */
}

.option-card-button {
    width: 100%;
    margin-left: 0;
    font-size: 10px;
    border-radius: 0;
}
</style>
  