<!--1.从element-ui中复制组件代码-->
<!--2.el-table为整个table控件，属性:data 就是v-bind绑定的数据对象，来自于data返回的tableData对象； el-table-column为里面的每一列-->
<!--3.el-table-column中的type属性代表这列的属性，若是selection，则说明此列是选择框-->
<!--4.el-table-column中的prop,用于绑定循环时数据对象所赋的值，lable用于显示此列的头信息-->
<!--5.el-table-column中的prop原理：数据对象会把数据给所有的含有el-table-column的标签，每个标签会根据自己标签中含有的prop值，去数据
      对象中取对应的值，比如：某个标签中prop的值为name，这个标签就把数据对象中的name对应的数据取出来赋值给自己显示-->
        <!--ref为一个元素或者子组件的引用，组件中定义的所有ref都会放在当前组件的$refs属性中-->
<template>
  <div>
    <el-table class="project_tabel" ref="multipleTable" :data="tableData" style="width: 100%"
      @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55">
      </el-table-column>
      <el-table-column prop="name" label="项目名称" width="120">
      </el-table-column>
      <el-table-column prop="leader" label="项目负责人" width="120">
      </el-table-column>
      <el-table-column prop="app_name" label="应用名称" show-overflow-tooltip>
      </el-table-column>
    </el-table>
    <div style="margin-top: 20px">
      <el-button @click="toggleSelection()">Clear selection</el-button>
    </div>
  </div>
</template>
       
<script>
export default {
  name: "projects",
  data() {
    return {
      projects_head: ["项目名称", "项目负责人", "应用名称"],
      tableData: [
        { name: "项目1111", leader: "蒋宇菲", app_name: "app" },
        { name: "项目2222", leader: "蒋宇菲", app_name: "222" },
        { name: "项目3333", leader: "蒋宇菲", app_name: "3333" },
      ],
      // data（）中定义的都是属性，此处定义空数组，methods中的方法才可以调用修改此属性数组。
      multipleTable: []
    }
  },
  // 定义的js函数都写在methods中
  methods: {
    toggleSelection(rows) {
      if (rows) {
        rows.forEach(row => {
          this.$refs.multipleTable.toggleRowSelection(row);
        });
      } else {
        // this类似self，通过$refs.属性名 调用组件属性的数据。
        this.$refs.multipleTable.clearSelection();
      }
    },
    handleSelectionChange(val) {
      this.multipleSelection = val;
    }
  }
}
</script>
       
<style scoped>
/*此处更加el-table的class属性，调整整个el-table的样式*/
.project_tabel {
  margin: 50px 500px;
}
</style>