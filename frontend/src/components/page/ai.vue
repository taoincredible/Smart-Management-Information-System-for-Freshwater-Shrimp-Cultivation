<template>
    <div class="ai">

        <el-button @click="handleStop" type="primary">停止</el-button>

        <div class="wz" >
            <span class="aicontent" ref="typedText">{{ typedText }}</span>
        </div>
    </div>
</template>
<script>
import { mapState } from 'vuex';
const synth = window.speechSynthesis;
const msg = new SpeechSynthesisUtterance();
export default {
    data() {
        return {
            timer: '',
            typedText: '', // 初始化打字机效果的文字为空
            currentIndex: 0,// 初始化当前字符的索引为0

        };
    },
    computed: {
        // 使用 mapState 辅助函数将 weatherDescription 映射到当前组件的计算属性中
        ...mapState(['weatherDescription']),
    },
    created() {
        // this.playVoice(this.weatherDescription);
        if (JSON.parse(sessionStorage.getItem('CurUser')).username === 'admin') {
            this.$store.commit('setWeatherDescription', '你好，欢迎使用由周涛开发的智慧青虾养殖信息管理系统，我是你的AI助手水精灵');
        }
        setTimeout(() => {
            this.playVoice(this.weatherDescription);
        }, 1000);

    },
    watch: {
       
        weatherDescription(newValue) {
            if (newValue === '') {
                return
            }
            this.typedText = '';
            this.currentIndex = 0;
            this.playVoice(newValue);
            this.$store.commit('updatetyping', false);
        }
    },
    methods: {
        redirectTo(route) {
            this.$router.push(route);
        },
        startTyping(text) {
            const typingSpeed = 100; // 设置打字速度，单位为毫秒
            // 使用定时器逐个字符地添加到 typedText 中
            this.timer = setInterval(() => {
                if (this.currentIndex < text.length) {
                    this.typedText += text[this.currentIndex];
                    this.currentIndex++;
                } else {
                    clearInterval(this.timer); // 如果所有字符都添加完毕，清除定时器
                    this.$store.commit('updatetyping', true);
                    this.$store.commit('setWeatherDescription', '');


                }
            }, typingSpeed);
        },
        playVoice(data) {
            this.handleSpeak(data); // 传入需要播放的文字
            setTimeout(() => {
                this.startTyping(data);
            }, 2000);
        },

        // 语音播报的函数
        handleSpeak(text) {
            msg.text = text; // 文字内容
            msg.lang = "zh-CN"; // 使用的语言:中文
            msg.volume = 1; // 声音音量：1
            msg.rate = 1.5; // 语速：1
            msg.pitch = 1; // 音高：1

            // 设置监听语音播放结束事件
            msg.onend = () => {
                // 在语音播放结束时执行一些操作，比如更新状态为不在说话状态
                this.$store.commit('updateshuohua', false);
                setTimeout(() => {
                    this.typedText = ''
                }, 2000);
            };

            // 播放语音
            synth.speak(msg);

            // 更新状态为在说话状态
            this.$store.commit('updateshuohua', true);
        },

        // 语音停止
        handleStop() {
            clearInterval(this.timer);
            synth.cancel(); // 停止语音播放
            this.$store.commit('setWeatherDescription', '');
            this.typedText = '';

            this.currentIndex = 0;
            this.$store.commit('updatetyping', true);

        }
    }
};
</script>
<style>
.ai {
    height: 440px;
    background-image: url("../../assets/img/ai01.gif");
    background-position: -150px 0px;
    /* 调整背景图片位置 */
    background-size: cover;
    /* 将背景图片调小为背景区域的一半大小 */
    border: 3px solid black;
    overflow-y: auto; /* 超出高度时显示纵向滚动条 */
}

.aicontent {
    color: aliceblue;

    overflow: hidden;
}

.wz {
    margin-left: 10px;
    margin-right: 10px;
    max-height: 440px; /* 限制最大高度 */
   
    display: flex;
    align-items: flex-start;

}
</style>
