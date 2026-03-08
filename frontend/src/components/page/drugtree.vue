<template>
    <div class="container">

        <div class="left-panel">
            <div class="top-left">

                <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                    style="width:200px"></el-input>
                <el-button type="primary" @click="loadPost2" style="margin-left: 10px;">查询</el-button>

            </div>
            <div class="bottom-left">
                <el-tree :data="treeData" :props="defaultProps" @node-click="handleNodeClick" accordion node-key="id"
                    ref="tree" :highlight-current="true" :default-expanded-keys="treeExpandData"
                    style="width:300px; border-right: 5px solid #ebeef5; padding-right: 10px;">
                    <template v-slot="{ node, data }">
                        <span class="custom-node">
                            <i :class="getIcon(node)" class="icon"></i>
                            {{ node.label }}
                            <span class="button-group">
                                <el-button @click.stop="addNode(node)" type="text" icon="el-icon-plus"></el-button>
                                <el-button @click.stop="deleteNode(node)" type="text" icon="el-icon-delete"></el-button>
                                <el-button @click.stop="editNode(node)" type="text" icon="el-icon-edit"></el-button>
                            </span>
                        </span>
                    </template>
                </el-tree>

            </div>
        </div>
        <div class="right-panel">
            <el-form ref="form" :rules="rules" :model="form" label-width="200px" :disabled="!editMode"
                style="padding-top:60px">
                <!-- 第一行 -->
                <el-row style="margin-bottom: 10px;">
                    <el-col :span="10">
                        <el-form-item label="药品编号" align="center" prop="drugid">
                            <el-input v-model="form.drugid" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="药品名称" prop="drugname">
                            <el-input v-model="form.drugname"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第二行 -->
                <el-row style="margin-bottom: 10px;">
                    <el-col :span="10">
                        <el-form-item align="center" label="入库数量" prop="totalquantity">
                            <el-input v-model="form.totalquantity" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="库存数量" prop="stockquantity">

                            <el-input v-model="form.stockquantity" :readonly="true"></el-input>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第三行 -->
                <el-row style="margin-bottom: 10px;">
                    <el-col :span="10">
                        <el-form-item align="center" label="库存单价" prop="averageunitprice">
                            <el-input v-model="form.averageunitprice" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                    <el-col :span="11">
                        <el-form-item align="center" label="库存总额">
                            <el-input v-model="computedTotalValue" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第四行 -->
                <el-row style="margin-bottom: 10px;">
                    <el-col :span="10">
                        <el-form-item align="center" label="过期日期" prop="lastpurchasedate">
                            <el-date-picker type="date" v-model="form.lastpurchasedate" value-format="yyyy-MM-dd"
                                placeholder="点击选择日期">
                            </el-date-picker>
                        </el-form-item>
                    </el-col>
                    <el-col :span="12">
                        <el-form-item align="center" label="警戒库存" prop="minstocklevel">
                            <el-input-number v-model.number="form.minstocklevel"></el-input-number>
                        </el-form-item>
                    </el-col>
                </el-row>
                <!-- 第五行 -->
                <el-row style="margin-bottom: 10px;">
                    <el-col :span="10">
                        <el-form-item align="center" label="已使用数量" prop="usedquantity">
                            <el-input v-model="form.usedquantity" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                    <el-col :span="10">
                        <el-form-item align="center" label="类别" prop="categoryid">
                            <el-select v-model="form.categoryid" placeholder="选择用途">
                                <el-option v-for="wuliaodata in wuliaodata" :key="wuliaodata.id" :label="wuliaodata.name"
                                    :value="wuliaodata.id"></el-option>
                            </el-select>
                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row style="margin-bottom: 10px;">
                    <el-col :span="10">
                        <el-form-item align="center" label="单位用量" prop="dosage">
                            <el-input v-model="form.dosage" :readonly="true"></el-input>

                        </el-form-item>
                    </el-col>
                </el-row>
                <el-row style="margin-top: 20px;">
                    <el-col :span="24" style="text-align: center;">
                        <el-button type="primary" @click="saveForm">保存</el-button>
                    </el-col>
                </el-row>
            </el-form>
        </div>
    </div>
