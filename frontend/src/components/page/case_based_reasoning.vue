<template>
  <div>
    <el-table :data="pdfList" style="width: 100%; font-size:14px">
      <el-table-column label="序号" prop="index" align="center" width="100">
      </el-table-column>
      <el-table-column label="文件名称" prop="fileName" align="center"></el-table-column>
      <el-table-column label="编号" prop="fileNumber" align="center"></el-table-column>
      <el-table-column label="操作" align="center" width="200">
        <template slot-scope="{ row }">
          <el-button type="primary" size="mini" @click="previewPDF(row)">预览</el-button>
          <el-button type="success" size="mini" @click="downloadPDF(row)">下载</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script>
export default {
  data() {
    return {
      pdfList: [
        {index:1, fileName: '青虾养殖技术规范', fileNumber: 'file1', routePath: '/file1' },
        { index:2,fileName: '“太湖2号”青虾绿色高效养殖技术', fileNumber: 'file2', routePath: '/file2' },
        { index:3,fileName: '青虾“太湖2号”“112”育苗技术及管理模式', fileNumber: 'file3', routePath: '/file3' },
        { index:4,fileName: '青虾池塘大规格生态养殖技术', fileNumber: 'file4', routePath: '/file4' },
        { index:5,fileName: '虾塘消毒指南', fileNumber: 'file2', routePath: '/file2' },
        { index:6,fileName: '青虾投喂注意事项', fileNumber: 'file3', routePath: '/file3' },
        { index:7,fileName: '青虾病虫害防治要点', fileNumber: 'file4', routePath: '/file4' },
        { index:8,fileName: '智慧渔业与青虾养殖', fileNumber: 'file2', routePath: '/file2' },
        { index:9,fileName: '药品使用注意事项', fileNumber: 'file3', routePath: '/file3' },
        { index:10,fileName: '智慧虾稻养殖技术', fileNumber: 'file4', routePath: '/file4' }
        // Add more items as needed
      ],
    };
  },
  methods: {
    previewPDF(row) {
      // 点击预览按钮时进行路由跳转
      this.$router.push(row.routePath);
    },
    downloadPDF(row) {
      // 实现下载逻辑
      console.log('Download PDF:', row.fileName);
    },
  },
};
</script>

<style scoped>
/* Add custom styles if needed */
</style>
