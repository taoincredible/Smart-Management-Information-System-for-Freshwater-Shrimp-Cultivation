<template>
    <div class="sidebar">
        <el-menu class="sidebar-el-menu" :default-active="onRoutes" :collapse="collapse" background-color="#324157"
            text-color="#bfcbd9" active-text-color="#20a0ff" unique-opened router>
            <template v-for="item in items">
                <template v-if="item.subs">
                    <el-submenu :index="item.index" :key="item.index">
                        <template slot="title">
                            <i :class="item.icon"></i>
                            <span slot="title">{{ item.title }}</span>
                        </template>
                        <template v-for="subItem in item.subs">
                            <el-submenu v-if="subItem.subs" :index="subItem.index" :key="subItem.index">
                                <template slot="title">{{ subItem.title }}</template>
                                <el-menu-item v-for="(threeItem, i) in subItem.subs" :key="i" :index="threeItem.index">{{
                                    threeItem.title }}</el-menu-item>
                            </el-submenu>
                            <el-menu-item v-else :index="subItem.index" :key="subItem.index">{{ subItem.title
                            }}</el-menu-item>
                        </template>
                    </el-submenu>
                </template>
                <template v-else>
                    <el-menu-item :index="item.index" :key="item.index">
                        <i :class="item.icon"></i>
                        <span slot="title">{{ item.title }}</span>
                    </el-menu-item>
                </template>
            </template>
        </el-menu>
    </div>
</template>