</template>
  
<script>
export default {
    data() {
        return {
            treeExpandData: [],
            searchKeyword: '',
            treeData: [], // 从后端加载的树形数据
            formData: {}, // 右侧表单数据
            datacate: [],
            editMode: false,
            data: [],
            defaultProps: {
                children: 'children',
                label: 'label'
            },
            entryForm: {
                categoryid: '',
                categoryname: ''
            },
            rules: {
                lastpurchasedate: [
                    { required: true, message: '请选择过期日期', trigger: 'change' }
                ],
                drugname: [
                    { required: true, message: '请输入药品名称', trigger: 'change' }
                ],
                minstocklevel: [
                    { required: true, message: '请输入最低警戒库存', trigger: 'blur' },
                    { type: 'number', message: '最低警戒库存必须为数字值', trigger: 'blur' }
                ],
            },
            form: {
                drugid: '',
                drugname: '',
                totalquantity: '', // 修改字段名称
                stockquantity: '', // 修改字段名称
                averageunitprice: '', // 修改字段名称
                expirydate: '',
                minstocklevel: '', // 添加字段
                usedquantity: '',
                totaltotalprice: '',
                useage: '',
                categoryid: ''
            },
            action: '',
            nodeid: '',
            wuliaodata: []
        };
    },
    computed: {
        defaultProps() {
            return {
                children: 'children',
                label: 'label'
            };
        },
        computedTotalValue() {
            const quantity = parseFloat(this.form.stockquantity);
            const unitPrice = parseFloat(this.form.averageunitprice);
            return isNaN(quantity) || isNaN(unitPrice) ? 0 : (quantity * unitPrice).toFixed(2);
        },
        computedStockQuantity() {
            // 在这里计算库存数量，例如：
            return this.form.totalquantity - this.form.usedquantity;
        },
    },
    methods: {
        getIcon(node) {
            if (node.level === 1) { // Change the icon for root node
                return 'el-icon-soccer';
            } else if (node.data.type === 'category') { // Change the icon for category nodes
                return 'el-icon-menu';
            } else if (node.data.type === 'drug') { // Change the icon for drug nodes
                return 'el-icon-box';
            } else {
                return 'el-icon-circle-check'; // Default icon
            }
        },
        loadPost2() {
            // 遍历树形数据，查找匹配的节点
            console.log('343434')
            const findAndSelectNode = (nodes, keyword) => {
                for (const node of nodes) {
                    // 检查当前节点的 label 是否包含搜索关键字
                    if (node.label.includes(keyword)) {
                        // 选中当前节点

                        this.$refs.tree.setCurrentKey(node.id)
                        const Node = this.$refs.tree.getNode(node)
                        const parentNode = Node.parent;

                        console.log('222222222', parentNode)
                        this.expandParentNode(parentNode.data.id)
                        this.handleNodeClick(Node.data, Node);
                    }
                    // 递归遍历子节点
                    if (node.children && node.children.length > 0) {
                        findAndSelectNode(node.children, keyword);
                    }
                }
            };
            // 清除之前的选中状态
            this.$refs.tree.setCheckedKeys([]);
            // 调用方法开始检索和选中节点
            findAndSelectNode(this.treeData, this.searchKeyword);
        },
        expandParentNode(yearNodeId) {
            // 将要展开的节点的 id 添加到 treeExpandData 中
            this.treeExpandData = [];
            this.treeExpandData.push(yearNodeId);
            console.log('3434343', yearNodeId)
            //收缩其他节点
            let other_nodes = this.$refs.tree._props.data.filter(item1 => item1.id !== yearNodeId);
            console.log('0000000000', other_nodes)
            other_nodes.forEach((item) => {
                console.log('35353535', this.$refs.tree.store)
                this.$refs.tree.store.nodesMap[item.id].expanded = false;
            })
        },
        getdrug() {
            this.$axios.post(this.$httpUrl + '/categories/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                const dataArray = res.data;
                this.wuliaodata = dataArray.map(item => ({
                    id: item.categoryid,
                    name: item.categoryname,
                    // 其他字段省略，如果需要其他字段也可以在这里添加
                })); console.log('545454', this.ponds);
            })
        },
        saveForm() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    console.log('9090', this.form)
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
        doSave() {
            const findAndAddNode = (nodes, nodeId, newNode) => {
                for (let node of nodes) {
                    if (node.id === nodeId) {
                        node.children.push(newNode);
                        return true; // 找到并添加了新节点
                    } else if (node.children && node.children.length > 0) {
                        if (findAndAddNode(node.children, nodeId, newNode)) {
                            return true; // 在子节点中找到并添加了新节点
                        }
                    }
                }
                return false; // 没有找到对应的父节点
            };
            const newNode = {
                id: this.form.drugid, // 替换为实际的新节点 ID
                type: 'drug',
                label: this.form.drugname, // 使用用户输入的药品种类名称作为标签
                attributes: {
                    drugname: this.form.drugname,
                    averageunitprice: this.form.averageunitprice,
                    drugid: this.form.drugid,
                    guige: this.form.guige,
                    lastpurchasebatchid: this.form.lastpurchasebatchid,
                    lastpurchasedate: this.form.lastpurchasedate,
                    minstocklevel: this.form.minstocklevel,
                    stockquantity: this.form.stockquantity,
                    supplier: this.form.supplier,
                    totalquantity: this.form.totalquantity,
                    totaltotalprice: this.form.totaltotalprice,
                    useage: this.form.useage,
                    usedquantity: this.form.usedquantity,
                    categoryid: this.form.categoryid,
                    dosage:this.form.dosage
                },
                children: [] // 新节点没有子节点，先设置为空数组
            };
            console.log('35353535', this.treeData)
            const parentNode = this.treeData.find(item => item.id === this.nodeid);
            console.log(parentNode)
            if (parentNode) {
                parentNode.children.push(newNode);
            } else {
                console.error('未找到父节点');
            }

            this.$axios.post(this.$httpUrl + '/drugstock/save', this.form)
                .then(res => {
                    console.log(res)
                    if (res.status === 200) {
                        this.editMode = false;
                        this.loadtreedata()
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
                })
                .catch(error => {
                    console.error('保存失败:', error);
                    this.$message.error('保存失败，请重试！');
                });
            // 如果需要自动展开添加的新节点，可以调用以下方法
            // this.$refs.tree.setCurrentKey(newNode.id);
            if (!findAndAddNode(this.treeData, this.nodeid, newNode)) {
                console.error('未找到父节点');
            }
        },
        doMod() {

            this.$axios.post(this.$httpUrl + '/drugstock/update', this.form).then(res => res.data).then(res => {
                console.log('909090', res);
                if (res.code == 200) {
                    this.editMode = false;
                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.loadtreedata();

                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
            })
        },
        // 添加节点
        addNode(node) {
            if (node.data.id === 'root') {
                // 根节点，弹出对话框让用户输入新节点的名称
                this.$prompt('请输入新的药品种类的名称', '新增药品种类', {
                    confirmButtonText: '确定',
                    cancelButtonText: '取消',
                    inputPlaceholder: '请输入药品种类名称'
                }).then(({ value }) => {
                    // 用户点击确定按钮后的回调，value 即为用户输入的药品种类名称
                    // 在这里实现添加药品种类节点的逻辑，比如向后端发送请求保存新增的节点信息等
                    console.log('新增药品种类名称:', value);
                    const newCategoryId = String.fromCharCode(65 + this.datacate.length); // A 对应的 ASCII 码是 65
                    console.log(newCategoryId)
                    const newNode = {
                        id: newCategoryId, // 替换为实际的新节点 ID
                        type: 'category',
                        label: value, // 使用用户输入的药品种类名称作为标签
                        children: [] // 新节点没有子节点，先设置为空数组
                    };
                    const rootNode = this.treeData.find(item => item.id === 'root');
                    if (rootNode) {
                        rootNode.children.push(newNode);
                    } else {
                        console.error('未找到根节点');
                    }
                    const requestData = {
                        categoryid: newCategoryId,
                        categoryname: value
                    };
                    this.$axios.post(this.$httpUrl + '/categories/save', requestData)
                        .then(res => {
                            console.log(res)
                            if (res.status === 200) {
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
                        })
                        .catch(error => {
                            console.error('保存失败:', error);
                            this.$message.error('保存失败，请重试！');
                        });
                    // 如果需要自动展开添加的新节点，可以调用以下方法
                    this.$refs.tree.setCurrentKey(newNode.id);

                }).catch(() => {
                    // 用户点击取消按钮后的回调，不执行任何操作
                });
            } else if (node.data.type === 'category') {
                this.action = 'add';
                this.nodeid = node.data.id;
                console.log('355555555', this.nodeid)
                this.editMode = true;
                this.form = {
                    drugid: '',
                    drugname: '',
                    totalquantity: '', // 修改字段名称
                    stockquantity: '', // 修改字段名称
                    averageunitprice: '', // 修改字段名称
                    expirydate: '',
                    minstocklevel: '', // 添加字段
                    usedquantity: '',
                    totaltotalprice: '',
                    useage: '',
                    categoryid: '',
                    dosage:''
                }
                // 找出最大的 drugid
                let maxDrugId = 0;
                this.data.forEach(drug => {
                    const id = parseInt(drug.drugid.replace('drug', ''), 10);
                    if (id > maxDrugId) {
                        maxDrugId = id;
                    }
                });

                // 新的 drugid 是最大值加一
                const newDrugId = 'drug' + String(maxDrugId + 1).padStart(3, '0');
                this.form.drugid = newDrugId;
                this.form.useage = node.data.label;

            }

        },

        // 删除节点
        deleteNode(node) {
            // 弹出确认框让用户确认删除操作
            console.log(node, node.data.type)
            this.$confirm('此操作将永久删除该节点以及其所有子节点，是否继续？', '提示', {
                confirmButtonText: '确定',
                cancelButtonText: '取消',
                type: 'warning'
            }).then(() => {
                // 用户点击确定按钮后的回调，执行删除操作
                // 在树形数据中查找并删除该节点
                const parentNode = node.parent;
                const index = parentNode.childNodes.findIndex(child => child === node);
                parentNode.childNodes.splice(index, 1);

                // 如果需要将删除操作同步到后端数据库，可以发送请求删除相应节点的数据
                if (node.data.type === 'drug') {
                    // 发送请求删除药品节点数据
                    this.$axios.delete(this.$httpUrl + '/drugstock/del?id=' + node.data.id)
                        .then(res => {
                            console.log(res);
                            if (res.status === 200) {
                                this.$message({
                                    message: '删除成功！',
                                    type: 'success'
                                });
                            } else {
                                this.$message({
                                    message: '删除失败！',
                                    type: 'error'
                                });
                            }
                        })
                        .catch(error => {
                            console.error('删除失败:', error);
                            this.$message.error('删除失败，请重试！');
                        });
                } else if (node.data.type === 'category') {
                    // 发送请求删除类别节点数据
                    this.$axios.delete(this.$httpUrl + '/categories/del?id=' + node.data.id)
                        .then(res => {
                            console.log(res);
                            if (res.status === 200) {
                                this.$message({
                                    message: '删除成功！',
                                    type: 'success'
                                });
                            } else {
                                this.$message({
                                    message: '删除失败！',
                                    type: 'error'
                                });
                            }
                        })
                        .catch(error => {
                            console.error('删除失败:', error);
                            this.$message.error('删除失败，请重试！');
                        });
                }
            }).catch(() => {
                // 用户点击取消按钮后的回调，不执行任何操作
            });
        },
        // 编辑节点
        editNode(node) {
            if (node.data.id === 'root') {
                // 对根节点进行编辑操作，直接改变 label 即可
                this.$prompt('请输入新的根节点名称', '编辑根节点', {
                    confirmButtonText: '确定',
                    cancelButtonText: '取消',
                    inputPlaceholder: '请输入根节点名称',
                    inputValue: node.data.label // 将原始值作为输入框的初始值
                }).then(({ value }) => {
                    // 用户点击确定按钮后的回调，value 即为用户输入的新根节点名称
                    node.data.label = value; // 更新根节点的标签
                    // 这里可以添加将修改后的数据传递到后端更新数据库的逻辑
                }).catch(() => {
                    // 用户点击取消按钮后的回调，不执行任何操作
                });
            } else if (node.data.type === 'category') {
                // 对类别节点进行编辑操作
                this.$prompt('请输入新的类别名称', '编辑类别', {
                    confirmButtonText: '确定',
                    cancelButtonText: '取消',
                    inputPlaceholder: '请输入类别名称',
                    inputValue: node.data.label // 将原始值作为输入框的初始值
                }).then(({ value }) => {
                    // 用户点击确定按钮后的回调，value 即为用户输入的新类别名称
                    node.data.label = value; // 更新类别节点的标签
                    // 准备更新的数据
                    const requestData = {
                        categoryid: node.data.id,
                        categoryname: value
                    };
                    // 发送请求更新数据库
                    this.$axios.post(this.$httpUrl + '/categories/mod', requestData)
                        .then(res => {
                            console.log(res)
                            if (res.status === 200) {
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
                        })
                        .catch(error => {
                            console.error('保存失败:', error);
                            this.$message.error('保存失败，请重试！');
                        });
                }).catch(() => {
                    // 用户点击取消按钮后的回调，不执行任何操作
                });
            } else {
                this.action = 'update';
                this.editMode = true;
            }
        },

        handleNodeClick(data) {

            if (data.type === 'drug') {
                this.form = { ...data.attributes };
                this.editMode = false
            } else {

            }
            console.log(data)
        },
        loadPost() {
            this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
                pageSize: 999,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',
            }).then(res => res.data).then(res => {
                console.log(res);
                this.data = res.data;
                this.treeData = [this.formatTreeData(res.data)]; // 格式化后端返回的树形数据
            })
        },

        loadtreedata() {
            this.$axios.post(this.$httpUrl + '/categories/listPage', {
                pageSize: 999,
                pageNum: 1,
                // 搜索参数
                searchKeyword: '',
            }).then(res => res.data).then(res => {
                console.log(res);
                this.datacate = res.data;
                this.loadPost();
            })
        },
        formatTreeData(data) {
            let treeData = {
                id: "root",
                label: "药品管理",
                children: [] // 初始化为空数组，后面将填充数据
            };

            // 将药品数据填充到对应的类别节点下
            this.datacate.forEach(category => {
                let categoryNode = {
                    id: category.categoryid,
                    label: category.categoryname,
                    type: 'category',
                    children: [] // 初始化为空数组，后面将填充数据
                };

                data.forEach(drug => {
                    if (drug.categoryid === category.categoryid) {

                        categoryNode.children.push({
                            id: drug.drugid,
                            label: drug.drugname,
                            type: 'drug',
                            attributes: {
                                drugname: drug.drugname,
                                averageunitprice: drug.averageunitprice,
                                drugid: drug.drugid,
                                guige: drug.guige,
                                lastpurchasebatchid: drug.lastpurchasebatchid,
                                lastpurchasedate: drug.lastpurchasedate,
                                minstocklevel: drug.minstocklevel,
                                stockquantity: drug.stockquantity,
                                supplier: drug.supplier,
                                totalquantity: drug.totalquantity,
                                totaltotalprice: drug.totaltotalprice,
                                useage: drug.useage,
                                usedquantity: drug.usedquantity,
                                categoryid: drug.categoryid,
                                dosage:drug.dosage
                            }
                        });
                    }
                });

                treeData.children.push(categoryNode);
            });
            console.log(treeData)
            return treeData;
        }

    },

    mounted() {
        this.loadtreedata();
        this.getdrug();
        // 加载树形数据

    }
};
</script>
  
<style>
.container {
    display: flex;
}

.left-panel {
    width: 30%;
    display: flex;
    flex-direction: column;
    height: 530px;
}

.right-panel {
    width: 70%;
    height: 530px;
}

.top-left {
    height: 7%;
}

.bottom-left {
    height: 50%;
}
</style>
  