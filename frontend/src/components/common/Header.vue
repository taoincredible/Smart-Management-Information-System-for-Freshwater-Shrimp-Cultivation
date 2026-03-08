<template>
    <div class="header">
        <!-- 折叠按钮 -->


        <div class="collapse-btn" @click="collapseChage">
            <i v-if="!collapse" class="el-icon-s-fold"></i>
            <i v-else class="el-icon-s-unfold"></i>
        </div>
        <div class="logo">智慧青虾养殖信息管理系统</div>
        <div class="header-right">
            <div class="header-user-con">
                <!-- 实时监测 -->
                <div class="aizj1" @click="open1"  v-if="name1 !== 'admin'">

                    <el-tooltip effect="dark" :content="aijiance ? `关闭AI实时监测` : `打开AI实时监测`" placement="bottom">
                        <i class="el-icon-upload"></i>
                    </el-tooltip>
                </div>
                <!-- ai自检 -->
                <div class="aizj" @click="open" v-if="name1 !== 'admin'">
                    <el-tooltip effect="dark" content="AI自检" placement="bottom">
                        <i class="el-icon-cpu"></i>
                    </el-tooltip>
                </div>
                <!-- 全屏显示 -->
                <div class="btn-fullscreen" @click="handleFullScreen">
                    <el-tooltip effect="dark" :content="fullscreen ? `取消全屏` : `全屏`" placement="bottom">
                        <i class="el-icon-rank"></i>
                    </el-tooltip>
                </div>

                <!-- 消息中心 -->
                <div class="btn-bell">
                    <el-tooltip effect="dark" :content="messagecount ? `有${messagecount}条未读消息` : `消息中心`" placement="bottom">
                        <router-link to="/alarm_records">
                            <i class="el-icon-bell"></i>
                        </router-link>
                    </el-tooltip>
                    <span class="btn-bell-badge" v-if="messagecount"></span>
                </div>
                <!-- 用户头像 -->
                <div class="user-avator">
                    <!-- <img src="../../assets/img/img.jpg" /> -->
                    <img :src="require(`../../../public/EQ/${imageUrl}`)" alt="">

                </div>
                <!-- 用户名下拉菜单 -->
                <el-dropdown class="user-name" trigger="click" @command="handleCommand">
                    <span class="el-dropdown-link">
                        {{ username }}
                        <i class="el-icon-caret-bottom"></i>
                    </span>
                    <el-dropdown-menu slot="dropdown">

                        <el-dropdown-item command="myhome">个人中心</el-dropdown-item>

                        <el-dropdown-item divided command="loginout">退出登录</el-dropdown-item>
                    </el-dropdown-menu>
                </el-dropdown>
            </div>
        </div>
    </div>
