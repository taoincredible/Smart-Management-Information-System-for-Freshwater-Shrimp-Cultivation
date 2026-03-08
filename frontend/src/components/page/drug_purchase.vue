<template>
    <div @click="OptionCardClose">
        <el-dialog :visible.sync="dialogVisible" title="药品入库" width="80%">
            <!-- 第一部分：入库批号、入库日期、经办人 -->
            <el-form :model="entryForm" label-width="100px" style="display: flex; margin: 0; padding: 10px;">
                <el-form-item label="入库批号">
                    <el-input v-model="entryForm.purchasebatchid" disabled></el-input>
                </el-form-item>
                <el-form-item label="入库日期">
                    <el-date-picker v-model="entryForm.purchasedate" type="date"
                        @change="handleDateChange"></el-date-picker>
                </el-form-item>
                <el-form-item label="经办人">
                    <el-input v-model="entryForm.agent"></el-input>
                </el-form-item>
            </el-form>
            <el-table align="center" ref="entryTable" :key="randomKey" @cell-dblclick="editData" :data="entryTableData"
                border style="height: 250px; overflow-y: auto;">
                <!-- 表格列配置 -->
                <el-table-column type="selection" width="55">
                </el-table-column>
                <el-table-column align="center" label="入库批号" prop="purchasebatchid" width="100">
                </el-table-column>
                <el-table-column align="center" label="药品ID" prop="drugid" property="drugid" width="100">
                    <template slot-scope="scope">

                        <span>{{ scope.row.drugid }}</span>
                    </template>
                </el-table-column>
                <el-table-column align="center" label="药品名称" prop="drugname" property="drugname">
                    <template slot-scope="scope">
                        <!-- <el-input :ref="scope.column.property"
                            v-model="scope.row.drugname" @blur="alterData(scope.row, scope.column)"></el-input> -->

                        <el-select v-if="scope.row[scope.column.property + 'isShow']" v-model="scope.row.drugname"
                            :ref="scope.column.property" placeholder="请选择药品"
                            @change="handledrugChange($event, scope, scope.row)">
                            <el-option v-for="meds in meds" :key="meds.drugid" :label="meds.drugname"
                                :value="meds.drugname"></el-option>
                        </el-select>


                        <span v-else>{{ scope.row.drugname }}</span>
                    </template>
                </el-table-column>

                <el-table-column align="center" label="入库数量" property="quantity" width="80">
                    <template slot-scope="scope">
                        <el-input v-if="scope.row[scope.column.property + 'isShow']" :ref="scope.column.property"
                            v-model="scope.row.quantity" @blur="alterData(scope.row, scope.column)"></el-input>
                        <span v-else>{{ scope.row.quantity }}</span>
                    </template>
                </el-table-column>

                <el-table-column label="单价" property="unitprice" width="80" align="center">
                    <template slot-scope="scope">
                        <el-input v-if="scope.row[scope.column.property + 'isShow']" :ref="scope.column.property"
                            v-model="scope.row.unitprice" @blur="alterData(scope.row, scope.column)"></el-input>
                        <span v-else>{{ scope.row.unitprice }}</span>
                    </template>
                </el-table-column>

                <el-table-column align="center" prop="guige" label="规格" width="80">
                    <template slot-scope="scope">

                        <span>{{ scope.row.guige }}</span>
                    </template>

                </el-table-column>



                <el-table-column label="总价" prop="totalprice" align="center" width="80">
                    <template slot-scope="scope">
                        <span>{{ calculateTotalPrice(scope.row) }}</span>
                    </template>
                </el-table-column>

                <el-table-column label="有效期" property="expirydate" prop="expirydate" align="center" width="100">
                    <template slot-scope="scope">

                        <el-date-picker v-if="scope.row[scope.column.property + 'isShow']" v-model="scope.row.expirydate"
                            :ref="scope.column.property" value-format="yyyy-MM-dd"
                            @blur="alterData(scope.row, scope.column)"></el-date-picker>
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
                style="background-color:white; box-sizing: border-box; height: 79vh;">
                <div @contextmenu.prevent.capture>
                    <el-tree ref="tree" node-key="id" :data="treeData" @node-click="handleTreeNodeClick" accordion
                        :highlight-current="true" :default-expanded-keys="treeExpandData" @node-contextmenu="rightClick">
                        <template slot-scope="{ node, data }">
                            <span>
                                <!-- <i class="iconfont icon-xia" width="20px" height="20px"></i>  -->
                                <span style="width:20px; height:20px">
                                    <svg t="1709882352126" class="icon" viewBox="0 0 1024 1024" version="1.1"
                                        xmlns="http://www.w3.org/2000/svg" p-id="6949" width="20" height="20">
                                        <path
                                            d="M812.739059 365.607418v607.891105H204.815985v-607.891105h607.923074z m-113.777778 370.521058v-122.95289h-129.954107v-129.954107h-122.984858v129.954107h-129.954107v122.95289h129.954107v129.986076h122.984858v-129.986076h129.954107z"
                                            fill="#42BC90" p-id="6950"></path>
                                        <path d="M812.739059 365.19182H204.815985l134.941275-122.153663h338.040523z"
                                            fill="#FFB578" p-id="6951"></path>
                                        <path
                                            d="M698.961281 613.175586v122.95289h-129.954107v129.986076h-122.984858v-129.986076h-129.954107v-122.95289h129.954107v-129.954107h122.984858v129.954107z"
                                            fill="#FF4893" p-id="6952"></path>
                                        <path d="M339.75726 58.35307h338.040523v122.153664h-338.040523z" fill="#FFB578"
                                            p-id="6953"></path>
                                        <path
                                            d="M812.742256 995.880041H204.815985a22.378321 22.378321 0 0 1-22.378321-22.378321v-607.891105a22.378321 22.378321 0 0 1 22.378321-22.378321h607.923074a22.378321 22.378321 0 0 1 22.378321 22.378321v607.891105a22.371927 22.371927 0 0 1-22.375124 22.378321z m-585.54795-44.756642h563.166432v-563.134463H227.194306v563.134463z"
                                            fill="#4F46A3" p-id="6954"></path>
                                        <path
                                            d="M812.742256 387.570141H204.815985a22.378321 22.378321 0 0 1-15.019051-38.970247l134.941276-122.153664a22.365533 22.365533 0 0 1 15.01905-5.789591h338.040523a22.378321 22.378321 0 0 1 15.019051 5.789591l134.941275 122.153664a22.378321 22.378321 0 0 1-15.015853 38.970247z m-549.857725-44.756642h491.789179l-85.497974-77.397021H348.382504l-85.497973 77.397021zM677.80098 202.885055h-338.040523a22.378321 22.378321 0 0 1-22.378321-22.378321v-122.153664a22.378321 22.378321 0 0 1 22.378321-22.378321h338.040523a22.378321 22.378321 0 0 1 22.378321 22.378321v122.153664a22.378321 22.378321 0 0 1-22.378321 22.378321z m-315.665399-44.756642h293.283881v-77.397022h-293.283881v77.397022zM569.007174 888.496069h-122.984858a22.378321 22.378321 0 0 1-22.378321-22.378321v-107.607755h-107.575786a22.378321 22.378321 0 0 1-22.378321-22.378321v-122.952889a22.378321 22.378321 0 0 1 22.378321-22.378321h107.575786v-107.575786a22.378321 22.378321 0 0 1 22.378321-22.378321h122.984858a22.378321 22.378321 0 0 1 22.378321 22.378321v107.575786h107.575786a22.378321 22.378321 0 0 1 22.378321 22.378321v122.952889a22.378321 22.378321 0 0 1-22.378321 22.378321h-107.575786v107.607755a22.378321 22.378321 0 0 1-22.378321 22.378321z m-100.60334-44.756642h78.228216v-107.607755a22.378321 22.378321 0 0 1 22.378321-22.378321h107.575786v-78.196247h-107.575786a22.378321 22.378321 0 0 1-22.378321-22.378321v-107.575786h-78.228216v107.575786a22.378321 22.378321 0 0 1-22.378321 22.378321h-107.575786v78.196247h107.575786a22.378321 22.378321 0 0 1 22.378321 22.378321v107.607755z"
                                            fill="#4F46A3" p-id="6955"></path>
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
                <el-input v-model="searchKeywordinput" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                    style="width:200px"></el-input>
                <el-button type="primary" @click="loadPost2">查询</el-button>
                <el-button @click="openDrugEntryDialog">药品入库</el-button>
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
                        <el-table :data="tableData" height="470px" border style="width: 100%" class="custom-table">
                            <el-table-column align="center" prop="drugid" label="药品ID" width="120"></el-table-column>
                            <el-table-column align="center" prop="drugname" label="药品名称" width="160"></el-table-column>
                            <el-table-column align="center" prop="unitprice" label="单价" width="80"></el-table-column>
                            <el-table-column align="center" prop="quantity" label="入库数量" width="80"></el-table-column>
                            <el-table-column align="center" prop="guige" label="规格" width="80"></el-table-column>
                            <el-table-column align="center" prop="expirydate" label="有效期" width="120"></el-table-column>
                            <el-table-column align="center" prop="purchasebatchid" label="进货批次ID"
                                width="140"></el-table-column>
                            <el-table-column align="center" prop="totalprice" label="总价值" width="80"></el-table-column>
                            <el-table-column align="center" prop="supplier" label="供应商" width="190"></el-table-column>
                        </el-table>
                        <!-- 分页组件 -->
                        <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
                            :current-page="pageNum" :page-sizes="[10, 15, 20, 25]" :page-size="pageSize"
                            layout="total, sizes, prev, pager, next, jumper" :total="total">
                        </el-pagination>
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
            isEditing: true,
            pageSize: 10,
            pageNum: 1,
            total: 0,
            totalCount: '',
            searchKeywordinput: '',
            batchId: '',
            treeExpandData: [],
            randomKey: Math.random(),
            expandDefault: [], //默认选中第一项
            regionList: [],
            meds: [],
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
        handleDateChange(value) {
            // 在这里处理日期变化事件  this.entryForm.purchasebatchid
            const index = this.entryForm.purchasebatchid.slice(-2);
            const formattedDate = this.formatDate1(value);
            console.log('日期变化:', formattedDate);
            this.entryForm.purchasebatchid = formattedDate + index;
        },
        formatDate1(date) {
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');
            return `${year}${month}${day}`;
        },
        expandParentNode(yearNodeId) {

            // 将要展开的节点的 id 添加到 treeExpandData 中

            this.treeExpandData = [];
            this.treeExpandData.push(yearNodeId);
            //收缩其他节点
            let other_nodes = this.$refs.tree._props.data.filter(item1 => item1.id !== yearNodeId);
            console.log('0000000000', other_nodes)
            other_nodes.forEach((item) => {
                console.log('35353535', this.$refs.tree.store)
                this.$refs.tree.store.nodesMap[item.id].expanded = false;
            })
        },
        loadPost2() {
            console.log(this.searchKeywordinput)
            // 发送请求，根据pageNum获取对应页的数据
            this.$axios.post(this.$httpUrl + '/drugin/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum, // 使用最新的pageNum值
                searchKeyword: this.searchKeywordinput // 可以根据需要传递搜索关键字
            }).then(res => {

                console.log('8787', this.searchKeywordinput.length);
                this.tableData = res.data.data;
                this.totalCount = res.data.total;
                this.total = res.data.total;
                let year;

                if (this.searchKeywordinput.length < 98) {
                    year = this.searchKeywordinput.substring(0, 4);
                } else {
                    // 如果没有-，则将整个this.searchKeyword作为年份
                    year = this.searchKeywordinput;
                }

                this.treeData.forEach(yearNode => {

                    if (yearNode.label.includes(year)) {
                        const parentNode = this.$refs.tree.getNode(yearNode);
                        // // 展开父节点
                        console.log('00000000000001', parentNode);
                        this.expandParentNode(parentNode.data.id);
                        this.$nextTick(() => {
                            this.$refs.tree.setCurrentKey(parentNode.data.id);
                            this.handleTreeNodeClick(node.data, node)
                        })
                        if (this.searchKeywordinput.length < 8) {
                            let searchMonth = this.searchKeywordinput.substring(4, 6); // 获取搜索关键字中的月份部分
                            if (searchMonth.startsWith('0')) {
                                searchMonth = searchMonth.substring(1);
                            }
                            console.log('343434343', searchMonth)
                            // const chineseMonth = this.convertNumberToChineseMonth(searchMonth); // 转换数字月份为中文月份

                            yearNode.children.forEach(monthNode => {
                                if (monthNode.label === searchMonth + '月') {
                                    console.log('7878787', monthNode)

                                    var node = this.$refs.tree.getNode(monthNode)
                                    console.log('78787872', node)
                                    this.$nextTick(() => {
                                        this.$refs.tree.setCurrentKey(node.data.id);
                                        this.handleTreeNodeClick(node.data, node)
                                    })

                                }
                            });
                        } else {
                            let searchMonth = this.searchKeywordinput.substring(4, 6); // 获取搜索关键字中的月份部分
                            if (searchMonth.startsWith('0')) {
                                searchMonth = searchMonth.substring(1);
                            }
                            console.log('66666', searchMonth)
                            // const chineseMonth = this.convertNumberToChineseMonth(searchMonth); // 转换数字月份为中文月份
                            yearNode.children.forEach(monthNode => {
                                if (monthNode.label === searchMonth + '月') {
                                    console.log('7878787', monthNode)
                                    monthNode.children.forEach(idnode => {
                                        if (idnode.label === this.searchKeywordinput) {
                                            var node = this.$refs.tree.getNode(idnode)
                                            console.log('78787872', node)
                                            this.$nextTick(() => {
                                                this.$refs.tree.setCurrentKey(node.data.id);
                                                this.handleTreeNodeClick(node.data, node)
                                            })
                                        }
                                    })


                                }
                            });
                        }

                    }
                });


            });
        },
        handleSizeChange(val) {//页码的更换
            this.pageSize = val;
            this.$axios.post(this.$httpUrl + '/drugin/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                searchKeyword: this.batchId
            }).then(res => res.data).then(res => {
                console.log('777', res);
                this.tableData = res.data;
                this.total = res.total;
                this.totalCount = res.total;
            })
            console.log('每页条' + val);
        },
        handleCurrentChange(val) {
            console.log('当前页:' + val);
            this.pageNum = val;

            // 发送请求，根据pageNum获取对应页的数据
            this.$axios.post(this.$httpUrl + '/drugin/listPage', {
                pageSize: this.pageSize,
                pageNum: val,
                searchKeyword: this.batchId
            }).then(res => res.data).then(res => {
                console.log('777', res);
                this.tableData = res.data;
                this.total = res.total;
                this.totalCount = res.total;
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
                    guige: item.guige
                    // 其他字段省略，如果需要其他字段也可以在这里添加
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
            this.getMeds();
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
            if (nodeType === 'year') {
                // 如果是日期节点，删除该节点及其所有子节点
                const parentNode = this.node.parent;
                const nodeIndex = parentNode.childNodes.indexOf(this.node);
                parentNode.childNodes.splice(nodeIndex, 1);
                const year = this.node.data.id;
                console.log('333333333333333333', parentNode, nodeIndex, year)

                this.$axios.delete(this.$httpUrl + '/drugin/delyear', {
                    params: {
                        year: year
                    }
                }).then(response => {
                    // 处理接口返回的结果
                    if (response.status == 200) {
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
                }).catch(error => {
                    console.error('删除父节点时出错:', error);
                });
                this.$axios.delete(this.$httpUrl + '/drugpur/delyear', {
                    params: {
                        year: year
                    }
                }).then(response => {
                    // 处理接口返回的结果
                    if (response.status == 200) {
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
                }).catch(error => {
                    console.error('删除父节点时出错:', error);
                });
            } else if (nodeType === 'month') {
                const parentNode = this.node.parent;
                const nodeIndex = parentNode.childNodes.indexOf(this.node);
                parentNode.childNodes.splice(nodeIndex, 1);
                const childLabels = this.node.childNodes.map(child => child.data.id);
                console.log('7777', childLabels)
                let id = this.node.data.id;
                let modifiedId;
                if (id.length === 6) {
                    modifiedId = id;
                } else {
                    modifiedId = id.slice(0, 4) + '0' + id.slice(4);
                }
                // 调用接口传递删除信息
                this.$axios.delete(this.$httpUrl + '/drugin/deleteDateNode', { params: { childLabels: childLabels.join(',') } }).then(response => {
                    // 处理接口返回的结果
                    if (response.status == 200) {
                        console.log(modifiedId)
                        this.$axios.delete(this.$httpUrl + '/drugpur/pcdelid', {
                            params: {
                                id: modifiedId
                            }
                        }).then(response => {
                            // 处理接口返回的结果
                            if (response.status == 200) {
                                this.loadtreedata()
                                this.$message({
                                    message: '删除成功',
                                    type: 'success'
                                })
                            } else {
                                this.$message({
                                    message: '删除失败!',
                                    type: 'error'
                                })
                            }
                        }).catch(error => {
                            console.error('删除父节点时出错:', error);
                        });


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

                // this.loadtreedata();
                console.log('6666', this.node.data.label)

                // 调用接口传递删除信息
                this.$axios.delete(this.$httpUrl + '/drugin/delyear', {
                    params: {
                        year: this.node.data.label
                    }
                }).then(response => {
                    // 处理接口返回的结果
                    if (response.status == 200) {
                        this.delpur(this.node.data.label)
                    } else {
                        this.$message({
                            message: '删除失败!',
                            type: 'error'
                        })
                    }
                }).catch(error => {
                    console.error('删除父节点时出错:', error);
                });

            }
        },
        delpur(id) {
            this.$axios.delete(this.$httpUrl + '/drugpur/del?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.loadtreedata();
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
            this.$axios.delete(this.$httpUrl + '/drugpur/pcdel?id=' + id).then(res => res.data).then(res => {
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

            this.entryTableData.push({ purchasebatchid: this.entryForm.purchasebatchid, drugid: '', drugname: '', quantity: 0, unitprice: 0, totalprice: 0, supplier: '', editable: true });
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
            this.$axios.post(this.$httpUrl + '/drugin/execute-stored-procedure')
                .then(res => {
                    console.log(res);
                    if (res.status === 200) {
                        this.$message({
                            message: '存储过程执行成功!',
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
                    console.error('存储过程执行出错:', error);
                    this.$message({
                        message: '存储过程执行出错，请查看控制台日志获取更多信息。',
                        type: 'error'
                    })
                });
        },
        handledrugChange(selectedDrugName, scope, row) {

            console.log(selectedDrugName, this.$refs)
            this.$refs.drugname.$refs.reference.blur();

            // 在这里根据选择的药品名称（selectedDrugName），找到对应的药品对象
            const selectedDrug = this.meds.find(med => med.drugname === selectedDrugName);
            if (selectedDrug) {
                // 如果找到了对应的药品，更新当前行的药品ID和其他相关数据
                row.drugid = selectedDrug.drugid;
                row.guige = selectedDrug.guige;
            }
            this.$set(row, scope.column.property + 'isShow', false);
        },
        confirmDrugEntry() {
            // 将表格中的字段整合到entryForm中
            if (this.action === 'add') {
                // 调用保存请求
                if (!this.entryTableData || this.entryTableData.length === 0) {
                    this.$message({
                        message: '药品为空!',
                        type: 'error'
                    });
                } else {
                    this.entryForm.totalprice = this.calculateTotalAmount;
                    console.log('4545', this.entryForm)
                    this.$axios.post(this.$httpUrl + '/drugpur/save', this.entryForm)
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
                    this.$axios.post(this.$httpUrl + '/drugin/saveall', this.entryTableData)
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
                    this.$axios.post(this.$httpUrl + '/drugpur/update', this.entryForm)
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
                    this.$axios.post(this.$httpUrl + '/drugin/updateall', this.entryTableData)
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
            this.isEditing = false;
            this.getMeds();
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
            this.entryForm.agent = JSON.parse(sessionStorage.getItem('CurUser')).fullname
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
        handleTreeNodeClick(node, e) {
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
            this.batchId = batchId;
            console.log(node.label);
            this.$axios.post(this.$httpUrl + '/drugin/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                searchKeyword: batchId
            }).then(res => res.data).then(res => {
                console.log('777', res);
                this.tableData = res.data;
                this.total = res.total;
                this.totalCount = res.total;
            })
        },
        loadtreedata() {
            this.$axios.post(this.$httpUrl + '/drugpur/listPage', {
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
                        const yearMonth = year * 100 + month;
                        if (!monthMap.has(yearMonth)) {
                            monthMap.set(yearMonth, []);
                        }
                        monthMap.get(yearMonth).push(item);
                    });

                    // 构建树形节点
                    let nodeId = 1;
                    yearMap.forEach((monthMap, year) => {
                        const yearNodeId = `${year}`;
                        const yearNode = { id: yearNodeId, label: year.toString() + '年', type: 'year', children: [] };
                        monthMap.forEach((batchList, yearMonth) => {
                            const month = Math.floor(yearMonth % 100);
                            const monthNodeId = `${year}${month}`;
                            const monthNode = { id: monthNodeId, label: month.toString() + '月', type: 'month', children: [] };
                            batchList.forEach(item => {
                                const batchNodeId = `${item.purchasebatchid}`;
                                const batchNode = { id: batchNodeId, label: item.purchasebatchid, type: 'batch', batchInfo: item };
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
    },
};
</script>
  
<style scoped>
/* 设置树节点字体大小 */
.custom-tree .el-tree-node__label {
    font-size: 18px;
    /* 调整字体大小为16px，根据需要调整大小 */
}

.custom-table .el-table__body-wrapper tbody tr {
    height: 30px;
    /* 调整行高 */
}

.option-card-button {
    width: 100%;
    margin-left: 0;
    font-size: 10px;
    border-radius: 0;
}
</style>
  