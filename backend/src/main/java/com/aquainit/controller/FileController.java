package com.aquainit.controller;

import com.aquainit.common.Result;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;

@RestController
@RequestMapping("/file")
public class FileController {

    @PostMapping("/upload")
    public Result uploadFile(@RequestParam("file") MultipartFile file, @RequestParam("module") String module) {
        if (file.isEmpty()) {
            return Result.fail("File is empty");
        }

        // 定义上传文件的路径
        String uploadPath = "D:\\ztAqua\\public";  // 指定保存路径

        // 根据模块创建文件夹
        File moduleFolder = new File(uploadPath + File.separator + module);
        if (!moduleFolder.exists()) {
            moduleFolder.mkdirs();
        }

        // 获取文件名
        String fileName = file.getOriginalFilename();
        String filePath = moduleFolder.getAbsolutePath() + File.separator + fileName;

        try {
            // 保存文件
            file.transferTo(new File(filePath));
            return Result.suc("File uploaded successfully");
        } catch (IOException e) {
            e.printStackTrace();
            return Result.fail("File upload failed");
        }
    }
}
