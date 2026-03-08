<template>
    <div class="tree-component">
        <!-- 左侧树形节点 -->
        <el-container style="height: 100%">
            <el-aside width="300px" style="background-color:white; box-sizing: border-box; height: 80vh;">
                <el-tree v-if="treeData.length > 0" ref="tree" node-key="id" :data="treeData" :props="defaultProps"
                    :default-expanded-keys="['dto1', 'item1', 'dto2', 'item2']" @node-click="handleNodeClick">
                    <template slot-scope="{ node, data }">
                        <span>
                            <!-- <i class="iconfont icon-xia" width="20px" height="20px"></i>  -->
                            <span style="width:20px; height:20px">
                                <svg t="1709882218590" class="icon" viewBox="0 0 1024 1024" version="1.1"
                                    xmlns="http://www.w3.org/2000/svg" p-id="5608" width="20" height="20">
                                    <path
                                        d="M965.811 842.662h-36.727v-57.986c0-10.678-8.653-19.331-19.329-19.331h-77.317c-10.676 0-19.329 8.653-19.329 19.331v57.986h-40.063c-9.408-65.479-65.859-115.977-133.903-115.977h-30.927s-0.143-128.096-0.404-129.367c2.312-28.656-7.444-58.113-29.319-79.988L476.324 415.159l120.973-120.974a81.956 81.956 0 0 0 14.606-19.811h120.023c10.677 0 19.33-8.654 19.33-19.33v-19.326h45.102v19.359a19.328 19.328 0 0 0 9.666 16.739l67.01 38.686a19.303 19.303 0 0 0 9.665 2.591c3.338 0 6.674-0.864 9.664-2.591l67.01-38.687c9.246-5.337 12.414-17.16 7.075-26.404-5.338-9.245-17.162-12.414-26.404-7.075l-57.345 33.105-47.681-27.527v-55.058l47.681-27.527 57.345 33.107c9.246 5.339 21.068 2.17 26.404-7.074 5.339-9.246 2.171-21.068-7.075-26.405l-67.01-38.687a19.323 19.323 0 0 0-19.329 0l-67.01 38.687a19.329 19.329 0 0 0-9.666 16.74v19.359h-45.102v-19.33c0-10.676-8.653-19.329-19.33-19.329H565.824c-28.727-9.789-61.832-3.26-84.703 19.609L340.497 318.633c-52.052 9.217-91.723 54.752-91.723 109.412 0 36.566 17.757 69.059 45.095 89.325a101.55 101.55 0 0 0 11.768 14.135l105.86 105.858v89.322H387.86c-68.043 0-124.493 50.497-133.903 115.977h-40.064v-57.986c0-10.678-8.653-19.331-19.331-19.331h-77.317c-10.676 0-19.33 8.653-19.33 19.331v57.986H61.189c-10.676 0-19.329 8.653-19.329 19.327 0 10.678 8.653 19.331 19.329 19.331H965.81c10.676 0 19.329-8.653 19.329-19.331 0.001-10.674-8.653-19.327-19.328-19.327zM712.595 197.057v38.66h-91.286c-0.063-13.325-3.344-26.635-9.833-38.66h101.119zM175.233 842.662h-38.659v-38.659h38.66v38.659h-0.001z m333.221-637.319c8.215-8.214 19.134-12.738 30.752-12.738 11.619 0 22.538 4.523 30.753 12.738 16.957 16.957 16.957 44.548 0 61.507L459.008 377.805c-13.615-26.749-37.724-47.281-66.884-56.128l116.33-116.334zM287.428 428.045c0-39.968 32.517-72.486 72.485-72.486 39.969 0 72.486 32.519 72.486 72.486s-32.517 72.486-72.486 72.486-72.485-32.518-72.485-72.486z m80.262 110.841c46.786-3.252 85.68-35.569 98.694-78.991l84.772 84.772c24.493 24.494 24.493 64.347 0 88.84-11.868 11.866-27.641 18.399-44.422 18.399-16.779 0-32.555-6.533-44.42-18.399l-94.624-94.621z m201.866 129.876v57.928H450.155v-53.366c17.042 11.454 36.805 17.201 56.58 17.201 22.242-0.004 44.469-7.273 62.821-21.763z m-276.404 173.9c8.981-44.06 48.033-77.317 94.708-77.317h251.282c46.672 0 85.724 33.258 94.708 77.317H293.152z m597.274 0h-38.66v-38.659h38.66v38.659z"
                                        fill="#13227a" p-id="5609"></path>
                                    <path
                                        d="M359.913 408.714c-10.657 0-19.33 8.672-19.33 19.331 0 10.658 8.672 19.331 19.33 19.331 10.659 0 19.331-8.673 19.331-19.331 0-10.659-8.672-19.331-19.331-19.331z"
                                        fill="#13227a" p-id="5610"></path>
                                </svg>
                            </span>
                            {{ node.label }}
                            <el-button type="text" size="mini" @click="handleAddNode(data)">新增</el-button>
                            <el-button type="text" size="mini" @click="handleRemoveNode(node, data)">删除</el-button>
                        </span>
                    </template>
                </el-tree>



            </el-aside>

            <!-- 右侧内容显示区（你的右侧内容在这里添加） -->
            <el-main class="myright">
                <feeder v-if="showFeeder" @search="handleFeederSearch" :data="feederData" :total="feederTotal" />
                <FeederItems v-if="showFeederitems" @search="handleFeederSearch" :data="feederitemData"
                    :total="feederitemTotal" />
                <oxygenmachine v-if="showOxy" @search="handleFeederSearch" :data="OxyData" :total="OxyDataTotal" />
                <oxygenmachineitems v-if="showOxyitem" @search="handleFeederSearch" :data="OxyitemData"
                    :total="OxyDataitemTotal" />
            </el-main>
        </el-container>
    </div>
