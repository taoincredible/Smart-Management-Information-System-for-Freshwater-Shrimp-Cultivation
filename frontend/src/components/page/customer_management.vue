<template>
	<el-upload
	  class="upload-demo"
	  action="/your/upload/api"
	  :show-file-list="false"
	  :on-success="handleSuccess"
	  :before-upload="beforeUpload"
	>
	  <el-button size="medium" type="primary">上传PDF文件</el-button>
	</el-upload>
  </template>
  
  <script>
  export default {
	methods: {
	  handleSuccess(response, file, fileList) {
		// 上传成功的回调函数
		console.log(response, file, fileList);
		// 在这里你可以处理上传成功后的逻辑
	  },
	  beforeUpload(file) {
		// 在上传前的钩子函数，可以在这里添加一些判断逻辑
		// 返回 false 可以阻止上传
		const isPDF = file.type === 'application/pdf';
		if (!isPDF) {
		  this.$message.error('只能上传 PDF 文件！');
		}
		return isPDF;
	  },
	},
  };
  </script>
  
  <style scoped>
  /* 可以添加一些样式进行美化 */
  .upload-demo {
	margin-top: 20px;
  }
  </style>
  