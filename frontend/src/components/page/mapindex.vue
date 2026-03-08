<template>
    <div id="container"></div>
</template>
<script>
// import AMapLoader from "@amap/amap-jsapi-loader";
// 设置安全密钥
// window._AMapSecurityConfig = {
//     securityJsCode: "d9d8348d5b0ed8a425048b064a80b59f",
// };
import { mapState } from 'vuex';
import { mapMutations } from 'vuex';
export default {
    data() {
        return {
            tableData1: [],
            map: null,
            textMarker1: null,
            textMarker2: null,
        };
    },
    methods: {
        ...mapMutations(['setCity']),
        initMap() {
            AMapLoader.load({
                key: "b7ac52576d62ad1f67957c40dca61012", // 替换为高德地图的 Web 端开发者 Key
                version: "2.0", // 指定要加载的 JSAPI 的版本，缺省时默认为 1.4.15
                plugins: ["AMap.Scale"], // 需要使用的的插件列表，如比例尺'AMap.Scale'等
            })
                .then((AMap) => {
                    // 初始化地图
                    this.map = new AMap.Map("container", {
                        layers: [
                            // 卫星
                            new AMap.TileLayer.Satellite(),
                            // 路网
                            new AMap.TileLayer.RoadNet(),
                        ],
                        zoom: 7, // 初始化地图级别
                        center: [120.170131, 30.543659], // 中心点坐标
                        resizeEnable: true,
                        // mapStyle: "amap://styles/dark", // 使用深色主题
                    });
                    for (let i = 0; i < this.tableData1.length; i++) {
                        const location = this.tableData1[i].location.split(',').map(parseFloat);
                        const markerIndex = i + 1; // 标记索引，从1开始
                        const companyname = this.tableData1[i].companyname.slice(-2);
                        const userid = this.tableData1[i].userid;
                        // 动态命名每个标记变量
                        this['textMarker' + markerIndex] = new AMap.Text({
                            text: companyname + '养殖基地',
                            anchor: 'center',
                            draggable: false,
                            cursor: 'pointer',
                            angle: 0,
                            style: {
                                'padding': '.40rem',
                                'margin-bottom': '0rem',
                                'border-radius': '.25rem',
                                'background-color': 'white',
                                'width': '6rem',
                                'border-width': 0,
                                'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                                'text-align': 'center',
                                'font-size': '15px',
                                'color': 'blue',
                            },
                            position: location,
                        });

                        // 将文本标记添加到地图上
                        this['textMarker' + markerIndex].setMap(this.map);
                        this['textMarker' + markerIndex].on('click', () => {
                            this.showTextMarkerInfo(companyname, userid);
                        });
                    }


                    // this.textMarker1 = new AMap.Text({
                    //     text: '浙江德清养殖基地',
                    //     anchor: 'center', // 设置文本标记锚点
                    //     draggable: false,
                    //     cursor: 'pointer',
                    //     angle: 0,
                    //     style: {
                    //         'padding': '.40rem',
                    //         'margin-bottom': '0rem',
                    //         'border-radius': '.25rem',
                    //         'background-color': 'white',
                    //         'width': '6rem',
                    //         'border-width': 0,
                    //         'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                    //         'text-align': 'center',
                    //         'font-size': '5px',
                    //         'color': 'blue',
                    //     },
                    //     position: [120.170131, 30.543659],
                    // });

                    // this.textMarker1.setMap(this.map);

                    // this.textMarker2 = new AMap.Text({
                    //     text: '江苏镇江养殖基地',
                    //     anchor: 'center', // 设置文本标记锚点
                    //     draggable: false,
                    //     cursor: 'pointer',
                    //     angle: 0,
                    //     style: {
                    //         'padding': '.40rem',
                    //         'margin-bottom': '0rem',
                    //         'border-radius': '.25rem',
                    //         'background-color': 'white',
                    //         'width': '6rem',
                    //         'border-width': 0,
                    //         'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                    //         'text-align': 'center',
                    //         'font-size': '5px',
                    //         'color': 'blue',
                    //     },
                    //     position: [119.51, 31.96],
                    // });

                    // this.textMarker2.setMap(this.map);

                    // this.textMarker3 = new AMap.Text({
                    //     text: '安徽宣州养殖基地',
                    //     anchor: 'center', // 设置文本标记锚点
                    //     draggable: false,
                    //     cursor: 'pointer',
                    //     angle: 0,
                    //     style: {
                    //         'padding': '.40rem',
                    //         'margin-bottom': '0rem',
                    //         'border-radius': '.25rem',
                    //         'background-color': 'white',
                    //         'width': '6rem',
                    //         'border-width': 0,
                    //         'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                    //         'text-align': 'center',
                    //         'font-size': '5px',
                    //         'color': 'blue',
                    //     },
                    //     position: [118.72, 30.84],
                    // });

                    this.textMarker3.setMap(this.map);
                    // 监听文本标记的点击事件
                    // this.textMarker1.on('click', this.showTextMarkerInfo);
                    // this.textMarker2.on('click', this.showTextMarkerInfo1);
                    // this.textMarker3.on('click', this.showTextMarkerInfo3);
                })
                .catch((e) => {
                    console.log(e);
                });
        },
        showTextMarkerInfo(city, userid) {
            // 调用 mutation 更新图片地址
            console.log('888888',city,userid);
            this.$store.commit('setCity', city);
            this.$store.commit('setUser', userid);
            this.$router.replace('/index');
        },
    
        loadPost2() {
            this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
                pageSize: 88,
                pageNum: 1,
                // 搜索参数
                searchKeyword: ""
            }).then(res => res.data).then(res => {
                console.log('888888888888', res);
                this.tableData1 = res.data;
                this.initMap();

            })
        },
    },
    beforeMount() {

    },
    mounted() {
        console.log('748')
        this.loadPost2();


    },

};
</script>


  
<style scoped>
#container {
    overflow: hidden;
    width: 100%;
    height: 100%;
    margin: 0;
    font-family: "微软雅黑";
}

/* 隐藏高德logo */
.amap-logo {
    display: none !important;
}

/* 隐藏高德版权 */
.amap-copyright {
    display: none !important;
}
</style>
  