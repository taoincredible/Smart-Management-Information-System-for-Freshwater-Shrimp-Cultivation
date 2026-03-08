<template>
  <div>
    <section class="main">
      <div class="logo text-center">
        <h1 style="color: white; position:relative;top:110px">
          智慧青虾养殖信息管理系统
        </h1>
      </div>
      <div class="content-w3ls text-center">
        <el-form ref="loginForm" :model="loginForm" label-width="0" :rules="rules">
          <el-form-item v-if="renderFormItem">
            <div style="height:50px"></div>
          </el-form-item>
          <el-form-item v-if="renderFormItem">
            <!--图片展示-->
            <video ref="video" width="300" height="376" autoplay class="mt20 round-video"></video>
            <!--canvas截取流-->
            <canvas ref="canvas" width="300" height="300" v-if="isImg"></canvas>
            <p v-if="isImg" style="color: aliceblue;">人脸相似度为：{{ (acc * 100).toFixed(2) }}%</p>

          </el-form-item>

          <el-form-item prop="username">
            <el-input v-show="isFlag" v-model="loginForm.username" placeholder="用户名" required
              autocomplete="off"></el-input>
          </el-form-item>
          <el-form-item prop="password">
            <el-input v-show="isFlag" v-model="loginForm.password" type="password" placeholder="密码" autocomplete="off"
              show-password @keyup.enter.native="confirm"></el-input>
          </el-form-item>
          <el-form-item>
            <el-button class="custom-button" v-show="isFlag" type="primary" @click="confirm">登录</el-button>
            <!-- //:disabled="confirm_disabled" -->
          </el-form-item>
          <el-form-item class="login-bottom">
          </el-form-item>
          <el-form-item>
            <!-- 刷脸验证按钮 -->
            <el-button v-if="isCameraFlag" type="primary" @click="callCamera" style="color: white;">刷脸验证</el-button>
            <!-- 关闭摄像头按钮 -->
            <el-button class="twobutton" v-else type="primary" @click="closeCamera" style="color: white;">退出</el-button>
          </el-form-item>
        </el-form>
      </div>
      <div class="copyright">

      </div>
    </section>
  </div>
</template>

<script>
import { mapState, mapMutations } from 'vuex';