</template>
<script>
import bus from '../common/bus';
import { mapState } from 'vuex';
export default {

    created() {
        this.$store.commit('setWeatherDescription', `你好 ${JSON.parse(sessionStorage.getItem('CurUser')).fullname}，欢迎使用由周涛开发的智慧青虾养殖信息管理系统，我是你的AI助手水精灵。`);
    },

    data() {
        return {
            text: '',
            qingqiu: false,
            collapse: false,
            fullscreen: false,
            aijiance: false,
            jinjievalue: '',
            // name:sessionStorage.getItem('CurUser'),
            // name:'zhoutao',
            avatarUrl: '',
            name: JSON.parse(sessionStorage.getItem('CurUser')).fullname,
            name1: JSON.parse(sessionStorage.getItem('CurUser')).username,
            message: 0,
            city: JSON.parse(sessionStorage.getItem('CurUser')).city,
            typename: '',
            oxlastExecutionTime: 0,
            phlastExecutionTime: 0,
            ntulastExecutionTime: 0,
            highlastExecutionTime: 0,
            templastExecutionTime: 0,
            lastExecutionTime: 0,
        };
    },

    computed: {
        username() {
            let username = localStorage.getItem('ms_username');
            console.log('999' + username)
            return username ? username : this.name;
        },
        ...mapState(['imageUrl']),
        ...mapState(['messagecount']),
        ...mapState(['weatherDescription']),
        ...mapState(['newox']),
        ...mapState(['newph']),
        ...mapState(['newtemp']),
        ...mapState(['newntu']),
        ...mapState(['newhigh']),
        ...mapState(['shuohua']),
        ...mapState(['messagecount']),
        ...mapState(['phhighcount']),
        ...mapState(['turhighcount']),
        ...mapState(['oxylowcount']),
        ...mapState(['deplowcount']),
        ...mapState(['phlowcount']),

        ...mapState(['typingFinished']),
    },
    methods: {
        startMonitoring() {
            this.oxlastExecutionTime = 0;
            this.phlastExecutionTime = 0;
            this.ntulastExecutionTime = 0;
            this.highlastExecutionTime = 0;
            this.lastExecutionTime = 0;
            this.unwatch = this.$watch(
                () => [
                    this.newph,
                    this.phhighcount,
                    this.phlowcount,
                    this.newhigh,
                    this.deplowcount,
                    this.newtemp,
                    this.newntu,
                    this.newox,
                    this.turhighcount,
                    this.oxylowcount,
                    this.typingFinished
                ],
                (newValues, oldValues) => {
                    this.updateExecutionTime(newValues);
                }
            );
        },

        stopMonitoring() {
            if (this.unwatch) {
                this.unwatch(); // 调用取消观察者函数
                this.unwatch = null; // 重置为 null，以便下次重新创建观察者
            }
        },

        updateExecutionTime() {
            console.log('00000', this.weatherDescription)
            if (this.typingFinished === true) {
                if (this.weatherDescription != '') {
                    return
                }
                if (this.shuohua===true) {
                    return
                }
                if (this.newph > this.phhighcount || this.newph < this.phlowcount) {
                    this.lastExecutionTime = this.phlastExecutionTime;
                    this.executeOperation('phlevel', this.newph, this.phhighcount, this.phlowcount);
                } else if (this.newhigh < this.deplowcount) {
                    this.lastExecutionTime = this.highlastExecutionTime;
                    this.executeOperation('depth', this.newhigh, this.deplowcount);
                } else if (this.newtemp > 30) {
                    this.executeOperation('temp', this.newtemp, 30);
                } else if (this.newntu > this.turhighcount) {
                    this.lastExecutionTime = this.ntulastExecutionTime;
                    this.executeOperation('turbidity', this.newntu, this.turhighcount);
                } else if (this.newox < this.oxylowcount) {
                    this.lastExecutionTime = this.oxlastExecutionTime;
                    this.executeOperation('dissolvedoxygen', this.newox, this.oxylowcount);
                }
            } else {
                return
            }


        },
        executeOperation(field, data, v1, v2) {
            // 获取当前时间
            this.isSettingAlarm = true
            const currentTime = Date.now();
            if (field === 'phlevel') {
                this.typename = 'PH值';
            }
            if (field === 'depth') {
                this.typename = '虾塘液位';
            }
            if (field === 'turbidity') {
                this.typename = '浊度';
            }
            if (field === 'dissolvedoxygen') {
                this.typename = '溶解氧';
            }
            if (field === 'temp') {
                this.typename = '虾塘温度';
            }
            this.jinjievalue = v1;
            if (field === 'phlevel') {
                this.jinjievalue = this.jinjievalue + v2
            }
            // console.log('oxlastExecutionTime', this.oxlastExecutionTime)
            // console.log('phlastExecutionTime', this.phlastExecutionTime)
            // console.log('ntulastExecutionTime', this.ntulastExecutionTime)
            // console.log('highlastExecutionTime', this.highlastExecutionTime)
            // console.log('lastExecutionTime', this.lastExecutionTime)
            // 检查是否距离上次执行操作已经过去五分钟
            console.log('0000000000000', this.lastExecutionTime);
            if (currentTime - this.lastExecutionTime >= 5 * 60 * 1000) {
                // 执行操作

                const text = this.typename + '异常，请及时处理！异常值是：' + data + ',警戒值是：' + this.jinjievalue;
                const wb = `  我是${JSON.parse(sessionStorage.getItem('CurUser')).fullname}，你现在是贴心的青虾养殖助手水精灵，然后我正在使用智慧青虾养殖系统，告诉我现在的异常情况,是那种类型的异常,你回答的
                这个系统有公司端，公司端可以看到所有的养殖户信息，为养殖户提供技术支持，系统有养殖监控模块（水质信息：ph，液位，温度，ntu，溶解氧）生产管理模块（操作管理包括换水、喂药、
          收获、喂饲料、养殖计划、虾塘管理、年终总结）、设备模块（投饵机、增氧机，维修保养信息）、基础管理模块（饲料库存管理、药品库存管理、苗种）、
          进货管理（饲料、药品）、环境监测模块（水质报警参数设置，病虫害监测记录、水质天气监测记录），知识库模块（技术文件，ai助手）等。实现了养殖环境水质气象信息的实时监测、
          养殖日常事务管理、生产记录、设备维护管理、养殖咨询和养殖规范查询等功能，水质信息异常、某一饲料不足、某一药品不足，病虫害异常，药品或者饲料要过期了，
          都会在右上角的预警模块中报警，现在系统监测到的异常情况是${text}同时现在有${this.messagecount}条预警信息,告诉我现在的异常情况然后以及有几条信息然后即使处理
          有什么建议给我,首先分析一下数据需要用到什么药品或者打开什么设备或者进行什么操作,你不要再重复一遍系统的功能了`;
                // this.$store.commit('setWeatherDescription', text);


                this.sendMessage2(wb);

                // 更新上次执行操作的时间为当前时间
                this.updatelasttime(field, currentTime)
            } else {
                // 如果距离上次执行操作未过去五分钟，则不执行操作
                console.log('距离上次执行操作未过去五分钟，不执行操作');
            }
        },
        updatelasttime(field, time) {

            if (field === 'phlevel') {
                this.phlastExecutionTime = time
            }
            if (field === 'depth') {
                this.highlastExecutionTime = time
            }
            if (field === 'turbidity') {
                this.ntulastExecutionTime = time
            }
            if (field === 'dissolvedoxygen') {
                this.oxlastExecutionTime = time
            }
            if (field === 'temp') {
                this.templastExecutionTime = time
            }
        },
        open1() {
            if (this.aijiance === false) {


                this.$store.commit('setWeatherDescription', 'AI实时监测打开成功。');
                this.$notify({
                    title: '成功',
                    message: 'AI实时监测打开成功！',
                    type: 'success'
                });

            } else {

                this.$store.commit('setWeatherDescription', 'AI实时监测已关闭。');
                this.$notify({
                    title: 'AI实时监测关闭成功',
                    message: 'AI实时监测关闭成功',
                    type: 'success'
                });
            }
            this.aijiance = !this.aijiance;
        },
        open() {
            this.$alert('你确定要进行AI自检吗', '提示', {
                confirmButtonText: '确定',
                callback: action => {
                    // 在这里触发你想要执行的事件
                    this.someOtherEvent();
                }
            });
        },
        someOtherEvent() {
            // 执行其他事件的代码
            this.text = `你现在是贴心的青虾养殖助手水精灵，你回答的时候第一句话说‘AI自检成功’，然后先介绍一下你自己，然后我正在使用智慧青虾养殖系统，
          我是${JSON.parse(sessionStorage.getItem('CurUser')).fullname}，这个系统有公司端，公司端可以看到所有的养殖户信息，为养殖户提供技术支持，
              系统有养殖监控模块（水质信息：ph，液位，温度，ntu，溶解氧）生产管理模块（操作管理包括换水、喂药、
          收获、喂饲料、养殖计划、虾塘管理、年终总结）、设备模块（投饵机、增氧机，维修保养信息）、基础管理模块（饲料、药品、苗种）、进货管理（饲料、药品）、
          环境监测模块（水质报警参数设置，病虫害监测记录、水质天气监测记录），知识库模块（技术文件，ai助手）等。实现了养殖环境水质气象信息的实时监测、
          养殖日常事务管理、生产记录、设备维护管理、养殖咨询和养殖规范查询等功能，水质信息异常、某一饲料不足、某一药品不足都会在右上
          角的预警模块中报警,现在系统监测到的虾塘A的ph值是:${this.newph},溶解氧是${this.newox}，浊度是${this.newntu}，温度是${this.newtemp}，液位是${this.newhigh}，
          我在系统中设置的ph预警值是${this.phhighcount}，浊度上限预警值是${this.turhighcount}，溶解氧下限预警值是${this.oxylowcount}，
          液位下限预警值是${this.deplowcount}，现在有${this.messagecount}条预警信息,告诉我有几条信息然后即使处理
          有什么建议给我,必要时可以让我联系养殖公司，首先分析一下数据需要用到什么药或者打开什么设备或者进行什么操作,你不要再重复一遍系统的功能了`;
            this.sendMessage(this.text);

        },
        sendMessage(text) {
            if (JSON.parse(sessionStorage.getItem('CurUser')).username === 'admin') {
                this.$store.commit('setWeatherDescription', '你好，欢迎使用由周涛开发的智慧青虾养殖信息管理系统，我是你的AI助手水精灵。');
                return
            }
            // 将用户输入发送到后端
            this.$axios.post(this.$httpUrl + "/chatapi/sendMessage", { content: text })
                .then(response => {
                    console.log('7777777777777', response.data)
                    this.$store.commit('setWeatherDescription', response.data.content);
                    if (response.data.content != '' || null) {
                        this.$notify({
                            title: '成功',
                            message: 'AI自检成功！',
                            type: 'success'
                        });
                    }

                })
                .catch(error => {
                    console.error("发送消息时出错:", error);
                    this.$notify.error({
                        title: '自检失败',
                        message: 'error，请重试'
                    });
                });



        },
        sendMessage2(text) {
            this.qingqiu = true;
            if (JSON.parse(sessionStorage.getItem('CurUser')).username === 'admin') {
                this.$store.commit('setWeatherDescription', '你好，欢迎使用由周涛开发的智慧青虾养殖信息管理系统，我是你的AI助手水精灵。');
                return
            }
            // 将用户输入发送到后端

            this.$axios.post(this.$httpUrl + "/chatapi/sendMessage", { content: text })
                .then(response => {
                    console.log('7777777777777', response.data)
                    this.$store.commit('setWeatherDescription', response.data.content);
                    this.qingqiu = false;
                    // setTimeout(() => {
                    //     // 在这里执行其他操作
                    //     if (this.typingFinished === true) {
                    //         this.$store.commit('setWeatherDescription', response.data.content);
                    //     }
                    // }, 3000);

                    // if (response.data.content != '' || null) {
                    //     this.$notify({
                    //         title: '成功',
                    //         message: 'AI自检成功！',
                    //         type: 'success'
                    //     });
                    // }

                })
                .catch(error => {
                    console.error("发送消息时出错:", error);
                    this.$notify.error({
                        title: 'AI监测遇到问题',
                        message: 'error，请重试'
                    });
                });



        },
        // getdata() {
        //     this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
        //         pageSize: 999,
        //         pageNum: 1,
        //         searchKeyword: ""
        //     }).then(res => res.data).then(res => {

        //        this.message=res.total;
        //        console.log('7777777777777',this.message)
        //     });
        // },
        // 用户名下拉菜单选择事件
        handleCommand(command) {
            if (command == 'myhome') {
                this.$router.push('/myhome')
            }

            if (command == 'loginout') {
                this.$confirm('您确定要退出登录吗?', '提示', {
                    confirmButtonText: '确定',
                    type: 'warning',
                    center: true
                }).then(() => {
                    this.$store.commit('setdlstate', 1);
                    this.$store.commit('setWeatherDescription', '');
                    this.$message({
                        type: 'success',
                        message: '退出登录成功'

                    })
                    sessionStorage.clear()
                    localStorage.removeItem('isMenuCollapsed');
                    this.$router.push('/login');
                }).catch(() => {
                    this.$message({
                        type: 'info',
                        message: '已取消退出登录'

                    })

                })

            }

        },
        // 侧边栏折叠
        collapseChage() {
            this.collapse = !this.collapse;
            bus.$emit('collapse', this.collapse);

        },
        // 全屏事件
        handleFullScreen() {
            let element = document.documentElement;
            if (this.fullscreen) {
                if (document.exitFullscreen) {
                    document.exitFullscreen();
                } else if (document.webkitCancelFullScreen) {
                    document.webkitCancelFullScreen();
                } else if (document.mozCancelFullScreen) {
                    document.mozCancelFullScreen();
                } else if (document.msExitFullscreen) {
                    document.msExitFullscreen();
                }
            } else {
                if (element.requestFullscreen) {
                    element.requestFullscreen();
                } else if (element.webkitRequestFullScreen) {
                    element.webkitRequestFullScreen();
                } else if (element.mozRequestFullScreen) {
                    element.mozRequestFullScreen();
                } else if (element.msRequestFullscreen) {
                    // IE11
                    element.msRequestFullscreen();
                }
            }
            this.fullscreen = !this.fullscreen;
        }
    },
    watch: {
        aijiance(newVal, oldVal) {
            console.log('442424', newVal)
            if (newVal === true) {

                setTimeout(() => {
                    this.startMonitoring();
                }, 3500);


            } else {
                // 当 aijiance 变为 false 时停止监听其他状态的变化
                this.stopMonitoring();
            }
        },
        weatherDescription(newValue) {
            if (newValue === '') {
                this.flag = false
            } else {
                this.flag = true
            }
            return
        },
        shuohua(newValue) {
        
        }
    },


    mounted() {
        if (document.body.clientWidth < 1500) {
            this.collapseChage();
        }
        this.$store.commit('setCity', this.city);

    }
};
</script>
<style scoped>
.header {
    position: relative;
    box-sizing: border-box;
    width: 100%;
    height: 70px;
    font-size: 22px;
    color: #fff;

}

