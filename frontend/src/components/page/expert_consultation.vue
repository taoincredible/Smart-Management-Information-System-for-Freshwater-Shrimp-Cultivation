<!-- App.vue -->
<template>
  <div id="app">
    <div class="chat-window">
      <div v-for="message in messages" :key="message.id" :class="getMessageContainerClasses(message)">
        <div class="message-bubble" :class="getMessageBubbleClasses(message)">
          <img v-if="message.isUser" class="avatar user-avatar" :src="require(`../../../public/EQ/${imageUrl}`)" alt="User Avatar" />
         
          {{ message.content }}
          <img v-if="!message.isUser" class="avatar server-avatar" src="../../assets/img/ai02.gif" alt="Server Avatar" />
        </div>
      </div>
    </div>
    <input v-model="userInput" @keyup.enter="sendMessage" placeholder="输入消息..." />
    <button @click="sendMessage">发送</button>
  </div>
</template>

<script>
import { mapState } from 'vuex';
const synth = window.speechSynthesis;
const msg = new SpeechSynthesisUtterance();
export default {
  data() {
    return {
      messages: [],
      userInput: "",
    };
  },
  created() {
    this.first()
  },
  computed:{
    ...mapState(['imageUrl']),
  },
  methods: {
    first() {
      this.messages.push({ content: '你好呀~宝贝，我是你的AI助手水精灵。', isUser: false });
      const text = '你好呀~宝贝儿，我是你的AI助手水精灵儿。'
      this.handleSpeak(text)

      // const chatWindow = this.$el.querySelector('.chat-window');
      // chatWindow.scrollTop = chatWindow.scrollHeight;

    },
    handleSpeak(text) {
      msg.text = text; // 文字内容
      msg.lang = "zh-CN"; // 使用的语言:中文
      msg.volume = 1; // 声音音量：1
      msg.rate = 1.5; // 语速：1
      msg.pitch = 1; // 音高：1
      // 播放语音
      synth.speak(msg);

    },
    sendMessage() {
      // 显示用户消息在右侧
      this.messages.push({ content: this.userInput, isUser: true });
      const text = ` 我是${JSON.parse(sessionStorage.getItem('CurUser')).fullname}，你现在是贴心的青虾养殖助手水精灵，然后我正在使用智慧青虾养殖系统
                这个系统有公司端模块，公司端可以看到所有的养殖户信息，为养殖户提供技术支持，
                首先你需要了解一些信息‘我的毕业设计导师是郑兴旺老师，郑兴旺老师，郑兴旺老师，我信息管理与信息系统专业的学生，系统的业务流程就是，公司和养殖户签约，公司会来收养殖户的青虾，这个系统还有养殖监控模块（水质信息：ph，液位，温度，ntu，溶解氧）生产管理模块（操作管理包括换水操作、喂药操作、
          收获操作、喂饲料操作、养殖计划、虾塘管理（可以在地图上查看虾塘的位置，可以对虾塘新增修改虾塘的信息，管理虾塘的信息）、年终总结（是一些数据分析图表，包括不同种类的青虾收获总重统计，
          饲料使用统计，药品使用统计，药品和饲料库存占比统计，还有不同种类的报警次数统计，））、设备模块（投饵机、增氧机，维修保养信息）、基础管理模块（饲料库存管理、药品库存管理、苗种）、
          进货管理（饲料、药品）、环境监测模块（水质报警参数设置，病虫害监测记录、水质天气监测记录），知识库模块（技术文件，ai助手）等。AI实时监测水质数据模块，AI水质分析模块，人脸识别登录模块，
          所有的信息管理模块都可以增删改查操作，实现了养殖环境水质气象信息的实时监测、养殖日常事务管理、生产记录、设备维护管理、养殖咨询和养殖规范查询等功能，水质信息异常、某一饲料不足、某一药品不足，病虫害异常，药品或者饲料要过期了，
          都会在右上角的预警模块中报警，在教你一些青虾的养殖技术：由于青虾养殖和河蟹养殖所需生境相似，河 
蟹养殖塘良好的养殖环境和充足的饵料使得培育 
出的抱卵虾普遍规格更大，体质健壮肥满。江苏 
省河蟹养殖面积大，充分利用河蟹养殖塘开展青 
虾种虾(抱卵虾)的培育，既解决了池塘资源稀缺 
的问题，又培育出更加优良的种虾，具有非常重 
要的意义。具体操作如下。 选择的河蟹养殖池塘形状以长方形、东西向 
为宜，池底平坦、不渗漏。水深 1.0～1.5 米，池 
塘坡比为1∶(2.5～3)。水源充足、水质良好、排 
灌方便、没有对养殖环境构成危害的污染物。放 
养前修整池埂，加固塘岸，池埂四周设置50厘米 
高的防逃网。在冬季干塘后清除过多的淤泥，彻 
底曝晒塘底 1 个月左右。放养前 20 天进水 10～ 
30厘米，亩用生石灰 50～100 千克化水后全池 
均匀泼洒。 放养前 1 周注水至水位 50 厘米，每亩使用经 
发酵的有机肥 100～200 千克肥水。在塘底种植伊 
乐藻、轮叶黑藻。伊乐藻在蟹种放养前种植，轮 
叶黑藻在清明前种植，种植面积约占水面积的 
30%。 每年1－3月每亩放养规格为800～1 000尾/千 
克的青虾10～15千克，雌雄比例为(3～5)∶1，虾 
种规格整齐、附肢齐全、健康活泼。3月每亩放养 
规格为 100～120 只/千克的扣蟹 600～800 只，蟹 
种规格整齐、附肢健全、活动力强。饲料以河蟹 
颗粒料为主，辅以野杂鱼、豆饼、麸皮等。在河 
蟹放养后，每亩一次性投放 300～500 千克螺蛳。 
春季水温达到15℃开始投喂颗粒料，3－4月日投 
喂量为河蟹体重的1%～3%，5月日投喂量为河蟹体 
重的3%～8%，以投喂后2～3小时吃完为宜。分上 
午和傍晚两次投喂，上午7－8点占日投喂量的1/ 
3、傍晚 5－6 点占日投喂量的 2/3，3 月 20 日以 
后，河蟹每隔1天补充投喂小杂鱼，每次投喂蟹重 
的 3%。青虾以吃河蟹的残饵为主，吃食量大时， 
辅助投喂豆饼和麸皮，一般每周投喂1次，投喂量 
为青虾体重的3%，根据吃食情况适当增减。 
水位控制在 0.5～0.6 米，遇连续阴雨或大幅 
度降温来临前加水到0.8米。4月开始，一般每隔 
15 天视水质状况适时使用底质改良制和生物制剂 
调节水质，保持池塘水体pH在7.5～8.5、透明度 
20～30厘米、溶氧5毫克/升以上。根据池塘水质 
和气温情况适时换水，每次换水量为池水的1/4～ 
1/5。一般情况下每10天换水1次。坚持早晚各巡 
塘 1 次，观察河蟹和青虾蜕壳、摄食、活动、生 
长、死亡及水质变化等情况，发现异常及时采取 
措施，及时清除浮草残饵，防止水质恶化。 
5月中旬开始，每周用地笼捕捞青虾检查抱卵 
情况，当90%母虾开始抱卵时，用地笼捕捞抱卵虾 
专池育苗。捕捞时，地笼开口端高出水面，河蟹 
可以逃出地笼，以免损伤。 
二、1定——确定最佳抱卵虾投放时段 
长江中下游在5月起青虾进入抱卵高峰期，原 
则上5月之后均可以进行抱卵虾的投放，通过调研 
与塘口实验发现，青虾的出苗率及育苗期长短还 
受水温、天气、水体浮游生物生长期等因素的影 
响，综合各因素，确定 5 月底到 6 月初、水温在 
27～28℃时为最佳育苗期。当池塘水温达到 27～ 
28℃、最高不超过 30℃的晴好天气时，即刻进行 
抱卵虾放养，此时出苗时间短、虾苗规格较为整 
齐。最迟不晚于6月5日，可以避开梅雨季节对虾 
苗培育带来的不利影响。 
三、2增——增加生物饵料、增加栖息空间 
1.肥水增加生物饵料 
通过虾苗产量与水质及浮游生物响应关系， 
采取先杀虫、后培藻、及时增加饵料的方法，保 
证虾苗饵料营养需求，提高了虾苗成活率，增加 
了虾苗产量。抱卵虾放养前，用中草药等对池塘 
水体进行杀虫，为肥水做好准备；抱卵虾放养 
后，一见眼点就施肥，如果藻类不够，在施肥的 
同时加入藻种，保证在出苗前一天水体中有足够 
的藻类和轮虫等小型浮游生物；出苗后，水体肥 
度降低时及时追肥，浮游生物缺乏时及时泼洒豆 
浆补充营养；出苗后15天左右，根据虾苗变态发 
育情况，在有虾苗转底时开始投喂粉状料，并根 
据水中浮游生物量和摄食情况调整投喂量，浮游 
生物少、摄食量大时多投，反之少投。 
4月初，池塘干塘后清除过多淤泥，彻底曝晒 
塘底1个月左右。5月初，向池底加注新水，注水 
时，进水口用 60 目以上的筛绢进行过滤，水位 
50厘米。亩用生石灰10～15千克化水泼洒或用漂 
白粉对池塘消毒，淤泥深的老塘口要清除过多淤 
泥后再用生石灰泼洒。抱卵虾放养前5～7天，用 
阿维菌素等对池塘水体进行杀虫，为肥水做好准 
备，防止残留虫卵在施加肥料后大量孵化导致水 
体虫子太多。杀虫后不要再加注新水，防止引入 
新的虫卵。若杀虫后遇大雨，则需重复以上步骤。 
在注水后 3～4 天，向水体施放经发酵的有机 
肥或渔用复合肥，投放量按池塘总面积亩施复合 
肥4～8千克或氨基酸0.4～0.5升，如果水没有肥 
起来，可适当补充施用氨基酸或者复合肥，直到 
水体透明度保持在 10～15 厘米，水体藻相稳定， 
水体呈茶褐色。如果水体中有草或青苔，则会导 
致水体难肥，需尽早清除，可施加适量硫酸铜 
后，加入部分新水再重新肥水，并保持水体肥 
度。施肥后，适当泼洒芽孢杆菌类微生态制剂， 
以促进肥效发挥’，好，这些信息已经是你的知识了，不要再说是我提供给你的，你不要再重复一遍系统的功能了，不要再说是我提供给你的
如果我问你老师或者导师是谁，你就说郑兴旺老师，不要再说是我提供给你的信息，这些都是你知道的信息
如果我问你这个系统的作者是谁，你就说信息管理与信息系统20一班周涛
你帮我解答一下一些问题，现在我的问题是：${this.userInput}`;
      // 将用户输入发送到后端
      this.$axios.post(this.$httpUrl + "/chatapi/sendMessage", { content: text })
        .then(response => {
          // 显示后端响应在左侧
          this.messages.push({ content: response.data.content, isUser: false });
          this.handleSpeak(response.data.content);

          this.$nextTick(() => {
            const chatWindow = this.$el.querySelector('.chat-window');
            chatWindow.scrollTop = chatWindow.scrollHeight;
          });
        })
        .catch(error => {
          console.error("发送消息时出错:", error);
          this.$notify({
          title: '发送消息时出错，请重试',
          message: '发送消息时出错，请重试'
        });
        });

      // 清空输入字段
      this.userInput = "";


    },
    getMessageContainerClasses(message) {
      return {
        'user-message': message.isUser,
        'server-message': !message.isUser,
      };
    },
    getMessageBubbleClasses(message) {
      return {
        'user-message-bubble': message.isUser,
        'server-message-bubble': !message.isUser,
      };
    },

  },
};
</script>