export default {
  data() {
    return {
      warningArray: [],
      warningArray1: [],
      renderFormItem: false, // 控制是否渲染表单项的变量
      isCameraFlag: true,
      confirm_disabled: false,
      isImg: false,
      userid: '',
      base64: "",
      acc: "",
      email: '',
      username: '',
      password: '',
      farmid: '',
      companyname: '',
      str1: "",
      imgurl: '',
      isFlag: true,
      loginForm: {
        username: '',
        password: ''
      },
      rules: {
        username: [{
          required: true, message: '请输入账号', trigger: 'blur'//trigger: 'blur'表示在失去焦点时触发验证。
        }],
        password: [{
          required: true, message: '请输入密码', trigger: 'blur'
        }]
      }
    };
  },
  methods: {
    updatecount(id) {
        this.$axios.post(this.$httpUrl + '/alarmcounts/execute-stored-procedure', {
            alarm_id: id
        }).then(res => {
            // 处理成功响应
            console.log(res.data);
        }).catch(error => {
            // 处理错误
            console.error('Error updating count:', error);
        });
    },
    setmessage(){
      this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
                  pageSize: 999,
                  pageNum: 1,
                  searchKeyword: ""
                }).then(res => res.data).then(res => {

                  const message = res.total;
                  this.$store.commit('updatemessage', message);
               
                });
    },
    takelevel1(data) {
      // 获取当前时间
      const currentDateTime = new Date();

      // 格式化为后端所需的字符串格式（假设后端需要的格式为 'YYYY-MM-DD'）
      const formattedDateTime = `${currentDateTime.getFullYear()}-${(currentDateTime.getMonth() + 1).toString().padStart(2, '0')}-${currentDateTime.getDate().toString().padStart(2, '0')}`;
      var curUserString = sessionStorage.getItem("CurUser");
      var company = sessionStorage.getItem("Company");
      // 将 JSON 字符串转换为对象
      var curUser = JSON.parse(curUserString);
      var company = JSON.parse(company);
      console.log('777777777777', this.warningArray1);
      data.forEach(item => {
        this.warningArray = []
        if (item.stockquantity <= item.minstocklevel) {
          // 检查是否已经存在相同名称的警告
          const existingWarningIndex = this.warningArray1.findIndex(warning => warning.warningname === item.feedingname);

          console.log('66666666666666666', existingWarningIndex);
          // 如果存在相同名称的警告，不进行保存
          if (existingWarningIndex !== -1) {
            console.log('警告已存在，不保存');
            return;
          }

          // 否则保存新的警告
          this.warningArray.push({
            warningname: item.feedingname,
            stockquantity: item.stockquantity,
            alertlevel: item.minstocklevel,
            warningtime: formattedDateTime,
            companyname: company.companyname,
            farmid: company.farmid,
            email: curUser.email,
            warningtype: '饲料不足'
          });
          this.warningArray1.push({
            warningname: item.feedingname,
            stockquantity: item.stockquantity,
            alertlevel: item.minstocklevel,
            warningtime: formattedDateTime,
            companyname: company.companyname,
            farmid: company.farmid,
            email: curUser.email,
            warningtype: '饲料不足'
          });
          console.log('9998888888888888', this.warningArray1)
          this.$axios.post(this.$httpUrl + '/warningtable/saveall', this.warningArray)
            .then(res => res.data)
            .then(res => {
              console.log('7777777777', res);
              if (res.code == 200) {
                this.warningArray = []
                this.$message({
                  message: '预警保存成功!',
                  type: 'success'
                })
             this.setmessage();
             this.updatecount('A2')
              } else {
                this.$message({
                  message: '预警保存失败!',
                  type: 'error'
                })
              }
            })


        }
      });

    },
    check1() {
      this.$axios.post(this.$httpUrl + '/warningtable/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: "",
      }).then(res => res.data).then(res => {
        console.log('444444444444', res.data)
        this.warningArray1 = res.data;

      });
    },
    warning1() {
      this.$axios.post(this.$httpUrl + '/feedstock/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: '',
      }).then(res => res.data).then(res => {

        this.takelevel1(res.data);

      })
    },
    ...mapMutations(['updateImageUrl']),
    callCamera() {
      this.renderFormItem = true;
      this.isImg = true;
      this.isCameraFlag = false;
      this.isFlag = false;
      this.isCamera = false;

      // H5调用电脑摄像头API
      navigator.mediaDevices
        .getUserMedia({
          audio: true, //开启音频
          video: true, //开启视频
        })
        .then((success) => {
          var videoTracks = success.getVideoTracks();
          this.$refs["video"].srcObject = success;
          this.isCameraFlag = false;
          // 实时拍照效果
          this.$refs["video"].play();
        })
        .catch((error) => {
          console.error("摄像头开启失败，请检查摄像头是否可用！");
          this.isCameraFlag = true;
        });

    },
    // 关闭摄像头
    closeCamera() {
      this.isImg = false;
      this.isCameraFlag = true;
      this.isFlag = true;
      this.renderFormItem = false;
      if (!this.$refs["video"].srcObject) return;
      let stream = this.$refs["video"].srcObject;
      let tracks = stream.getTracks();
      tracks.forEach((track) => {
        track.stop();
      });
      this.$refs["video"].srcObject = null;
    },
    takelevel(data) {
      // 获取当前时间
      const currentDateTime = new Date();

      // 格式化为后端所需的字符串格式（假设后端需要的格式为 'YYYY-MM-DD'）
      const formattedDateTime = `${currentDateTime.getFullYear()}-${(currentDateTime.getMonth() + 1).toString().padStart(2, '0')}-${currentDateTime.getDate().toString().padStart(2, '0')}`;

      data.forEach(item => {
        if (item.stockquantity <= item.minstocklevel) {
          this.warningArray.push({
            warningname: item.drugname,
            stockquantity: item.stockquantity,
            alertlevel: item.minstocklevel,
            warningtime: formattedDateTime,
            companyname: this.companyname,
            farmid: this.farmid,
            email: this.email,
            warningtype: '药品不足'
          });
        }
      });
      console.log('9998888888888888', this.warningArray)
      this.$axios.post(this.$httpUrl + '/warningtable/saveall', this.warningArray).then(res => res.data).then(res => {
        console.log(res);
        if (res.code == 200) {
          this.$message({
            message: '预警保存成功!',
            type: 'success'
          })
          this.setmessage();
          this.updatecount('A1')
        } else {
          this.$message({
            message: '预警保存失败!',
            type: 'error'
          })
        }
      })

    },
    // 拍照
    async photograph() {
      let ctx = this.$refs["canvas"].getContext("2d");
      ctx.drawImage(this.$refs["video"], 0, 0, 300, 225);
      let imgBase64 = this.$refs["canvas"].toDataURL("image/jpeg", 0.7);
      let str = imgBase64.replace("data:image/jpeg;base64,", "");
      this.base64 = str;

      this.$axios.post(this.$httpUrl + '/user/listPage', {
        pageSize: 999,
        pageNum: 1,
        // 搜索参数
        searchKeyword: this.loginForm.username,
      }).then(res => res.data).then(res => {
        console.log('000', res.data[0]);
        this.imgurl = res.data[0].photourl;
        this.username = res.data[0].username,
          this.password = res.data[0].password
      })
      this.$axios.post(this.$httpUrl + '/camer/img', {
        base64Img: this.base64,
        imgurl: this.imgurl
      })
        .then(res => {

          this.acc = res.data.acc;
          if (this.acc > 0.8) {
            // 发送 POST 请求到后端
            this.$axios.post(this.$httpUrl + '/user/login', {
              username: this.username,
              password: this.password
            })
              .then(res => res.data)
              .then(res => {
                console.log(res);
                if (res.code === 200) {
                  console.log('55555555', res.data.user)


                  // 存储菜单数据到 Vuex
                  this.$store.commit('setMenuData', res.data.menu);

                  sessionStorage.setItem("CurUser", JSON.stringify(res.data.user));
                  this.warning();
                  this.warning1();


                  this.closeCamera();
                  const newImageUrl = this.imgurl;
                  // 调用 mutation 更新图片地址
                  this.$store.commit('updateImageUrl', newImageUrl);
                  this.$message.success('人脸验证成功');
                  this.userid = res.data.user.userid;
                  this.email = res.data.user.email;
                  if (res.data.user.rolename === '0') {
                    console.log('666666666')
                    this.$router.replace('/base');
                  } else {
                    console.log('777777777')
                    this.$store.commit('setCity', res.data.user.city);
                    this.$router.replace('/index');
                  }


                } else {
                  // 判断错误类型并显示相应的提示
                  if (res.data === 1) {
                    this.$message.error('密码错误，请重试！');
                  } else if (res.data === 2) {
                    this.$message.error('账号不存在，请注册!');
                  } else {
                    this.$message.error('登录失败');
                  }
                }
              })
              .catch(error => {
                console.error('登录请求失败', error);
                this.$message.error('登录失败，请重试！');
              });



          }
        })
        .catch(error => {
          console.error('请求失败', error);
        });
    },
    searchcompany() {
      this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: this.userid,
      }).then(res => res.data).then(res => {
        console.log('5201314', res.data[0])
        this.farmid = res.data[0].farmid;
        this.companyname = res.data[0].companyname;
        const company = {};
        company.farmid = this.farmid;
        company.companyname = this.companyname;
        sessionStorage.setItem("Company", JSON.stringify(company));
        console.log(this.companyname)
      })
    },
    warning() {
      this.$axios.post(this.$httpUrl + '/drugstock/listPage', {
        pageSize: 888,
        pageNum: 1,
        // 搜索参数
        searchKeyword: '',
      }).then(res => res.data).then(res => {

        this.takelevel(res.data);

      })
    },
    ...mapMutations(['setMenuData']),
    confirm() {
      this.confirm_disabled = true;
      console.log('用户名:', this.loginForm.username);
      console.log('密码:', this.loginForm.password);

      this.$refs.loginForm.validate((valid) => {
        if (valid) {
          // 发送 POST 请求到后端
          this.$axios.post(this.$httpUrl + '/user/login', this.loginForm)
            .then(res => res.data)
            .then(res => {
              console.log(res);
              if (res.code === 200) {
                console.log('data:' + JSON.stringify(res.data.user))
                this.userid = res.data.user.userid;
                this.email = res.data.user.email;
                console.log(JSON.stringify(res.data.menu))
                // 存储菜单数据到 Vuex
                this.$store.commit('setMenuData', res.data.menu);

                sessionStorage.setItem("CurUser", JSON.stringify(res.data.user));
                this.warning();
                this.warning1();


                const newImageUrl = res.data.user.photourl;

                // 调用 mutation 更新图片地址
                this.$store.commit('updateImageUrl', newImageUrl);
                this.$message.success('登录成功');
                if (res.data.user.rolename === '0') {
                  console.log('666666666')
                  this.$router.replace('/base');
                } else {
                  console.log('777777777')
                  this.$store.commit('setCity', res.data.user.city);
                  this.$router.replace('/index');
                }

              } else {
                // 判断错误类型并显示相应的提示
                if (res.data === 1) {
                  this.$message.error('密码错误，请重试！');
                } else if (res.data === 2) {
                  this.$message.error('账号不存在，请注册!');
                } else {
                  this.$message.error('登录失败');
                }
              }
            })
            .catch(error => {
              console.error('登录请求失败', error);
              this.$message.error('登录失败，请重试！');
            });
        } else {
          console.log('submit error');
        }
      });
    }

  },
  computed: {
    ...mapState(['menuData']),
  },
  // mounted() {
  //   console.log(this.$store); // 确保输出不是 undefined
  // },
  created() {
    this.searchcompany();
    console.log(this.$store.state);
    this.$store.commit('setdlstate',0);
  },
  // 循环控制器
  mounted() {
    this.check1();
    // this.timer = setInterval(this.photograph, 1000);
    this.timer = setInterval(() => {
      // 要执行的函数
      // console.log(this.isImg)
      if (this.isImg) {
        this.photograph();
      }
    }, 1000);
  },
};
</script>

