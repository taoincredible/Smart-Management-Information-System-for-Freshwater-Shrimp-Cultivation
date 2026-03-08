<template>
  <div class="personal-center">
    <div class="left-panel">
      <div class="avatar-container">
        <el-col :span="15">
          <!-- 根据 currentUser.photourl 的值显示图片或上传组件 -->
          <img v-if="currentUser.photourl" :src="require(`../../../public/EQ/${currentUser.photourl}`)"
            style="position:relative;top:20px;width:150px;height:150px; border-radius: 40%;" alt="">
          <el-upload v-else :action="uploadAction" accept="image/jpeg,image/jpg,image/png" multiple
            list-type="picture-card" :file-list="fileImgList" :on-preview="onPreview" :on-success="handleSuccess"
            :on-remove="handleRemove">
            <i class="el-icon-plus"></i>
          </el-upload>
          <!-- 预览图片的弹窗 -->
          <!-- <el-dialog :visible.sync="bigImgVisible">
            <img :src="dialogImageUrl" style="width: 100%;" alt="">
          </el-dialog> -->
          <img v-if="imgshow" class="floating-image" src="../../assets/img/cha.png" style="width: 30px; height: 30px;"
            @click="deleteImage" />

        </el-col>
      </div>
      <br>
      <br>
      <div class="personal-info">
        <p><strong>用户名:</strong> {{ currentUser.username }}</p>
        <p><strong>手机号:</strong> {{ currentUser.phonenumber }}</p>
        <p><strong>用户角色:</strong>
          <span v-if="currentUser.rolename === '0'">管理员</span>
          <span v-else-if="currentUser.rolename === '1'">养殖员</span>
          <span v-else>其他</span> <!-- 如果不是0或1，则显示其他 -->
        </p>

        <p><strong>联系地址:</strong> {{ currentUser.address }}</p>
      </div>
    </div>
    <!-- 右侧表单 -->
    <div class="right-panel">
      <!-- el-card 组件 -->
      <el-card class="form-card" header="基本信息">
        <!-- el-form 组件 -->
        <el-form ref="userForm" :model="currentUser" label-width="100px" :disabled="!editMode">
          <el-row>
            <el-col :span="8">
              <el-form-item label="用户名" prop="username">
                <el-input v-model="currentUser.username"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="8">
              <el-form-item label="手机号" prop="phonenumber">
                <el-input v-model="currentUser.phonenumber"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="6">
              <el-form-item label="用户角色" prop="rolename">
                <el-input v-model="displayRole" disabled></el-input>
              </el-form-item>
            </el-col>
          </el-row>
          <el-row>
            <el-col :span="8">
              <el-form-item label="用户全名" prop="fullname">
                <el-input v-model="currentUser.fullname" ></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="10">
              <el-form-item label="邮箱" prop="email">
                <el-input v-model="currentUser.email" ></el-input>
              </el-form-item>
            </el-col>
          </el-row>
          <el-col :span="18">
            <el-form-item label="联系地址" prop="address">
              <el-input v-model="currentUser.address"></el-input>
            </el-form-item>
          </el-col>
          <el-row>
            <el-col :span="8">
              <el-form-item label="养殖基地名称" prop="companyname">
                <el-input v-model="currentUser.companyname"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="6">
              <el-form-item label="虾塘数" prop="totalponds">
                <el-input v-model="currentUser.totalponds"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="6">
              <el-form-item label="虾塘总面积" prop="totalpondarea">
                <el-input v-model="currentUser.totalpondarea"></el-input>
              </el-form-item>
            </el-col>
          </el-row>

          <el-form-item label="养殖基地简介" prop="basicinfo">
            <el-input v-model="currentUser.basicinfo" type="textarea" :rows="4"></el-input>
          </el-form-item>


        </el-form>
        <el-button type="primary" @click="toggleEditMode">{{ editMode ? '取消编辑' : '编辑' }}</el-button>

        <el-button type="primary" v-if="showflag" @click="saveChanges">保存</el-button>

      </el-card>
    </div>
  </div>
</template>