<script>
import bus from '../common/bus';
import { mapState } from 'vuex';
import { mapMutations } from 'vuex';
export default {
    data() {
        return {
            collapse: false,
            items: [] //[
            // {
            //     icon: 'el-icon-video-camera',
            //     index: 'dashboard',
            //     title: '养殖监控'
            // },
            // {
            //     icon: 'el-icon-odometer',
            //     index: 'table',
            //     title: '生产管理',
            //     subs: [
            //         {
            //             index: 'pond',
            //             title: '虾塘管理'
            //         },
            //         {
            //             index: 'in_out_pool',
            //             title: '进出池记录'
            //         },
            //         {
            //             index: 'feeding',
            //             title: '投喂记录'
            //         },
            //         {
            //             index: 'medication',
            //             title: '用药记录'
            //         },
            //         {
            //             index: 'water_change',
            //             title: '换水操作'
            //         },
            //         {
            //             index: 'harvesting',
            //             title: '收获操作'
            //         },
            //         {
            //             index: 'breeding_plan',
            //             title: '养殖计划'
            //         }
            //     ]
            // },
            // {
            //     icon: 'el-icon-set-up',
            //     index: 'basic_management',
            //     title: '基础管理',
            //     subs:[
            //         {
            //             index: 'seedling_management',
            //             title: '苗种管理'
            //         },
            //         {
            //             index: 'drug_management',
            //             title: '药品管理'
            //         },
            //         {
            //             index: 'feed_management',
            //             title: '饲料管理'
            //         },
            //         {
            //             index: 'personnel_management',
            //             title: '人员管理'
            //         }
            //     ]
            // },
            // {
            //     icon: 'el-icon-truck',
            //     index: 'purchase_management',
            //     title: '进货管理',
            //     subs:[
            //         {
            //             index: 'seedling_purchase',
            //             title: '苗种进货'
            //         },
            //         {
            //             index: 'drug_purchase',
            //             title: '药品进货'
            //         },
            //         {
            //             index: 'feed_purchase',
            //             title: '饲料进货'
            //         }
            //     ]
            // },
            // {
            //     icon: 'el-icon-data-line',
            //     index: 'quality_monitoring',
            //     title: '质量监测',
            //     subs:[
            //         {
            //             index: 'disease_pest_monitoring',
            //             title: '病虫害监测'
            //         }
            //     ]
            // },
            // {
            //     icon: 'el-icon-pie-chart',
            //     index: 'environment_monitoring',
            //     title: '环境监测',
            //     subs:[
            //         {
            //             index: 'alarm_records',
            //             title: '报警记录'
            //         },
            //         {
            //             index: 'sensor_records',
            //             title: '传感器记录'
            //         },
            //         {
            //             index: 'environmental_forecast',
            //             title: '水质气象数据指标短期预测'
            //         }
            //     ]
            // },
            // {
            //     icon: 'el-icon-box',
            //     index: 'sales',
            //     title: '销售管理',
            //     subs:[
            //         {
            //             index: 'customer_management',
            //             title: '客户管理'
            //         },
            //         {
            //             index: 'sales_orders',
            //             title: '销售订单'
            //         },
            //         {
            //             index: 'sales_reports',
            //             title: '销售报告'
            //         }
            //     ]
            // },
            // {
            //     icon: 'el-icon-folder-opened',
            //     index: 'knowledge_base',
            //     title: '知识库模块',
            //     subs:[
            //         {
            //             index: 'expert_consultation',
            //             title: '专家咨询'
            //         },
            //         {
            //             index: 'case_based_reasoning',
            //             title: '基于案例推理'
            //         }
            //     ]
            // }
            // ]
        };
    },

    computed: {
        onRoutes() {
            return this.$route.path.replace('/', '');
        },

        ...mapState(['menuData']),  // 从 Vuex 中获取 menuData

    },
    created() {
        const userData = sessionStorage.getItem("CurUser");
        const userData1 = JSON.parse(userData);
        const newImageUrl = userData1.photourl;

        // 调用 mutation 更新图片地址
        this.$store.commit('updateImageUrl', newImageUrl);
        // 通过 Event Bus 进行组件间通信，来折叠侧边栏
        bus.$on('collapse', msg => {
            this.collapse = msg;
            bus.$emit('collapse-content', msg);
        });

        // 从 localStorage 中加载菜单状态
        const isMenuCollapsed = localStorage.getItem('isMenuCollapsed');
        console.log('6' + isMenuCollapsed)
        if (isMenuCollapsed) {
            this.items = JSON.parse(isMenuCollapsed);
        } else {
            // 如果 localStorage 中没有保存状态，初始化为空数组
            this.items = [];
        }
        console.log('66' + this.items)
    },
    mounted() {
        // 将扁平的菜单数据转换为具有层级关系的数据结构
        console.log('7' + this.items)
        if (this.items.length === 0) {
            // const isMenuCollapsed = localStorage.getItem('isMenuCollapsed');
            this.items = this.buildMenuHierarchy(this.menuData);
            localStorage.removeItem('isMenuCollapsed');
            localStorage.setItem('isMenuCollapsed', JSON.stringify(this.items));
            console.log('8' + this.menuData)
        } else {
            console.log('9' + this.items)
        }

        // Call setmessage() immediately
        this.setmessage();

        // Call setmessage() every 30 seconds
        this.intervalID = setInterval(() => {
            this.setmessage();
        }, 30000);


    },
    methods: {
        setmessage() {
            this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                pageSize: 999,
                pageNum: 1,
                searchKeyword: ""
            }).then(res => res.data).then(res => {

                const message = res.total;
                this.$store.commit('updatemessage', message);

            });
        },
        ...mapMutations(['updateImageUrl']),
        // 构建具有层级关系的菜单数据结构
        buildMenuHierarchy(flatMenuData) {
            const map = new Map();
            const menuHierarchy = [];

            // 将扁平的菜单数据放入 map 中，以 menuid 为 key
            flatMenuData.forEach(item => {
                const menuItem = {
                    index: item.indexpath,
                    title: item.title,
                    icon: item.icon,
                    level: item.level,

                };
                map.set(item.menuid, menuItem);
            });

            // 根据 parentid 构建层级关系
            flatMenuData.forEach(item => {
                const menuItem = map.get(item.menuid);
                if (item.parentid !== 0) {
                    const parentItem = map.get(item.parentid);

                    // 第二层除了操作管理其他都没有 subs
                    if (item.level === 2 && parentItem) {
                        parentItem.subs = parentItem.subs || [];
                        parentItem.subs.push(menuItem);
                    }

                    // 操作管理下的子节点
                    if (item.level === 3 && parentItem && parentItem.index === 'operation') {
                        parentItem.subs = parentItem.subs || [];
                        parentItem.subs.push(menuItem);
                    }
                } else {
                    // 第一层，所有节点都加 subs
                    menuHierarchy.push(menuItem);
                }
            });

            return menuHierarchy;
        }






    }
};
</script>

<style scoped>
.sidebar {
    display: block;
    position: absolute;
    left: 0;
    top: 70px;
    bottom: 0;
    overflow-y: scroll;
}

.sidebar::-webkit-scrollbar {
    width: 0;
}

.sidebar-el-menu:not(.el-menu--collapse) {
    width: 250px;
}

.sidebar>ul {
    height: 100%;
}
</style>
