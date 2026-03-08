<template>
    <div class="container11">
        <div class="header1">
            <h2>农资信息链接</h2>
        </div>
        <div class="content">
            <div v-for="(item, index) in items" :key="index" class="item" @click="redirectTo(item.url)">
                {{ item.text }}
            </div>
        </div>
    </div>
</template>
  
<script>
export default {
    data() {
        return {
            items: [
                { text: '中国水产科学研究院', url: 'https://www.cafs.ac.cn/info/1468/26677.htm' },
                { text: '中国渔业协会', url: 'http://www.china-cfa.org/tzgg/20211230/666.html' },
                { text: '中国水产技术网', url: 'http://bbwfish.com/index_jishu.html' },
                { text: '中国渔药渔病网', url: 'http://bbwfish.com/index_yuyao.html' },
                { text: '饲料行情网', url: 'https://www.feedtrade.com.cn/index/index' },
                { text: '水产前沿网', url: 'http://fishfirst.cn/' }
            ]
        };
    },
    methods: {
        redirectTo(url) {
            // 在新标签页打开链接
            window.open(url, '_blank');
        }
    }
};
</script>
  
<style scoped>
.container11 {
    display: flex;
    flex-direction: column;
    align-items: center;
}

.header1 {
    margin-top: 20px;
    color: white;
}

.content {
    display: flex;
    flex-direction: column;
    align-items: center;
}

.item {
    width: 200px;
    height: 50px;
    margin-top: 10px;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(0deg, #2b6378, #002c41);
    color: white;
    border-radius: 5px;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.3);
    cursor: pointer;
}

.item:hover {
    background-color: #485460;
}
</style>
  