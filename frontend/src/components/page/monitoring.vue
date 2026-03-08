<template>
    <div style="height: 100%;width:100%">

        <ul class="record-list">
            <li v-for="record in tableData" :key="record.id" class="record-item">
                <div class="record-content">
                    <div class="record-info">
                        <span class="record-property">{{ record.warningtype }} - {{ formatDate(record.warningtime) }}</span>
                        <div class="record-details">
                            <div class="record-row">
                                <span class="record-property">报警名称：</span>{{ record.warningname }}<br>
                                <span class="record-property">库存数量：</span>{{ record.stockquantity }}<br>
                                <span class="record-property">警戒值：</span>{{ record.alertlevel }}<br>
                            </div>
                            <div class="record-row">
                                <span class="record-property">养殖户id：</span>{{ record.farmid }}<br>
                                <span class="record-property">养殖户名称：</span>{{ record.companyname }}<br>
                                <span class="record-property">邮箱：</span>{{ record.email }}<br>
                            </div>
                        </div>
                    </div>
                    <div class="record-buttons">
                        <el-popconfirm title="确定删除吗？" @confirm="del(record.id)">
                            <el-button slot="reference" size="mini" type="danger">删除</el-button>
                        </el-popconfirm>

                        <el-popconfirm title="确定通知养殖户吗？" @confirm="sendNotification(record)">
                            <el-button  slot="reference" size="mini" type="primary" >通知</el-button>
                        </el-popconfirm>
                      
                    </div>
                </div>
            </li>
        </ul>

    </div>
</template>
  
<script>

export default {
    data() {
        return {
            action: '',
            tableData: [],
            totalCount: '',
            searchKeyword: '',
            formData: {
                to: '',
                name: '',
                topic: '',
                message: ''
            }
        }
    },
    components: {

    },
    computed: {


    },
    mounted() {

    },
    watch: {

    },
    methods: {
        sendEmail() {
    const form = document.createElement('form');
    form.style.display = 'none';
    form.setAttribute('action', this.action); // 设置 action 属性
    form.setAttribute('method', 'post'); // 设置 method 属性
    document.body.appendChild(form);

    // 添加隐藏表单字段
    const fields = [
        { name: 'to', value: this.formData.to },
        { name: 'name', value: this.formData.name },
        { name: 'topic', value: this.formData.topic },
        { name: 'message', value: this.formData.message }
    ];

    fields.forEach(field => {
        const input = document.createElement('input');
        input.setAttribute('type', 'hidden');
        input.setAttribute('name', field.name);
        input.setAttribute('value', field.value);
        form.appendChild(input);
    });

    // 发送邮件
    emailjs.sendForm('service_bfkx16a', 'template_ll8rxhw', form, 'KHZ7uKkZtjBj1XBfV')
        .then(
            result => {
                console.log(result.text);
                this.$message.success('发送成功！');
            },
            error => {
                console.log(error.text);
                this.$message.error('发送失败！');
            }
        );

    // 清理表单
    document.body.removeChild(form);
},



        sendNotification(record) {
            // 发送通知的逻辑，使用给定的邮箱地址
            console.log('9999', record)
            this.formData.to = record.email;
            this.formData.name = '智慧青虾养殖信息管理系统';
            this.formData.topic = record.warningtype;
            this.formData.message = record.warningname+' ' +record.warningtype+' ' +'库存数量：'+record.stockquantity; // 将报警
            this.sendEmail()
        },
        formatDate(dateTimeString) {
            const date = new Date(dateTimeString);
            return `${date.getFullYear()}-${date.getMonth() + 1}-${date.getDate()} ${date.getHours()}:${date.getMinutes()}:${date.getSeconds()}`;
            // 根据实际需要格式化日期时间，这里只是一个示例
        },
        resetForm() {
            this.$refs.form.resetFields();
        },
        handleSizeChange(val) {//页码的更换
            this.pageSize = val;
            this.loadPost();
            console.log('每页条' + val);
        },
        handleCurrentChange(val) {
            console.log('当前页:' + val);
            this.pageNum = val;

            this.loadPost();
        },


        del(id) {

            this.$axios.delete(this.$httpUrl + '/warningtable/del?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '删除成功!',
                        type: 'success'
                    })

                    this.loadPost()

                } else {
                    this.$message({
                        message: '删除失败!',
                        type: 'error'
                    })
                }
            })

        },

        loadPost() {
            this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.searchKeyword,


            }).then(res => res.data).then(res => {
                console.log(res);
                this.tableData = res.data;
            })
        }
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost();
    }

}
</script>


<style scoped>
.record-list {
    list-style: none;
    padding: 0;
}

.record-item {
    background-color: #37474F;
    color: #FFFFFF;
    margin-bottom: 10px;
    padding: 10px;
    border-radius: 5px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.record-content {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
}

.record-info {
    flex: 1;
    margin-right: 20px;
    /* Add some spacing between record info and buttons */
}

.record-details {
    display: flex;
    justify-content: space-between;
}

.record-row {
    flex: 1;
}

.record-property {
    font-weight: bold;
}
</style>
  