<style scoped>
/* wrapper */
.wrapper {
  width: 100%;
  padding-right: 15px;
  padding-left: 15px;
  margin-right: auto;
  margin-left: auto;
}

body {
  font-family: 'Noto Sans JP', sans-serif;
}

.main {
  background-image: url("../../assets/img/bj.png");
  background-size: cover;
  -webkit-background-size: cover;
  -moz-background-size: cover;
  -o-background-size: cover;
  -ms-background-size: cover;
  min-height: 100vh;
  padding: 0;
  position: relative;
  z-index: 1;
  justify-content: center;
  display: grid;
  align-items: center;
  margin: 0;
}

.main:before {
  position: absolute;
  content: '';
  top: 0;
  left: 0;
  bottom: 0;
  right: 0;
  background: rgba(0, 0, 0, 0.6);
  z-index: -1;
}

.text-center {
  text-align: center;
}

/*/////////////// FORM STYLES ////////////////////*/
.wthree-field {
  margin-bottom: 14px;
}

.wthree-field input {
  padding: 14px 30px;
  font-size: 16px;
  color: #999;
  letter-spacing: 0.5px;
  border: 1px solid #e1e1e1;
  background: #fff;
  box-sizing: border-box;
  font-family: 'Noto Sans JP', sans-serif;
  width: 100%;
  border-radius: 35px;
  -webkit-border-radius: 35px;
  -moz-border-radius: 35px;
  -ms-border-radius: 35px;
  -o-border-radius: 35px;
}