</template>
  
<script>
import Feeder from './feeder.vue';
import FeederItems from './feederitems.vue';
import oxygenmachine from './oxygenmachine.vue'
import oxygenmachineitems from './oxygenmachineitems.vue'
export default {
    data() {
        return {
            treeData: [],
            menuData: [],
            showOxy: false,
            showOxyitem: false,
            showFeederitems: false,
            showFeeder: true, // 控制 feeder 组件的显示
            selectedNode: null, // 保存选中的节点信息
            selectedNodeData: null, // 或者给它一个适当的初始值
            selectedComponent: null, // 保存要显示的组件
            feederData: [],
            feederitemData: [],
            OxyData: [],
            OxyitemData: [],
            defaultPageSize: 10,
            defaultPageNum: 1,
            OxyDataTotal: 0,
            OxyDataitemTotal: 0,
            feederTotal: 0,
            feederitemTotal: 0,
            defaultSearchKeyword: "",
            defaultProps: {
                children: 'children',
                label: 'label',
            },
        };
    },
    created() {
        // 在组件创建时调用获取数据的方法

    },
    mounted() {
        this.getMenus();

        // // 使用 $nextTick 以确保组件已挂载
        // this.$nextTick(() => {
        //     const tree = this.$refs.tree;
        //     if (tree) {
        //         tree.setCurrentKey('dto1');
        //         const node = tree.getNode('dto1');
        //         if (node) {
        //             this.handleNodeClick(node.data);
        //         }
        //     } else {
        //         console.error('Tree component not found in $refs');
        //     }
        // });
    },





    components: {
        Feeder,
        FeederItems,
        oxygenmachine,
        oxygenmachineitems
        // 添加其他组件
        // ...
    },
    methods: {
        handleFeederSearch({ searchKeyword, pageSize, pageNum }) {
            this.getMachs(searchKeyword || this.defaultSearchKeyword,
                pageSize || this.defaultPageSize,
                pageNum || this.defaultPageNum)
                .then(({ data, total }) => {
                    this.feederData = data;
                    this.feederTotal = total; // 设置父组件中的 total 值
                    this.showFeeder = true;
                });
        },
        handleOxySearch({ searchKeyword, pageSize, pageNum }) {
            this.getOxyData(searchKeyword || this.defaultSearchKeyword,
                pageSize || this.defaultPageSize,
                pageNum || this.defaultPageNum)
                .then(({ data, total }) => {
                    this.OxyData = data;
                    this.OxyDataTotal = total; // 设置父组件中的 total 值
                    this.showOxy = true;
                });
        },
        handleOxyitemSearch({ searchKeyword, pageSize, pageNum }) {
            this.getOxyitemData(searchKeyword || this.defaultSearchKeyword,
                pageSize || this.defaultPageSize,
                pageNum || this.defaultPageNum)
                .then(({ data, total }) => {
                    this.OxyitemData = data;
                    this.OxyDataitemTotal = total; // 设置父组件中的 total 值
                    this.showOxyitem = true;
                });
        },
        handleFeederitemSearch({ searchKeyword, pageSize, pageNum }) {
            this.getMachitems(searchKeyword || this.defaultSearchKeyword,
                pageSize || this.defaultPageSize,
                pageNum || this.defaultPageNum)
                .then(({ data, total }) => {
                    this.feederitemData = data;
                    this.feederitemTotal = total; // 设置父组件中的 total 值
                    this.showFeederitems = true;
                });
        },
        getMachitems(searchKeyword, pageSize, pageNum) {
            return this.$axios.post(this.$httpUrl + '/feedermaintenance/listPage', {
                pageSize: pageSize,
                pageNum: pageNum,
                searchKeyword: searchKeyword,
            }).then(res => res.data).then(res => {
                console.log('Data:', res.data);
                return {
                    data: res.data,
                    total: res.total, // 将 res.total 一同返回
                };
            });
        },
        getMachs(searchKeyword, pageSize, pageNum) {
            return this.$axios.post(this.$httpUrl + '/feedermachine/listPage', {
                pageSize: pageSize,
                pageNum: pageNum,
                searchKeyword: searchKeyword,
            }).then(res => res.data).then(res => {
                console.log('Data:', res.data);
                return {
                    data: res.data,
                    total: res.total, // 将 res.total 一同返回
                };
            });
        },
        getOxyData(searchKeyword, pageSize, pageNum) {
            return this.$axios.post(this.$httpUrl + '/aerationmachine/listPage', {
                pageSize: pageSize,
                pageNum: pageNum,
                searchKeyword: searchKeyword,
            }).then(res => res.data).then(res => {
                console.log('Data:', res.data);
                return {
                    data: res.data,
                    total: res.total, // 将 res.total 一同返回
                };
            });
        },
        getOxyitemData(searchKeyword, pageSize, pageNum) {
            return this.$axios.post(this.$httpUrl + '/aerationmachineitems/listPage', {
                pageSize: pageSize,
                pageNum: pageNum,
                searchKeyword: searchKeyword,
            }).then(res => res.data).then(res => {
                console.log('Data:', res.data);
                return {
                    data: res.data,
                    total: res.total, // 将 res.total 一同返回
                };
            });
        },
        getMenus() {
            this.$axios.post(this.$httpUrl + '/equipmentmenu/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                if (res) {
                    this.menuData = res.data;
                    console.log(this.menuData);

                    // 构建树形结构
                    const treeMap = new Map();

                    // 第一次循环，先构建节点，每个节点的 children 属性设置为空数组
                    this.menuData.forEach(item => {
                        treeMap.set(item.id, { id: item.id, label: item.label, children: [], level: item.level });
                    });

                    // 第二次循环，处理父子关系
                    this.menuData.forEach(item => {
                        const currentNode = treeMap.get(item.id);
                        if (item.parentid !== null) {
                            const parentNode = treeMap.get(item.parentid);
                            if (parentNode) {
                                parentNode.children.push(currentNode);
                            }
                        }
                    });

                    // 找到根节点
                    const roots = [];
                    treeMap.forEach(node => {
                        if (node.level === 1) {
                            roots.push(node);
                        }
                    });

                    this.treeData = roots;
                    console.log(this.treeData);
                } else {
                    console.error("Error fetching menu data:", res);
                }
            }).catch(error => {
                console.error("Error fetching menu data:", error);
            });
        },
        handleNodeClick(data) {
            // 处理节点点击事件
            this.selectedNode = data;
            console.log('48', data)
            // 根据节点信息设置要显示的组件
            if (data.id === 'dto1') {
                this.showFeeder = true;
                this.showFeederitems = false;
                this.showOxy = false;
                this.showOxyitem = false;
                this.handleFeederSearch({
                    searchKeyword: this.defaultSearchKeyword,
                    pageSize: this.defaultPageSize,
                    pageNum: this.defaultPageNum,

                });

            } if (data.id === 'item1') {
                this.showFeeder = false;
                this.showFeederitems = true;
                this.showOxy = false;
                this.showOxyitem = false;
                this.handleFeederitemSearch({
                    searchKeyword: this.defaultSearchKeyword,
                    pageSize: this.defaultPageSize,
                    pageNum: this.defaultPageNum,
                });
            } if (data.id === 'dto2') {
                this.showFeeder = false;
                this.showFeederitems = false;
                this.showOxy = true;
                this.showOxyitem = false;
                this.handleOxySearch({
                    searchKeyword: this.defaultSearchKeyword,
                    pageSize: this.defaultPageSize,
                    pageNum: this.defaultPageNum,
                });
            } if (data.id === 'item2') {
                this.showFeeder = false;
                this.showFeederitems = false;
                this.showOxy = false;
                this.showOxyitem = true;
                this.handleOxyitemSearch({
                    searchKeyword: this.defaultSearchKeyword,
                    pageSize: this.defaultPageSize,
                    pageNum: this.defaultPageNum,
                });
            }
            else {
                // 如果有其他节点需要特殊处理，可以在这里添加逻辑
                this.showFeeder = false;
                this.showFeederitems = false;
                this.showOxy = false;
                this.showOxyitem = false;
            }
        },


        handleAddNode(parentNode) {
            // 获取父节点信息
            const parentId = parentNode.id;
            const parentLabel = parentNode.label;
            const parentLevel = parentNode.level;
            const parentParentId = parentNode.parentid;

            let id;
            // 构造新增节点信息
            if (parentNode.level === 1) {
                id = 'dto' + parentNode.children.length + 1
                console.log(id)
            } else {
                id = 'item' + parentNode.children.length + 1
            }
            const newNode = { id: id, label: '新节点', level: parentLevel + 1, parentid: parentId };
            if (!parentNode.children) {
                this.$set(parentNode, 'children', []);
            }
            parentNode.children.push(newNode);
            // 调用后端接口保存新增节点
            this.$axios.post(this.$httpUrl + '/equipmentmenu/save', newNode)
                .then(res => res.data)
                .then(res => {

                })
                .catch(error => {
                    console.error("Error adding node:", error);
                });
        },

        handleRemoveNode(node, data) {
            // 处理删除节点按钮点击事件
            const menuid = data.id;
            console.log(menuid)
            this.$axios.delete(this.$httpUrl + '/equipmentmenu/del?id=' + menuid).then(res => res.data).then(res => {
                const parent = node.parent;
                const children = parent.data.children || parent.data;
                const index = children.findIndex(d => d.id === data.id);
                children.splice(index, 1);
            })

        },
    },
};
</script>
  
<style>.tree-component {
    /* Add your styling here */

}

.myright {
    height: 600px;
}</style>
  