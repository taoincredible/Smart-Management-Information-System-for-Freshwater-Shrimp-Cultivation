<template>
    <div>
        <div id="container6">

        </div>
        <div>
            <div id="myright">
                <div style="margin-bottom: 5px;">
                    <el-input v-model="searchKeyword" placeholder="输入要查找的内容" suffix-icon="el-icon-search"
                        style="width:200px"></el-input>
                    <el-button type="primary" @click="loadPost">查询</el-button>
                    <el-button type="success" @click="qingkong">重置</el-button>
                    <el-button size="small" type="primary" @click="add">新增</el-button>
                </div>
                <div>
                    <el-table :data="tableData" height="73vh" border style="font-size: 14px;">
                        <el-table-column prop="pondid" label="虾塘编号" width="80" align="center">
                        </el-table-column>
                        <el-table-column prop="pondname" label="虾塘名称" width="80" align="center">
                        </el-table-column>
                        <el-table-column prop="location" label="位置" width="180" align="center">
                        </el-table-column>
                        <el-table-column prop="size" label="面积(亩)" align="center">
                        </el-table-column>
                        <el-table-column prop="operate" label="操作" width="150" align="center">
                            <template slot-scope="scope">
                                <el-button size="small" type="success" @click="mod(scope.row)">编辑</el-button>
                                <el-button slot="reference" size="small" type="danger"
                                    @click="del(scope.row.pondid)">删除</el-button>
                            </template>
                        </el-table-column>
                    </el-table>
                </div>

                <el-dialog title="编辑" :visible.sync="centerDialogVisible" width="25%" :modal-append-to-body="false"
                    :close-on-click-modal="false" :modal="false" :append-to-body="false">
                    <el-form ref="form" :model="form" :rules="rules" label-width="100px">
                        <el-form-item label="虾塘编号" prop="pondid">
                            <el-col :span="10">
                                <el-input v-model="form.pondid" readonly></el-input>
                            </el-col>
                           
                        </el-form-item>
                        <el-form-item label="虾塘名称" prop="pondname">
                            <el-col :span="15">
                                <el-input v-model="form.pondname"></el-input>
                            </el-col>
                        </el-form-item>
                        <el-form-item label="位置" prop="location">
                            <el-col :span="15">
                            <el-input v-model="form.location"></el-input>
                        </el-col>
                        </el-form-item>
                        <el-form-item label="面积(亩)" prop="size">
                            <el-input-number v-model.number="form.size" controls-position="right" :step="0.5"></el-input-number>
                        </el-form-item>
                     
                    </el-form>



                    <span slot="footer" class="dialog-footer">
                        <el-button @click="centerDialogVisible = false">取 消</el-button>
                        <el-button type="primary" @click="save">确 定</el-button>
                    </span>
                </el-dialog>
                <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange" :current-page="pageNum"
                    :page-sizes="[10, 15, 20, 25]" :page-size="pageSize" layout="total, sizes, prev, pager, next, jumper"
                    :total="total">
                </el-pagination>
            </div>
        </div>

    </div>
</template>
  
<script>