<script>
import { mapMutations } from 'vuex';
export default {
  data() {
    return {
      currentUser: {},
      editMode: false,
      uploadAction: this.$httpUrl + '/file/upload?module=EQ',
      dialogImageUrl: null,
      bigImgVisible: false,
      ImageUrl: null,
      imgshow: false,
      form1: {},
      form2: {},
      showflag: false,
      fileImgList: [],
      eqForm: {
        imageUrl: '',
      },
    };
  },
  async mounted() {
    // 从 sessionStorage 获取用户数据
    this.fetchUser()
  },
  methods: {
    ...mapMutations(['updateImageUrl']),
    async fetchUser() {
  const userData = sessionStorage.getItem("CurUser");
  if (userData) {
    // 解析用户数据
    this.currentUser = JSON.parse(userData);
    try {
      // 获取用户信息
      const userRes = await this.$axios.post(this.$httpUrl + '/user/listPage', {
        pageSize: 999,
        pageNum: 1,
        searchKeyword: this.currentUser.userid
      });
      const user = userRes.data.data[0];

      console.log('用户信息:', user);
      if (user) {
        // 如果用户信息存在，则获取对应的鱼场信息
        const fishFarmRes = await this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
          pageSize: 999,
          pageNum: 1,
          searchKeyword: user.userid
        });
        const fishFarm = fishFarmRes.data.data[0];
        console.log('鱼场信息:', fishFarm);
        if (fishFarm) {
          // 更新用户信息，合并鱼场信息
          this.currentUser = {
            ...user,
            address: fishFarm.address,
            companyname: fishFarm.companyname,
            totalponds: fishFarm.totalponds,
            totalpondarea: fishFarm.totalpondarea,
            basicinfo: fishFarm.basicinfo
          };
          console.log('更新后的用户信息:', this.currentUser);

        }
      }
      // 如果用户头像存在，则设置图片 URL
      if (this.currentUser.photourl) {
        this.ImageUrl = this.getImageUrl(this.currentUser.photourl);
        const newImageUrl = this.currentUser.photourl;

        // 调用 mutation 更新图片地址
        this.$store.commit('updateImageUrl', newImageUrl);
        console.log('用户头像 URL:', this.currentUser.photourl);
      }
    } catch (error) {
      console.error('错误:', error);
    }
  }
},
    // 发送文件名给后端
    sendFileNameToBackend(form) {
      const newImageUrl = this.currentUser.photourl;

        // 调用 mutation 更新图片地址
        this.$store.commit('updateImageUrl', newImageUrl);
      console.log('990', form)
      this.$axios.post(this.$httpUrl + '/user/mod', form).then(res => res.data).then(res => {
        console.log('地址更新成功')
      })
    },
    // 获取图片路径
    getImageUrl(fileName) {
      return '../../../public/EQ/' + fileName;
    },
    // 保存信息
    saveChanges() {
      this.showflag = false;
      this.form1.userid = this.currentUser.userid;
      this.form1.username = this.currentUser.username;
      this.form1.fullname = this.currentUser.fullname;
      this.form1.phonenumber = this.currentUser.phonenumber;
      this.form1.photourl = this.currentUser.photourl;
      this.form1.email = this.currentUser.email;

      this.form2.address = this.currentUser.address;
      this.form2.basicinfo = this.currentUser.basicinfo;
      this.form2.companyname = this.currentUser.companyname;
      this.form2.totalponds = this.currentUser.totalponds;
      this.form2.totalpondarea = this.currentUser.totalpondarea;
      this.form2.userid = this.currentUser.userid;
      console.log(this.form2)
      this.$axios.post(this.$httpUrl + '/fishfarm/update', this.form2).then(res => res.data).then(res => {
        console.log(res)
        if (res.code === 200) {
          this.$message({
            message: '虾场更新成功!',
            type: 'success'
          })
        } else {
          this.$message({
            message: '虾场更新失败!',
            type: 'error'
          })
        }

      })
      this.$axios.post(this.$httpUrl + '/user/update', this.form1).then(res => res.data).then(res => {
        console.log(res)
        if (res.code === 200) {
          this.$message({
            message: '用户更新成功!',
            type: 'success'
          })
          this.editMode = !this.editMode;
          this.showflag = this.editMode;
        } else {
          this.$message({
            message: '用户更新失败!',
            type: 'error'
          })
        }

      })

    },
    // 图片预览方法
    onPreview() {
      if (file.url) {
        this.dialogImageUrl = file.url;
        this.bigImgVisible = true;
      }
    },
    // 删除图片方法
    handleRemove(file, fileList) {
      this.fileImgList = fileList;
    },
    // 上传成功回调
    handleSuccess(response, file, fileList) {
      this.fileImgList = fileList;
      this.currentUser.photourl = this.fileImgList[0].name;
      this.sendFileNameToBackend(this.currentUser);

    },
    // 切换编辑模式
    toggleEditMode() {
      this.editMode = !this.editMode;
      this.showflag = this.editMode;
      // 如果处于编辑模式，并且用户有图片，或者非编辑模式下用户有图片，都显示图片
      // 如果处于编辑模式，并且用户没有图片，则不显示图片
      this.imgshow = this.editMode && (this.currentUser.photourl !== '');
    },

    // 删除图片
    deleteImage() {
      this.currentUser.photourl = ''; // Clearing the photo URL
      this.sendFileNameToBackend(this.currentUser); // Sending empty data to backend to delete the image reference
      this.fileImgList = []; // Clearing the file list
      this.editMode = false;
      this.showflag = false;
      this.imgshow= false;
    }
  },
  computed: {
    displayRole() {
      switch (this.currentUser.rolename) {
        case '0':
          return '管理员';
        case '1':
          return '养殖员';
        default:
          return '其他';
      }
    }
  }
};
</script>

<style scoped>
.personal-center {
  display: flex;
}

.left-panel,
.right-panel {
  width: 80%;
  padding: 20px;
}

.custom-input {
  height: 40px;
}

.floating-image {
  width: 50px;
  height: 50px;
  position: fixed;
  top: 170px;
  /* 距离顶部的距离 */
  right: 950px;
  /* 距离右侧的距离 */
  z-index: 9999;
  /* 确保按钮位于其他内容上方 */
  cursor: pointer;
  /* 鼠标悬停时显示指示器 */
}

.left-panel {
  margin-left: 80px;
  margin-top: 20px;
  width: 300px;
  height: 505px;
  background-color: white;
  box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
}

.avatar-container {
  display: flex;
  /* 使用Flex布局 */
  justify-content: center;
  /* 水平居中对齐 */
  align-items: center;
  /* 垂直居中对齐 */
  width: 400px;
  height: 150px;
  margin-bottom: 20px;
}

.personal-info {
  display: flex;
  /* 使用Flex布局 */
  flex-direction: column;
  /* 垂直布局 */
  justify-content: center;
  /* 垂直居中对齐 */
  align-items: center;
  /* 水平居中对齐 */
  text-align: center;
  /* 文字居中对齐 */
}

.avatar-container img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.personal-info p {
  position: relative;
  margin: 5px 0;
}

.form-card {
  margin-bottom: 20px;
  height: 545px;
}

.right-panel .el-form-item {
  margin-bottom: 20px;
}

.right-panel .el-button {
  width: 100px;
}
</style>
