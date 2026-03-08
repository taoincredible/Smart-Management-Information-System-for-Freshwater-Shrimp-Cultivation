<template>
    <div class="container4">
        <div class="left">
           <outchart></outchart>
           <pie></pie>
        </div>
        <div class="middle">
            <mymap></mymap>
        </div>
        <div class="right">
            <website></website>
        </div> 
    </div>
</template>
  
<script>
import mymap from './mapindex.vue';
import website from './website.vue';
import outchart from './outchart.vue';
import pie from './pie.vue';
export default {
    data() {
        return {};
    },
    components: {
        mymap,
        website,
        outchart,
        pie
    },
}
</script>
  
<style scoped>
.container4 {
    display: flex;
    height: 100vh; /* 设置为100vh，填充整个视口高度 */
    position: relative; /* 确保内部元素使用相对于父容器定位 */
}

.left, .right {
    width: 250px; /* 左右块固定宽度 */
    background-color: rgba(240, 240, 240, 0.5); /* 设置透明度为50% */
    position: absolute; /* 使用绝对定位 */
    top: 0;
    bottom: 0;
}
.left{
    width: 290px; /* 左右块固定宽度 */
    background-color: rgba(240, 240, 240, 0.7); /* 设置透明度为50% */
    position: absolute; /* 使用绝对定位 */
    z-index: 9999;
    top: 0;
    bottom: 0;
}
.left {
    left: 0; /* 左边块左对齐 */
}

.right {
    right: 0; /* 右边块右对齐 */
}

.middle {
    flex-grow: 1; /* 中间块填充剩余空间 */
    background-color: #e0e0e0;
    height: 100%; /* 使中间部分撑满父容器高度 */
    position: relative; /* 确保内部元素使用相对于父容器定位 */
}
</style>