::-webkit-input-placeholder {
  /* Edge */
  color: #999;
}

:-ms-input-placeholder {
  /* Internet Explorer 10-11 */
  color: #999;
}

::placeholder {
  color: #999;
}

.wthree-field button.btn {
  background: #EA4C89;
  border: none;
  color: #fff;
  padding: 14px 14px;
  text-transform: uppercase;
  font-family: 'Noto Sans JP', sans-serif;
  font-size: 16px;
  width: 100%;
  letter-spacing: 1px;
  outline: none;
  cursor: pointer;
  transition: 0.5s all;
  -webkit-transition: 0.5s all;
  -moz-transition: 0.5s all;
  -o-transition: 0.5s all;
  -ms-transition: 0.5s all;
  border-radius: 35px;
  -webkit-border-radius: 35px;
  -moz-border-radius: 35px;
  -ms-border-radius: 35px;
  -o-border-radius: 35px;
}

.wthree-field button.btn:hover {
  background: #de3d7b;
}

.twobutton {
  position: relative;
  top: -80px;
}

.login-bottom {
  margin-top: 3em;
}

.custom-button {
  width: 290px;
  /* 设置按钮宽度为200像素 */
}

.login-bottom a {
  font-size: 16px;
  color: #fff;
  font-weight: normal;
  letter-spacing: 1px;
  padding: 0 5px;
  text-transform: capitalize;
}

/* -- Responsive code -- */
@media screen and (max-width: 768px) {
  .logo h1 a {
    font-size: 30px;
  }
}

@media screen and (max-width: 415px) {
  .logo {
    margin-bottom: 10px;
  }

  .content-w3ls {
    padding: 2em 2em;
  }
}

@media screen and (max-width: 384px) {
  .content-w3ls {
    padding: 1em 1em;
    margin: 1em auto;
  }
}
</style>