export default {
    data() {
        return {
            action: '',
            total: 0,
            centerDialogVisible: false,
            searchKeyword: '',
            tableData: [],
            tableData1: [],
            map: null,
            textMarker1: null,
            textMarker2: null,
            pageSize: 10,
            pageNum: 1,
            infoWindow: null,
            position: '',
            form: {
                pondid: '',
                pondname: '',
                location: '',
                size: '',
                beizhu: '',
                // 其他字段
            },
            rules: {
                pondname: [
                    { required: true, message: '虾塘名称不能为空' },
                ],

                location: [
                    { required: true, message: '位置信息不能为空' },
                    // { type: 'number', message: '库存数量必须为数字值' }
                ],
                size: [
                    { required: true, message: '面积不能为空' },
                    // { type: 'number', message: '单价必须为数字值' }
                ],
            
            },
        };
    },
    methods: {
        qingkong(){
            this.searchKeyword=''
            this.loadPost();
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
        initMap() {
            AMapLoader.load({
                key: "b7ac52576d62ad1f67957c40dca61012", // 替换为高德地图的 Web 端开发者 Key
                version: "2.0", // 指定要加载的 JSAPI 的版本，缺省时默认为 1.4.15
                plugins: ["AMap.Scale"], // 需要使用的的插件列表，如比例尺'AMap.Scale'等
            })
                .then((AMap) => {
                    // 初始化地图
                    this.map = new AMap.Map("container6", {
                        layers: [
                            // 卫星
                            new AMap.TileLayer.Satellite(),
                            // 路网
                            new AMap.TileLayer.RoadNet(),
                        ],
                        zoom: 18, // 初始化地图级别
                        center: [120.172507, 30.543506], // 中心点坐标
                        resizeEnable: true,
                        // mapStyle: "amap://styles/dark", // 使用深色主题
                    });

                    // 监听地图点击事件
                    this.map.on('click', (e) => {
                        console.log('97897987', e.lnglat.getLng() + ',' + e.lnglat.getLat())
                        this.position = e.lnglat.getLng() + ',' + e.lnglat.getLat();

                        // 将 this.position 的值复制到剪贴板
                        navigator.clipboard.writeText(this.position).then(() => {
                            this.$message({
                                message: '位置信息已成功复制到剪贴板:' + e.lnglat.getLng() + e.lnglat.getLat(),
                                type: 'success'
                            });
                        }).catch((err) => {
                            console.error('无法复制位置信息到剪贴板: ', err);
                        });
                    });
                    console.log('545454545', this.tableData1)
                    console.log('545454545', this.tableData1[0].pondname.match(/[a-zA-Z]+/g).join(''))
                    // 假设数据存储在变量 data 中
                    for (let i = 0; i < this.tableData1.length; i++) {
                        const location = this.tableData1[i].location.split(',').map(parseFloat);
                        const markerIndex = i + 1; // 标记索引，从1开始
                        const pondname = this.tableData1[i].pondname.match(/[a-zA-Z]+/g).join('');
                        // 动态命名每个标记变量
                        this['textMarker' + markerIndex] = new AMap.Text({
                            text: pondname,
                            anchor: 'center',
                            draggable: false,
                            cursor: 'pointer',
                            angle: 0,
                            style: {
                                'padding': '.60rem 1.25rem',
                                'margin-bottom': '1rem',
                                'border-radius': '.25rem',
                                'background-color': 'white',
                                'width': '2rem',
                                'border-width': 0,
                                'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                                'text-align': 'center',
                                'font-size': '16px',
                                'color': 'blue',
                            },
                            position: location,
                        });

                        // 将文本标记添加到地图上
                        this['textMarker' + markerIndex].setMap(this.map);
                    }

                    // this.textMarker1 = new AMap.Text({
                    //     text: 'A塘',
                    //     anchor: 'center', // 设置文本标记锚点
                    //     draggable: false,
                    //     cursor: 'pointer',
                    //     angle: 0,
                    //     style: {
                    //         'padding': '.60rem 1.25rem',
                    //         'margin-bottom': '1rem',
                    //         'border-radius': '.25rem',
                    //         'background-color': 'white',
                    //         'width': '2rem',
                    //         'border-width': 0,
                    //         'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                    //         'text-align': 'center',
                    //         'font-size': '16px',
                    //         'color': 'blue',
                    //     },
                    //     position: [120.170131, 30.543659],
                    // });

                    // this.textMarker1.setMap(this.map);

                    // this.textMarker2 = new AMap.Text({
                    //     text: 'B塘',
                    //     anchor: 'center', // 设置文本标记锚点
                    //     draggable: false,
                    //     cursor: 'pointer',
                    //     angle: 0,
                    //     style: {
                    //         'padding': '.60rem 1.25rem',
                    //         'margin-bottom': '1rem',
                    //         'border-radius': '.25rem',
                    //         'background-color': 'white',
                    //         'width': '2rem',
                    //         'border-width': 0,
                    //         'box-shadow': '0 2px 6px 0 rgba(114, 124, 245, .5)',
                    //         'text-align': 'center',
                    //         'font-size': '16px',
                    //         'color': 'blue',
                    //     },
                    //     position: [120.170121, 30.544116],
                    // });

                    // this.textMarker2.setMap(this.map);
                    // // 监听文本标记的点击事件
                    // this.textMarker1.on('click', this.showTextMarkerInfo);
                })
                .catch((e) => {
                    console.log(e);
                });
        },

        showTextMarkerInfo() {

        },
        add() {

        },
        loadPost() {
            console.log('9999' + this.searchKeyword)
            this.$axios.post(this.$httpUrl + '/pondmg/listPage', {
                pageSize: this.pageSize,
                pageNum: this.pageNum,
                // 搜索参数
                searchKeyword: this.searchKeyword,


            }).then(res => res.data).then(res => {

                this.tableData = res.data;
                this.totalCount = res.total;
                this.total = res.total;

            })
        },
        loadPost2() {

            this.$axios.post(this.$httpUrl + '/pondmg/listPage', {
                pageSize: 88,
                pageNum: 1,
                // 搜索参数
                searchKeyword: ""


            }).then(res => res.data).then(res => {
                console.log('888888888888', res);
                this.tableData1 = res.data;
                this.initMap();

            })
        },
        generateRecordId() {
            const date = new Date();
            const year = date.getFullYear();
            const month = String(date.getMonth() + 1).padStart(2, '0');
            const day = String(date.getDate()).padStart(2, '0');

            const today = `${year}${month}${day}`;
            const existingIds = this.tableData1
                .filter(record => record.pondid.startsWith('pond'))
                .map(record => parseInt(record.pondid.slice(-2)));

            let number = 1;
            if (existingIds.length > 0) {
                number = Math.max(...existingIds) + 1;
            }

            // 生成记录ID
            this.form.pondid = `pond${String(number).padStart(2, '0')}`;
        },
        add() {
            //清空表单
            this.action = 'add';
            console.log(this.action)
            this.form={
                pondid: '',
                pondname: '',
                location: '',
                size: '',
                beizhu: '',
                // 其他字段
            }
            this.generateRecordId()

            this.centerDialogVisible = true;






        },
        async save() {
            this.$refs.form.validate((valid) => {
                if (valid) {
                    if (this.action === 'update') {

                        this.doMod();
                    } else {

                        this.doSave();
                    }
                } else {
                    console.log('submit error')
                }
            });
        },
        doMod() {
            console.log(5);
            this.$axios.post(this.$httpUrl + '/pondmg/update', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {

                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.centerDialogVisible = false;
                    this.loadPost()
                    this.loadPost2()
                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
            })
        },
        doSave() {
            console.log(this.form);
            this.$axios.post(this.$httpUrl + '/pondmg/save', this.form).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {

                    this.$message({
                        message: '保存成功!',
                        type: 'success'
                    })
                    this.centerDialogVisible = false;
                    this.loadPost2()
                    this.loadPost()
                } else {
                    this.$message({
                        message: '保存失败!',
                        type: 'error'
                    })
                }
            })
        },
        mod(row) {
            console.log(row)
            this.action = 'update';
            this.form.pondid = row.pondid;
            this.form.pondname = row.pondname;
            this.form.location = row.location;
            this.form.size = row.size;
            this.form.beizhu = row.beizhu;


            this.centerDialogVisible = true;
        },
        del(id) {

            this.$axios.delete(this.$httpUrl + '/pondmg/del?id=' + id).then(res => res.data).then(res => {
                console.log(res);
                if (res.code == 200) {
                    this.$message({
                        message: '删除成功!',
                        type: 'success'
                    })

                    this.loadPost()
                    this.loadPost2()
                } else {
                    this.$message({
                        message: '删除失败!',
                        type: 'error'
                    })
                }
            })

        },
    },
    beforeMount() {
        // this.loadGet();
        this.loadPost2();
        this.loadPost();

    },
    mounted() {

    },
    created() {

    }
};
</script>
  
<style scoped>
#container6 {
    position: absolute;
    width: 100%;
    height: 100%;
    margin: 0;
    font-family: "微软雅黑";
    z-index: 1;
    /* 设置较小的 z-index 值 */
}

#myright {
    position: absolute;
    right: 20px;
    top: 50px;
    z-index: 99998;
    width: 50%;
    overflow: hidden;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.5);
    /* 添加阴影效果 */
    border-radius: 2%;
    /* 将边框变为圆形 */
    background-color: white;


}
</style>
  