package com.aquainit.controller;

import com.aquainit.dto.Msg;
import com.aquainit.service.impl.ArcSoft;
import com.arcsoft.face.FaceEngine;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import sun.misc.BASE64Decoder;

import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Map;


@RestController
@RequestMapping("/camer")
public class Camer {

    @Autowired
    ArcSoft arcSoft;
    FaceEngine faceEngine = arcSoft.faceEngine();

    @Autowired
    Msg msg;


    @CrossOrigin
    @ResponseBody
    @PostMapping("/img")
    public Msg img(@RequestBody Map<String, String> requestData){
        String base64Img = requestData.get("base64Img");
        String imgurl = requestData.get("imgurl");
        String imgPath = "D:\\ztAqua\\public\\EQ\\" + imgurl;
        System.out.println(base64Img);
        String base64 = base64Img.replace("%2F", "/");
        BASE64Decoder decoder = new BASE64Decoder();
        byte[] data = new byte[0];
        try {
            data = decoder.decodeBuffer(base64);
        } catch (IOException e) {
            e.printStackTrace();
        }
        for(int i =0 ; i < data.length ;i++) {
            if(data[i] < 0) {
                data[i] += 256;
            }
        }
        //写入保存成jpeg文件
        FileOutputStream fos = null;
        try {
            fos = new FileOutputStream("D:\\ztAqua\\src\\assets\\img\\test2.jpeg");
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        }
        try {
            fos.write(data);
            fos.flush();
            fos.close();
        } catch (IOException e) {
            e.printStackTrace();

        }

//        test 照片为你本机存储的对比照片
        float v = arcSoft.faceRecognition("D:\\ztAqua\\src\\assets\\img\\test2.jpeg", imgPath,faceEngine);
        System.out.println("相似度为" + v);
        if (v==0){
            msg.setCode(400);
            msg.setMsg("请放入正确的人脸");
            msg.setAcc(0);
        }else {
            msg.setCode(200);
            msg.setMsg("识别正确");
            msg.setAcc(v);
        }
        return msg;
    }

}
