<template>
    <div class="device-summary">
        <div class="summary-row" v-for="(device, index) in devices" :key="index">
            <div class="device-info">
                <span class="device-details">{{ device.name }}: {{ device.count }}</span>
            </div>
        </div>
        <div class="summary-row">
            <div class="device-info2">
                <span class="device-details">在线: {{ onlineCount }}</span>
            </div>
            <div class="device-info2">
                <span class="device-details">离线: {{ offlineCount }}</span>
            </div>
            <div class="device-info2">
                <span class="device-details">异常: {{ abnormalCount }}</span>
            </div>
        </div>
    </div>
</template>
  
<script>
export default {
    data() {
        return {
            devices: [
                { name: '水温传感器', count: 15 },
                { name: 'ph传感器', count: 10 },
                { name: '溶解氧传感器', count: 8 },
                { name: '浊度传感器', count: 12 },
                { name: '增氧泵', count: 5 },
                { name: '远程投料机', count: 7 },
                { name: '增氧机', count: 3 },
                { name: '远程热泵', count: 9 },
                { name: '远程灯光', count: 6 },
                { name: '视频监控', count: 4 },
            ],
            onlineCount: 20,
            offlineCount: 5,
            abnormalCount: 2,
        };
    },
};
</script>
  
<style scoped>
.device-summary {
    border-radius: 10px;
    margin-top: 10px;
    padding-top: 10px;
    background: linear-gradient(0deg, #2b6378, #002c41);
    border: 1px solid #3498db;
    display: flex;
    flex-wrap: wrap;
}

.summary-row {
    font-size: 10px;
    display: flex;
    justify-content: space-around;
    margin-bottom: 10px;
}

.device-info {
    width: 120px;
    height: 40px;
    border: 1px solid #3498db;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(52, 152, 219, 0.5);
    color: white;
    margin-left: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.device-info2 {
    color: white;
    margin-left: 30px;
}

.device-details {
    font-size: 14px;
    font-weight: bold;
    text-align: center;
}
</style>
  