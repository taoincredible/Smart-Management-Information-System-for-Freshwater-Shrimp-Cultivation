<template>
    <div>
      <el-header>
        <h1>EmailJS Demo</h1>
     
      </el-header>
      <el-form ref="form" class="form" :model="formData" label-width="80px" @submit.native.prevent="sendEmail">
        <el-form-item label="收件人" prop="to">
          <el-input v-model="formData.to" name="to" placeholder="收件人"></el-input>
        </el-form-item>
        <el-form-item label="你的名字" prop="name">
          <el-input v-model="formData.name" name="name" placeholder="你的名字"></el-input>
        </el-form-item>
        <el-form-item label="主题" prop="topic">
          <el-input v-model="formData.topic" name="topic" placeholder="主题"></el-input>
        </el-form-item>
        <el-form-item label="你的消息" prop="message">
          <el-input v-model="formData.message" type="textarea" name="message" placeholder="你的消息"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" native-type="submit">发送</el-button>
        </el-form-item>
      </el-form>
    </div>
  </template>
  
  <script>
  import emailjs from 'emailjs-com';
  
  export default {
    data() {
      return {
        formData: {
          to: '',
          name: '',
          topic: '',
          message: ''
        }
      };
    },
    methods: {
      sendEmail() {
        emailjs.sendForm('service_bfkx16a', 'template_ll8rxhw', this.$refs.form.$el, 'KHZ7uKkZtjBj1XBfV')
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
      }
    }
  };
  </script>
  
  <style>
  .form__input {
    display: block;
    width: 300px;
    margin: 10px 0;
  }
  
  .form__input--textarea {
    height: 150px;
  }
  </style>
  