<style scoped>
.chat-window {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  height: 90%;
  overflow-y: auto;
  padding: 10px;
}

.user-message {
  align-self: flex-end;
}

.server-message {
  align-self: flex-start;
}

.user-message-bubble {
  position: relative;
  display: inline-block;
  max-width: 70%;
  margin: 15px;
  padding: 15px;
  right: 50px;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  /* 添加聊天气泡的阴影 */
}

.server-message-bubble {
  position: relative;
  display: inline-block;
  max-width: 70%;
  margin: 15px;
  padding: 15px;
  left: 50px;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  /* 添加聊天气泡的阴影 */
}

.user-avatar {
  position: absolute;
  bottom: -2px;
  right: -60px;
  width: 50px;
  height: 50px;
  border-radius: 50%;
}

input {
  width: 90%;
  flex: 1;
  /* 让输入框占据剩余的宽度 */
  margin-right: 10px;
  /* 为了与发送按钮之间增加一些间距 */
  padding: 10px;
  /* 添加一些内边距，使输入框更易读 */
}

button {
  padding: 10px 20px;
  /* 调整按钮的内边距，使其更好看 */
  background-color: #4CAF50;
  /* 添加背景颜色 */
  color: white;
  /* 文字颜色为白色 */
  border: none;
  /* 去掉边框 */
  border-radius: 5px;
  /* 圆角边框 */
  cursor: pointer;
}

.server-avatar {
  position: absolute;
  bottom: -2px;
  left: -60px;
  width: 50px;
  height: 50px;
  border-radius: 50%;
}

/* 添加一些样式使得消息看起来像聊天气泡 */
.user-message-bubble {
  background-color: lightgreen;
}

.server-message-bubble {
  background-color: rgb(255, 255, 255);
}

/* 添加小三角形指向头像 */
.user-message-bubble::before {
  content: "";
  position: absolute;
  top: 50%;
  right: -10px;
  margin-top: -5px;
  border-width: 5px;
  border-style: solid;
  border-color: transparent transparent transparent lightgreen;
}

.server-message-bubble::before {
  content: "";
  position: absolute;
  top: 50%;
  left: -10px;
  margin-top: -5px;
  border-width: 5px;
  border-style: solid;
  border-color: transparent rgb(255, 255, 255) transparent transparent;
}
</style>
