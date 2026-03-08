<template>
  <div class="monitoring-component">
    <!-- 上半部分 -->
    <div class="top-section">
      <!-- 左边实时监控标题 -->
      <div class="real-time-title">
        <h2>实时监控</h2>
      </div>

      <!-- 右边下拉菜单 -->
      <div class="dropdown-section">
        <el-select v-model="selectedPond" placeholder="请选择虾塘" @change="handlePondChange">
          <el-option
            v-for="pond in pondOptions"
            :key="pond.value"
            :label="pond.label"
            :value="pond.value"
          ></el-option>
        </el-select>
      </div>
    </div>

    <!-- 下半部分显示图片或摄像头 -->
    <div class="bottom-section">
      <div v-if="selectedPond === 'pond2' && isCameraEnabled">
        <!-- 摄像头录制组件 -->
        <div>
          <video ref="video" style="width:100%; height:100%;" autoplay></video>
        </div>
      </div>
      <div v-else class="imglv">
        <!-- 显示图片的组件 -->
        <el-image :src="selectedPondImage" fit="fill"></el-image>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      pondOptions: [
        { label: '虾塘1', value: 'pond1', image: require("../../assets/img/pond1.jpg") },
        { label: '虾塘2', value: 'pond2', image: require("../../assets/img/pond2.jpg") },
        { label: '虾塘3', value: 'pond3', image: require("../../assets/img/pond3.jpg") },
        { label: '虾塘4', value: 'pond4', image: require("../../assets/img/pond4.jpg") },
        // 可以根据实际情况添加更多虾塘选项
      ],
      selectedPond: 'pond1', // 选中的虾塘
      isCameraEnabled: false, // 标记是否启用摄像头
      mediaRecorder: null,
      recordedChunks: [],
      recording: false,
    };
  },
  computed: {
    selectedPondImage() {
      // 根据选中的虾塘获取对应的图片链接
      const selectedPond = this.pondOptions.find(pond => pond.value === this.selectedPond);
      return selectedPond ? selectedPond.image : '';
    },
  },
  methods: {
    handlePondChange() {
  // 切换虾塘时判断是否是虾塘2，是的话启用摄像头
  this.isCameraEnabled = this.selectedPond === 'pond2';

  // 如果摄像头已经启用，则初始化摄像头录制
  if (this.isCameraEnabled) {
    this.initCamera();
  } else {
    // 如果摄像头不启用，则停止录制
    this.stopRecording();
  }
},

    async initCamera() {
      try {
        const stream = await navigator.mediaDevices.getUserMedia({ video: true, audio: true });

        this.$refs.video.srcObject = stream;

        this.mediaRecorder = new MediaRecorder(stream);

        this.mediaRecorder.ondataavailable = (event) => {
          if (event.data.size > 0) {
            this.recordedChunks.push(event.data);
          }
        };

        this.mediaRecorder.onstop = () => {
          const recordedBlob = new Blob(this.recordedChunks, { type: 'video/webm' });
          const videoUrl = URL.createObjectURL(recordedBlob);
          console.log('Video URL:', videoUrl);

          // 可以将 videoUrl 用于播放或上传等操作
        };

        this.mediaRecorder.start();
      } catch (error) {
        console.error('Error accessing camera:', error);
      }
    },
    stopRecording() {
            console.log('MediaRecorder state before stop:', this.mediaRecorder.state);

            if (this.mediaRecorder && this.mediaRecorder.state === 'recording') {
                this.mediaRecorder.stop();
                this.recording = false;

                // 手动停止流
                const tracks = this.$refs.video.srcObject.getTracks();
                tracks.forEach(track => track.stop());
            }
        }
  },
};
</script>
<style scoped>
.monitoring-component {
  width: 100%;
}
.imglv{
  overflow: hidden;
}
.top-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0px;
  color: #72e9ff;
  font-size: 14px;
  background: linear-gradient(0deg, #2b6378, #002c41);
  border: 3px solid black;
  border-top: 1px;
  width: 100%;
  overflow: hidden;
}

.real-time-title {
  flex: 1;
  padding-left: 10px;
}

.dropdown-section {
  width: 80px;
}

.bottom-section {
  padding: 0px;
  width: 100%;
  margin-left: 0px;
  border: 3px solid black;
  height: 188px;
  border-top: 0;
  overflow: hidden;
}
</style>
