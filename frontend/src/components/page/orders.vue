<template>
    <div @click="OptionCardClose">
        <el-row>
            <el-col :span="3">
                <!-- 左侧树形组件 -->
                <div @contextmenu.prevent.capture >
                    <el-tree ref="tree" :data="treeData" node-key="id" @node-click="handleTreeNodeClick" 
                        :highlight-current="true" :default-expanded-keys="treeExpandData" @node-contextmenu="rightClick">

                        <template slot-scope="{ node, data }">
                            <span>
                                <!-- <i class="iconfont icon-xia" width="20px" height="20px"></i>  -->
                                <span style="width:20px; height:20px">
                                    <svg t="1711790098635" class="icon" viewBox="0 0 1024 1024" version="1.1"
                                        xmlns="http://www.w3.org/2000/svg" p-id="13565" width="20" height="20">
                                        <path
                                            d="M759.051 949.125H264.948c-83.037 0-150.36-67.324-150.36-150.36V357.64c0-83.032 67.324-150.36 150.36-150.36h494.103c83.037 0 150.362 67.329 150.362 150.36v441.125c-0.095 83.036-67.325 150.36-150.362 150.36z m0 0"
                                            fill="#3D100B" p-id="13566"></path>
                                        <path
                                            d="M909.413 693.257v79.066c-0.095 82.937-67.325 150.26-150.362 150.26H264.948c-83.037 0-150.36-67.324-150.36-150.355v-441.03c0-83.037 67.324-150.36 150.36-150.36h494.103c83.037 0 150.362 67.324 150.362 150.36v102.059m0 84v87.999M759.051 922.583"
                                            fill="#E7402E" p-id="13567"></path>
                                        <path
                                            d="M759.051 937.583H264.948c-91.18 0-165.36-74.178-165.36-165.355v-441.03c0-91.18 74.18-165.36 165.36-165.36h494.103c91.181 0 165.362 74.18 165.362 165.36v102.059c0 8.284-6.716 15-15 15-8.284 0-15-6.716-15-15V331.198c0-74.638-60.723-135.36-135.362-135.36H264.948c-74.638 0-135.36 60.723-135.36 135.36v441.03c0 74.635 60.722 135.355 135.36 135.355h494.103c74.553 0 135.276-60.685 135.362-135.277v-79.049c0-8.284 6.716-15 15-15 8.284 0 15 6.716 15 15v79.066c-0.105 91.132-74.286 165.26-165.362 165.26z m150.362-317.326c-8.284 0-15-6.716-15-15v-88c0-8.284 6.716-15 15-15 8.284 0 15 6.716 15 15v88c0 8.284-6.716 15-15 15z"
                                            fill="#3D100B" p-id="13568"></path>
                                        <path
                                            d="M725.049 868.579h-61.807c-8.284 0-15-6.716-15-15s6.716-15 15-15h61.807c8.284 0 15 6.716 15 15s-6.716 15-15 15z m-147.807 0h-290c-8.284 0-15-6.716-15-15s6.716-15 15-15h290c8.284 0 15 6.716 15 15s-6.716 15-15 15z"
                                            fill="#FFFFFF" p-id="13569"></path>
                                        <path
                                            d="M308.855 251.482c0 34.165 27.695 61.86 61.86 61.86s61.86-27.695 61.86-61.86-27.695-61.865-61.86-61.865-61.86 27.7-61.86 61.865z m0 0M582.545 251.482a61.873 61.873 0 0 0 30.929 53.575 61.88 61.88 0 0 0 61.865 0 61.865 61.865 0 0 0 0-107.15 61.875 61.875 0 0 0-61.865 0 61.867 61.867 0 0 0-30.929 53.575z m0 0"
                                            fill="#3D100B" p-id="13570"></path>
                                        <path
                                            d="M370.715 295.68c-29.272 0-52.983-23.706-52.983-52.978V127.858c0-29.272 23.711-52.983 52.983-52.983s52.983 23.711 52.983 52.983v114.844c0 29.172-23.711 52.978-52.983 52.978z m0 0M644.404 295.68c-29.272 0-52.978-23.706-52.978-52.978V127.858c0-29.272 23.706-52.983 52.978-52.983s52.984 23.711 52.984 52.983v114.844c0 29.172-23.713 52.978-52.984 52.978z m0 0"
                                            fill="#F4DD50" p-id="13571"></path>
                                        <path
                                            d="M380.667 747.631V583.843h-58.243v-39.711h5.118c21.767 0 37.946-3.646 48.536-10.943 10.589-7.294 16.59-18.943 18.002-34.946h49.595v249.388h-63.008zM519.039 638.557l17.826-140.667h155.669v49.772h-113.84l-6.53 48.889c5.529-5.648 12.324-9.884 20.385-12.708 8.058-2.824 17.443-4.236 28.151-4.236 24.71 0 44.447 7.62 59.214 22.856 14.765 15.24 22.15 35.682 22.15 61.332 0 28.239-8.913 50.42-26.739 66.539-17.826 16.122-42.331 24.18-73.51 24.18-28.005 0-49.802-6.619-65.391-19.856-15.592-13.237-24.268-32.387-26.033-57.449h61.067c0.587 9.062 3.676 16.122 9.266 21.179 5.587 5.061 13.088 7.59 22.503 7.59 11.295 0 19.914-3.381 25.857-10.148 5.94-6.765 8.913-16.618 8.913-29.563 0-12.823-2.854-22.826-8.56-30.004-5.709-7.176-13.678-10.767-23.915-10.767-7.06 0-13.149 1.266-18.268 3.795-5.118 2.532-9.503 6.442-13.149 11.737l-55.066-2.471z"
                                            fill="#FFFFFF" p-id="13572"></path>
                                        <path
                                            d="M740.166 381.34c0 9.942-8.06 18.002-18.002 18.002h-419.84c-9.942 0-18.002-8.06-18.002-18.002 0-9.942 8.06-18.002 18.002-18.002h419.84c9.942 0 18.002 8.059 18.002 18.002z"
                                            fill="#3D100B" p-id="13573"></path>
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


            </el-col>
            <el-col :span="21">
                <!-- 右侧表格组件 -->
                <div style="height: 100%">
                    <div style="margin-bottom: 5px;">
                        <!-- 搜索和按钮 -->
                        <el-input v-model="searchKeywordinput" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                            style="width:200px"></el-input>
                        <el-button type="primary" @click="loadPost2">查询</el-button>
                        <el-button type="success" @click="reset">重置</el-button>
                        <el-button size="small" type="primary" @click="add">新增</el-button>
                    </div>
                    <!-- 表格 -->
                    <el-table :data="tableData" height="540px" border style="font-size: 14px;">
                        <el-table-column prop="orderid" label="订单编号" width="140" align="center"></el-table-column>

                        <el-table-column prop="orderdate" label="交货日期" width="140" align="center">
                            <template slot-scope="scope">
                                {{ formatDate(scope.row.orderdate) }}
                            </template>
                        </el-table-column>
                        <el-table-column prop="suppliername" label="养殖户编号" width="120" align="center"></el-table-column>
                        <el-table-column prop="shrimpspecies" label="虾的品种" width="120" align="center"></el-table-column>
                        <el-table-column prop="shrimpquantity" label="交付数量" width="100" align="center"></el-table-column>
                        <el-table-column prop="unitprice" label="单价" width="100" align="center"></el-table-column>
                        <el-table-column prop="totalamount" label="订单总金额" width="120" align="center"></el-table-column>

                        <el-table-column prop="operate" label="操作" width="150">
                            <template slot-scope="scope">
                                <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                                <el-popconfirm title="确定删除吗？" @confirm="del(scope.row.orderid)">
                                    <el-button slot="reference" size="small" type="danger">删除</el-button>
                                </el-popconfirm>
                            </template>
                        </el-table-column>
                    </el-table>

                    <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="45%" center>
                        <el-form ref="form" :rules="rules" :model="form" label-width="100px">
                            <el-form-item label="供应商名称" prop="suppliername">
                                <el-select v-model="form.suppliername" placeholder="请选择供应商" @change="generateOrderId">
                                    <el-option v-for="sups in sups" :key="sups.supplierid" :label="sups.suppliername"
                                        :value="sups.supplierid"></el-option>
                                </el-select>
                            </el-form-item>
                            <el-form-item label="订单编号" prop="orderid">
                                <el-col :span="15">
                                    <el-input v-model="form.orderid" :readonly="true"></el-input>
                                </el-col>
                            </el-form-item>



                            <el-form-item label="交货日期" prop="orderdate">
                                <el-col :span="15">
                                    <el-date-picker type="date" v-model="form.orderdate" value-format="yyyy-MM-ddTHH:mm:ss"
                                        placeholder="点击选择日期时间"></el-date-picker>
                                </el-col>
                            </el-form-item>
                            <el-form-item label="青虾种类" prop="shrimpspecies">
                                <el-col :span="15">
                                    <el-select v-model="form.shrimpspecies" placeholder="青虾种类">
                                        <el-option v-for="seeds in seeds" :key="seeds.seedlingname" :label="seeds.seedlingname"
                                            :value="seeds.seedlingname"></el-option>
                                    </el-select>
                                </el-col>
                            </el-form-item>

                      
                            <el-form-item label="交付数量(KG)" prop="shrimpquantity">
                                <el-col :span="15">
                                    <el-input-number @change="calculateTotalAmount" v-model.number="form.shrimpquantity"
                                        controls-position="right"></el-input-number>
                                </el-col>
                            </el-form-item>
                            <el-form-item label="单价" prop="unitprice">
                                <el-col :span="15">
                                    <el-input-number @change="calculateTotalAmount" v-model.number="form.unitprice"
                                        controls-position="right"></el-input-number>
                                </el-col>
                            </el-form-item>

                            <el-form-item label="订单总金额" prop="totalamount">
                                <el-col :span="15">
                                    <el-input-number v-model.number="form.totalamount"
                                        controls-position="right"></el-input-number>
                                </el-col>
                            </el-form-item>
                   
                        </el-form>



                        <span slot="footer" class="dialog-footer">
                            <el-button @click="centerDialogVisible = false">取 消</el-button>
                            <el-button type="primary" @click="save">确 定</el-button>
                        </span>
                    </el-dialog>

                    <!-- 分页组件 -->
                    <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
                        :current-page="pageNum" :page-sizes="[10, 15, 20, 25]" :page-size="pageSize"
                        layout="total, sizes, prev, pager, next, jumper" :total="total">
                    </el-pagination>
                </div>
            </el-col>
        </el-row>
    </div>
