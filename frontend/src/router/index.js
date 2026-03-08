import Vue from 'vue';
import Router from 'vue-router';

Vue.use(Router);

export default new Router({
  mode: 'history',
  routes: [
    {
      path: '/',
      redirect: '/login'
    },
    {
      path: '/login', // 添加登录页面的路径
      component: () => import(/* webpackChunkName: "login" */ '../components/page/Login.vue'), // 替换为你的登录组件名称
      meta: { title: '登录' } // 可选的元信息，用于描述路由
    },

    {
      path: '/',
      component: () => import(/* webpackChunkName: "home" */ '../components/common/Home.vue'),
      meta: { title: '自述文件' },
      children: [
        {
          path: '/index',
          component: () => import(/* webpackChunkName: "page1" */ '../components/page/page1.vue'),
          meta: { title: '养殖监控' }
        },
        {
          path: '/operationall',
          component: () => import(/* webpackChunkName: "icon" */ '../components/page/operationall.vue'),
          meta: { title: '操作管理' }
        },
        {
          path: '/culturist',
          component: () => import(/* webpackChunkName: "icon" */ '../components/page/culturist.vue'),
          meta: { title: '人员信息' }
        },
        {
          path: '/farm',
          component: () => import(/* webpackChunkName: "icon" */ '../components/page/farm.vue'),
          meta: { title: '养殖场基本信息' }
        },
        {
          path: '/train',
          component: () => import(/* webpackChunkName: "icon" */ '../components/page/training.vue'),
          meta: { title: '培训信息记录' }
        },
        {
          path: '/pond',
          component: () => import(/* webpackChunkName: "icon" */ '../components/page/pond.vue'),
          meta: { title: '虾塘管理' }
        },
        {
          path: '/in_out_pool',
          component: () => import(/* webpackChunkName: "table" */ '../components/page/in_out_pool.vue'),
          meta: { title: '进出池记录' }
        },
        {
          path: '/mymap',
          component: () => import(/* webpackChunkName: "table" */ '../components/page/mymap.vue'),
          meta: { title: '设备管理' }
        },
        {
          path: '/feeding',
          component: () => import(/* webpackChunkName: "tabs" */ '../components/page/feeding.vue'),
          meta: { title: '投喂记录' }
        },
        {
          path: '/medication',
          component: () => import(/* webpackChunkName: "form" */ '../components/page/medication.vue'),
          meta: { title: '用药记录' }
        },
        {
          path: '/water_change',
          component: () => import(/* webpackChunkName: "water_change" */ '../components/page/water_change.vue'),
          meta: { title: '换水操作' }
        },
        {
          path: '/harvesting',
          component: () => import(/* webpackChunkName: "harvesting" */ '../components/page/harvesting.vue'),
          meta: { title: '收获操作' }
        },
        {
          path: '/breeding_plan',
          component: () => import(/* webpackChunkName: "breeding_plan" */ '../components/page/breeding_plan.vue'),
          meta: { title: '养殖计划' }
        },
        {
          path: '/seedling_management',
          component: () => import(/* webpackChunkName: "seedling_management" */ '../components/page/seedling_management.vue'),
          meta: { title: '苗种管理' }
        },
        // {
        //   path: '/drug_management',
        //   component: () => import(/* webpackChunkName: "drug_management" */ '../components/page/drug_management.vue'),
        //   meta: { title: '药品管理' }
        // },
        {
          path: '/feed_management',
          component: () => import(/* webpackChunkName: "feed_management" */ '../components/page/feed_management.vue'),
          meta: { title: '饲料管理' }
        },
        {
          path: '/personnel_management',
          component: () => import(/* webpackChunkName: "personnel_management" */ '../components/page/personnel_management.vue'),
          meta: { title: '人员管理' }
        },
        {
          path: '/seedling_purchase',
          component: () => import(/* webpackChunkName: "seedling_purchase" */ '../components/page/seedling_purchase.vue'),
          meta: { title: '苗种进货' }
        },
        {
          path: '/drug_purchase',
          component: () => import(/* webpackChunkName: "drug_purchase" */ '../components/page/drug_purchase.vue'),
          meta: { title: '药品进货' }
        },
        {
          path: '/feed_purchase',
          component: () => import(/* webpackChunkName: "feed_purchase" */ '../components/page/feed_purchase.vue'),
          meta: { title: '饲料进货' }
        },
        {
          path: '/disease_pest_monitoring',
          component: () => import(/* webpackChunkName: "disease_pest_monitoring" */ '../components/page/disease_pest_monitoring.vue'),
          meta: { title: '病虫害监测' }
        },
        {
          path: '/alarm_records',
          component: () => import(/* webpackChunkName: "alarm_records" */ '../components/page/alarm_records.vue'),
          meta: { title: '报警记录' }
        },
        {
          path: '/sensor_records',
          component: () => import(/* webpackChunkName: "sensor_records" */ '../components/page/sensor_records.vue'),
          meta: { title: '水质信息采集' }
        },
        {
          path: '/environmental_forecast',
          component: () => import(/* webpackChunkName: "environmental_forecast" */ '../components/page/environmental_forecast.vue'),
          meta: { title: '天气信息采集' }
        },
        {
          path: '/customer_management',
          component: () => import(/* webpackChunkName: "customer_management" */ '../components/page/customer_management.vue'),
          meta: { title: '客户管理' }
        },
        {
          path: '/sales_orders',
          component: () => import(/* webpackChunkName: "sales_orders" */ '../components/page/sales_orders.vue'),
          meta: { title: '销售订单' }
        },
        {
          path: '/sales_reports',
          component: () => import(/* webpackChunkName: "sales_reports" */ '../components/page/sales_reports.vue'),
          meta: { title: '销售报告' }
        },
        // 知识库模块
        {
          path: '/expert_consultation',
          component: () => import(/* webpackChunkName: "expert_consultation" */ '../components/page/expert_consultation.vue'),
          meta: { title: '专家咨询' }
        },
        {
          path: '/case_based_reasoning',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/case_based_reasoning.vue'),
          meta: { title: '知识库' }
        },
        {
          path: '/myhome',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/myhome.vue'),
          meta: { title: '个人中心' }
        },
        {
          path: '/file1',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/file1.vue'),
          meta: { title: '青虾养殖技术规范' }
        },
        {
          path: '/file2',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/file2.vue'),
          meta: { title: '“太湖2号”青虾绿色高效养殖技术探讨_陈启凤' }
        },
        {
          path: '/file3',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/file3.vue'),
          meta: { title: '青虾“太湖2号”“112”育苗技术及管理模式_郭丽芸' }
        },
        {
          path: '/file4',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/file4.vue'),
          meta: { title: '青虾池塘大规格生态养殖技术_许尤文' }
        },
        {
          path: '/base',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/base.vue'),
          meta: { title: '首页' }
        },
        {
          path: '/monitoring',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/monitoring.vue'),
          meta: { title: '监控大屏' }
        },
        {
          path: '/contract',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/contract.vue'),
          meta: { title: '签约管理' }
        },
        {
          path: '/orders',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/orders.vue'),
          meta: { title: '采购订单管理' }
        },
        {
          path: '/quality',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/quality.vue'),
          meta: { title: '质检管理' }
        },
        {
          path: '/zhoutao',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/zhoutao.vue'),
          meta: { title: '电量消耗信息' }
        },
        {
          path: '/setting',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/setting.vue'),
          meta: { title: '水质预警参数设置' }
        },
        {
          path: '/disease_pest_monitoring',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/disease_pest_monitoring.vue'),
          meta: { title: '病虫害监测记录' }
        },
        {
          path: '/summary',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/summary.vue'),
          meta: { title: '年终总结' }
        },
        {
          path: '/feeder',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/feeder.vue'),
          meta: { title: '投饵机管理' }
        },
        {
          path: '/feederitems',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/feederitems.vue'),
          meta: { title: '投饵机维修保养记录' }
        },
        {
          path: '/oxygenmachine',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/oxygenmachine.vue'),
          meta: { title: '增氧机管理' }
        },
        {
          path: '/oxygenmachineitems',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/oxygenmachineitems.vue'),
          meta: { title: '增氧维修保养记录' }
        },
        {
          path: '/drugtree',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/drugtree.vue'),
          meta: { title: '药品管理' }
        },
        {
          path: '/lw',
          component: () => import(/* webpackChunkName: "case_based_reasoning" */ '../components/page/lw.vue'),
          meta: { title: '药品管理' }
        }
      ]
    }

  ]
});
