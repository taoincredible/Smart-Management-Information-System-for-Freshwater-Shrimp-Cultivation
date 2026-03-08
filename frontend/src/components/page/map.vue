<template>
    <div id="container"></div>
</template>
<script>
// import AMapLoader from "@amap/amap-jsapi-loader";
// // 设置安全密钥
// window._AMapSecurityConfig = {
//     securityJsCode: "d9d8348d5b0ed8a425048b064a80b59f",
// };

export default {
    data() {
        return {
            map: null,
            textMarker1: null,
            textMarker2: null,
        };
    },
    methods: {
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
                        zoom: 18, // 初始化地图级别
                        center: [120.170131, 30.543659], // 中心点坐标
                        resizeEnable: true,
                        // mapStyle: "amap://styles/dark", // 使用深色主题
                    });

                    this.textMarker1 = new AMap.Text({
                        text: 'A塘',
                        anchor: 'center', // 设置文本标记锚点
                        draggable: false,
                        cursor: 'pointer',
                        angle: 0,
                        style: {
                            'padding': '.60rem 1.25rem',
                            'margin-bottom': '1rem',
                            'border-radius': '.25rem',
                            'background-color': 'white',
                            'width': '2rem',
                            'border-width': 0,
                            'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                            'text-align': 'center',
                            'font-size': '16px',
                            'color': 'blue',
                        },
                        position: [120.170131, 30.543659],
                    });

                    this.textMarker1.setMap(this.map);

                    this.textMarker2 = new AMap.Text({
                        text: 'B塘',
                        anchor: 'center', // 设置文本标记锚点
                        draggable: false,
                        cursor: 'pointer',
                        angle: 0,
                        style: {
                            'padding': '.60rem 1.25rem',
                            'margin-bottom': '1rem',
                            'border-radius': '.25rem',
                            'background-color': 'white',
                            'width': '2rem',
                            'border-width': 0,
                            'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                            'text-align': 'center',
                            'font-size': '16px',
                            'color': 'blue',
                        },
                        position: [120.170121, 30.544116],
                    });

                    this.textMarker2.setMap(this.map);
                    // 监听文本标记的点击事件
                    this.textMarker1.on('click', this.showTextMarkerInfo);
                })
                .catch((e) => {
                    console.log(e);
                });
        },
        showTextMarkerInfo() {
            // 在这里实现点击标记显示详细信息的逻辑
            alert("点击了虾塘标记，显示详细信息");
        },
        
     
    },
    beforeMount() {
       
    },
    mounted() {
        console.log('748')
        this.initMap();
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
  