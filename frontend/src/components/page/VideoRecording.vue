<template>
    <div>
        <div v-if="!loading">
            <video ref="video" style="width: 200px; height: 200px;" autoplay></video>
            <button @click="startRecording" :disabled="recording">开始录制</button>
            <button @click="stopRecording" :disabled="!recording">结束录制</button>
        </div>
        <div v-else>
            正在加载摄像头...
        </div>
    </div>
</template>
  
<script>
export default {
    data() {
        return {
            mediaRecorder: null,
            recordedChunks: [],
            recording: false,
            loading: true,
        };
    },
    methods: {
        async startRecording() {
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
                this.recording = true;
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
    beforeDestroy() {
        if (this.mediaRecorder) {
            this.mediaRecorder.stop();
        }
    },
    mounted() {
        // 隐藏加载状态，显示摄像头区域
        this.loading = false;
    },
};
</script>
  
<style scoped>
/* Add your component styles here */
</style>
  