</template>
  
<script>
export default {
    data() {
        return {
            // 树形组件数据
            action: '',
            optionCardX: "",
            optionCardY: "",
            optionCardShow: false,
            optionData: [],
            seeds: [],
            treeData: [],
            del_groupName: "",
            form: {
                orderid: '',
                orderdate: null,
                suppliername: '', // 日期时间字符串，或者使用 JavaScript 的 Date 对象
                totalamount: 0,
                shrimpquantity: 0,
                unitprice: 0, // 默认值，可以根据实际情况调整
                totalprice: 0,
                orderstatus: '', // 虾的种类

                // 其他字段
            },
            // 表格相关数据
            tableData: [],
            totalCount: '',
            treeExpandData: [], // 初始化为空数组
            centerDialogVisible: false,
            sups: [],
            rules: { /* 表单校验规则 */ },
            searchKeyword: '',
            searchKeywordinput: '',
            pageSize: 10,
            pageNum: 1,
            total: 0,
            currentKey: ''
        }
    },
    mounted() {
        // 加载树形数据和表格数据
        this.loadTreeData();
        this.getseeds()
    },
    methods: {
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
        calculateTotalAmount() {
            // 计算总价款
            this.form.totalamount = this.form.shrimpquantity * this.form.unitprice;
        },
        reset() {
            this.searchKeywordinput = '';
            this.tableData = [];
            this.loadTreeData();
        },
        deleteList() {
            // 隐藏上下文菜单
            this.optionCardShow = false;

            // 获取节点类型
            const nodeType = this.node.data.type;
            console.error('8888', this.node.data.type);

            if (nodeType === 'year') {
                // 如果是日期节点，删除该节点及其所有子节点
                const parentNode = this.node.parent;
                const nodeIndex = parentNode.childNodes.indexOf(this.node);
                parentNode.childNodes.splice(nodeIndex, 1);

                const year = this.node.label.split('年')[0];
                console.log('7777', year)
                // 调用接口传递删除信息
                this.$axios.delete(this.$httpUrl + '/purchaseorders/delyear', {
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
                // 如果是批次节点，删除该节点
                const parentNode = this.node.parent;
                const nodeIndex = parentNode.childNodes.indexOf(this.node);
                parentNode.childNodes.splice(nodeIndex, 1);
                console.error('6666', this.node.data.id)
                // 调用接口传递删除信息
                this.$axios.delete(this.$httpUrl + '/purchaseorders/delyear', {
                    params: {
                        year: this.node.data.id
                    }
                })
                    .then(response => {
                        // 处理接口返回的结果
                        console.log(response);
                        if (response.status == 200) {
                            this.tableData = [];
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
                        console.error('删除月份节点时出错:', error);
                    });

            } else {
                console.error('未知节点类型:', nodeType);
            }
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
        expandParentNode(yearNodeId) {
            // 将要展开的节点的 id 添加到 treeExpandData 中
            this.treeExpandData = [];
            this.treeExpandData.push(yearNodeId);
            console.log('3434343',yearNodeId)
            //收缩其他节点
            let other_nodes = this.$refs.tree._props.data.filter(item1 => item1.id !== yearNodeId);
        
            console.log('0000000000', other_nodes )
            other_nodes.forEach((item) => {
                console.log('35353535',this.$refs.tree.store.nodesMap)
                this.$refs.tree.store.nodesMap[item.id].expanded = false;
            })
        },
        generateOrderId() {
            const supplierId = this.form.suppliername; // 获取供应商ID
            const currentDate = new Date(); // 获取当前日期
            const year = currentDate.getFullYear(); // 获取年份
            const month = (currentDate.getMonth() + 1).toString().padStart(2, '0'); // 获取月份，并补零
            const day = currentDate.getDate().toString().padStart(2, '0'); // 获取日期，并补零
            this.form.orderid = `${supplierId}${year}${month}${day}`; // 生成订单编号
        },
        getMeds() {
            this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {

                const dataArray = res.data;

                this.sups = dataArray.map(item => ({
                    suppliername: item.companyname + '养殖基地',
                    supplierid: item.farmid,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                }));

            })
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/purchaseorders/del?id=' + id).then(res => res.data).then(res => {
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
        add() {
            //清空表单
            this.action = 'add';
            this.getMeds()
            console.log(this.action)

            this.form = {
                orderid: '',
                orderdate: null,
                suppliername: '', // 日期时间字符串，或者使用 JavaScript 的 Date 对象
                totalamount: 0,
                shrimpquantity: 0,
                unitprice: 0, // 默认值，可以根据实际情况调整
                totalprice: 0,
                orderstatus: '', // 虾的种类

                // 其他字段
            },
                this.centerDialogVisible = true;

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
            this.$axios.post(this.$httpUrl + '/purchaseorders/update', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    setTimeout(() => {
                        this.loadTreeData();
                    }, 500);
                    console.log('33333333333333', this.treeData)
                    
                    // this.loadPost()
                    // 保存成功后获取订单的交货日期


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
            this.$axios.post(this.$httpUrl + '/purchaseorders/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.loadTreeData();
                    this.centerDialogVisible = false;
                    // this.loadPost()
                    // 保存成功后获取订单的交货日期
                    console.log('7777777777777', this.form.orderdate)
                    const orderDate = new Date(this.form.orderdate);
                    const year = orderDate.getFullYear();
                    const month = orderDate.getMonth() + 1;
                    // 将数字月份转换为中文月份
                    const chineseMonth = this.getMonthName(month);
                    // 遍历树形组件的数据，找到对应的年份节点和月份节点，并选中

                    this.treeData.forEach(yearNode => {
                        if (yearNode.label.includes(year)) {
                            const parentNode = this.$refs.tree.getNode(yearNode);
                            this.expandParentNode(parentNode.data.id);
                            yearNode.children.forEach(monthNode => {
                                if (monthNode.label.includes(chineseMonth)) {
                                    console.log('7878787', monthNode)
                                    var node = this.$refs.tree.getNode(monthNode)
                                    console.log('78787872', node)
                                    this.$nextTick(() => {
                                        this.$refs.tree.setCurrentKey(node.data.id);
                                        this.handleTreeNodeClick(node.data, node);

                                    })

                                }
                            });
                        }
                    });
                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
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
            // 发送请求，根据pageNum获取对应页的数据
            this.$axios.post(this.$httpUrl + '/purchaseorders/listPage', {
                pageSize: this.pageSize,
                pageNum: val, // 使用最新的pageNum值
                searchKeyword: this.searchKeyword // 可以根据需要传递搜索关键字
            }).then(res => {
                console.log('8787', res);
                this.tableData = res.data.data;
                this.totalCount = res.data.total;
                this.total = res.data.total;
            });
        },
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },
        selecttree() {
            console.log('7777777777777', this.form.orderdate)
            const orderDate = new Date(this.form.orderdate);
            const year = orderDate.getFullYear();
            const month = orderDate.getMonth() + 1;
            // 将数字月份转换为中文月份
            const chineseMonth = this.getMonthName(month);
            // 遍历树形组件的数据，找到对应的年份节点和月份节点，并选中

            this.treeData.forEach(yearNode => {
                if (yearNode.label.includes(year)) {
                    console.log('000000000001', yearNode)
                    const parentNode = this.$refs.tree.getNode(yearNode);
                    console.log('00000000000', parentNode)
                    this.expandParentNode(parentNode.data.id);
                    yearNode.children.forEach(monthNode => {
                        console.log('6666666666', monthNode)
                        console.log('8888', chineseMonth)
                        if (monthNode.label.includes(chineseMonth)) {
                            console.log('7878787', monthNode)

                            var node = this.$refs.tree.getNode(monthNode)
                            console.log('78787872', node)
                            this.$nextTick(() => {
                                this.$refs.tree.setCurrentKey(node.data.id);
                                this.handleTreeNodeClick(node.data, node);

                            })

                        }
                    });
                }
            });
        },
        loadTreeData() {
            this.$axios.post(this.$httpUrl + '/purchaseorders/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                console.log('989898', res.data);
                // 将订单数据按年份和月份进行分组
                const treeData = {};
                res.data.forEach(order => {
                    const orderDate = new Date(order.orderdate);
                    const year = orderDate.getFullYear();
                    const month = orderDate.getMonth() + 1; // 获取月份
                    if (!treeData[year]) {
                        treeData[year] = {};
                    }
                    if (!treeData[year][month]) {
                        treeData[year][month] = [];
                    }
                    treeData[year][month].push(order);
                });

                // 将分组后的数据转换为树形结构
                const result = [];
                for (const year in treeData) {
                    const yearNode = { id: year.toString(), label: `${year}年`, type: 'year', children: [] }; // 添加年份标识
                    const monthsInOrder = ['一月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '十一月', '十二月'];
                    monthsInOrder.forEach((monthName, index) => {
                        const monthId = `${year}-${(index + 1).toString().padStart(2, '0')}`;
                        const monthNode = { id: monthId, label: monthName, type: 'month' };
                        if (treeData[year][index + 1]) { // 如果这个月有订单数据
                            yearNode.children.push(monthNode);
                        }
                    });
                    result.push(yearNode);
                }
                this.treeData = [];
                this.treeData = result;
                setTimeout(() => {
                        this.selecttree();
                    }, 500);
            });
        },


        // 获取月份名称
        getMonthName(month) {
            const monthNames = ['一月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '十一月', '十二月'];
            return monthNames[month - 1];
        },

        // 获取月份名称
        getMonthName(month) {
            const monthNames = ['一月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '十一月', '十二月'];
            return monthNames[month - 1];
        },

        // 处理树形节点点击事件data, node, elem
        handleTreeNodeClick(item, e) {
            console.log('888888888', this.$refs.tree._props.data)
            console.log(item);

            // 判断是否是第一层，即包含年份的节点
            if (item.label.includes('年')) {
                // 点击的是第一层
                this.searchKeyword = item.label.replace(/年/, '');
            } else if (item.label.includes('月')) {
                // 点击的是第二层，获取父节点的年份
                const pNode = e.parent.data;
                console.log('parent', pNode);
                const year = pNode.label.replace(/年/, '');
                // 获取月份并补零
                let month = item.label.replace(/月/, '');
                month = this.convertChineseToNumber(month); // 转换中文月份为数字
                month = month.toString().padStart(2, '0'); // 补零
                this.searchKeyword = `${year}-${month}`;
            } else {
                // 点击的是第三层
                this.searchKeyword = item.label;
            }

            console.log('key', this.searchKeyword);

            // 发送请求，根据searchKeyword获取对应数据
            this.$axios.post(this.$httpUrl + '/purchaseorders/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                searchKeyword: this.searchKeyword
            }).then(res => {
                console.log('8787', res);
                this.tableData = res.data.data;
                this.totalCount = res.data.total;
                this.total = res.data.total;
            });

            if (e.expanded) { //展开
                let other_nodes = this.$refs.tree._props.data.filter(item1 => item1.label !== item.label);
                console.log('22222222222222', other_nodes)
                other_nodes.forEach((item) => {
                    console.log('33333333333333', this.$refs.tree.store.nodesMap)
                    this.$refs.tree.store.nodesMap[item.id].expanded = false;
                })
            }
        },

        convertChineseToNumber(chineseMonth) {
            const chineseMonths = ['一', '二', '三', '四', '五', '六', '七', '八', '九', '十', '十一', '十二'];
            const index = chineseMonths.indexOf(chineseMonth);
            if (index !== -1) {
                return index + 1;
            }
            return chineseMonth;
        },

        mod(row) {
            console.log(row);
            this.action = 'update';
            this.form.orderid = row.orderid;
            this.form.orderdate = row.orderdate;
            this.form.suppliername = row.suppliername;
            this.form.totalamount = row.totalamount;
            this.form.shrimpspecies = row.shrimpspecies;
            this.form.shrimpquantity = row.shrimpquantity;
            this.form.unitprice = row.unitprice;
            this.form.totalprice = row.totalprice;
            this.form.orderstatus = row.orderstatus;
            // 其他字段，根据需要添加
            this.centerDialogVisible = true;
        },
        loadPost() {
            // 发送请求，根据pageNum获取对应页的数据
            this.$axios.post(this.$httpUrl + '/purchaseorders/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum, // 使用最新的pageNum值
                searchKeyword: this.searchKeyword // 可以根据需要传递搜索关键字
            }).then(res => {
                console.log('8787', res);
                this.tableData = res.data.data;
                this.totalCount = res.data.total;
                this.total = res.data.total;
            });
        },
        convertNumberToChineseMonth(month) {
            const chineseMonths = ['一月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '十一月', '十二月'];
            const index = parseInt(month, 10) - 1; // 将字符串数字转换为整数，并减去1，因为数组索引从0开始
            return chineseMonths[index];
        },

        loadPost2() {
            // 发送请求，根据pageNum获取对应页的数据
            this.$axios.post(this.$httpUrl + '/purchaseorders/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum, // 使用最新的pageNum值
                searchKeyword: this.searchKeywordinput // 可以根据需要传递搜索关键字
            }).then(res => {
                console.log('8787', res);
                this.tableData = res.data.data;
                this.totalCount = res.data.total;
                this.total = res.data.total;
                let year;
                if (this.searchKeywordinput.includes('-')) {
                    year = this.searchKeywordinput.split('-')[0];
                } else {
                    // 如果没有-，则将整个this.searchKeyword作为年份
                    year = this.searchKeywordinput;
                }

                this.treeData.forEach(yearNode => {
                    if (yearNode.label.includes(year)) {
                        const parentNode = this.$refs.tree.getNode(yearNode);
                        // // 展开父节点
                        this.expandParentNode(parentNode.data.id);
                        this.$nextTick(() => {
                            this.$refs.tree.setCurrentKey(parentNode.data.id);
                        })
                        if (this.searchKeywordinput.includes('-')) {
                            const searchMonth = this.searchKeywordinput.split('-')[1]; // 获取搜索关键字中的月份部分
                            const chineseMonth = this.convertNumberToChineseMonth(searchMonth); // 转换数字月份为中文月份
                            console.log('7878787', chineseMonth)
                            yearNode.children.forEach(monthNode => {
                                if (monthNode.label === chineseMonth) {
                                    console.log('7878787', monthNode)

                                    var node = this.$refs.tree.getNode(monthNode)
                                    console.log('78787872', node)
                                    this.$nextTick(() => {
                                        this.$refs.tree.setCurrentKey(node.data.id);
                                    })

                                }
                            });
                        }

                    }
                });


            });
        },
        // 获取月份数字
        getMonthNumber(month) {
            const monthNames = ['一月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '十一月', '十二月'];
            return monthNames.indexOf(month) + 1;
        },

        // 省略其他方法...
    }
}
</script>
  
<style scoped>
.option-card-button {
    width: 100%;
    margin-left: 0;
    font-size: 10px;
    border-radius: 0;
}
</style>
  