.collapse-btn {
    float: left;
    padding: 0 21px;
    cursor: pointer;
    line-height: 70px;
}

.header .logo {
    float: left;
    width: 270px;
    line-height: 70px;
}

.header-right {
    float: right;
    padding-right: 50px;
}

.header-user-con {
    display: flex;
    height: 70px;
    align-items: center;
}

.aizj {

    margin-right: 5px;
    font-size: 24px;
    cursor: pointer;
}

.aizj1 {

    margin-right: 10px;
    font-size: 24px;
    cursor: pointer;
}

.btn-fullscreen {
    transform: rotate(45deg);
    margin-right: 5px;
    font-size: 24px;
}

.btn-bell,
.btn-fullscreen {
    position: relative;
    width: 30px;
    height: 30px;
    text-align: center;
    border-radius: 15px;
    cursor: pointer;
}

.btn-bell-badge {
    position: absolute;
    right: 0;
    top: 0px;
    width: 8px;
    height: 8px;
    border-radius: 4px;
    background: #f56c6c;
    color: #fff;
}

.btn-bell .el-icon-bell {
    position: relative;
    top: 2px;
    color: #fff;
}

.user-name {
    margin-left: 10px;
}

.user-avator {
    margin-left: 20px;
}

.user-avator img {
    display: block;
    width: 40px;
    height: 40px;
    border-radius: 50%;
}

.el-dropdown-link {
    color: #fff;
    cursor: pointer;
}

.el-dropdown-menu__item {
    text-align: center;
}
</style>
