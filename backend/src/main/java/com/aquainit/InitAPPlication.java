package com.aquainit;

import io.github.asleepyfish.annotation.EnableChatGPT;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.aquainit.mapper")

public class InitAPPlication {
    public static void main(String[] args) {
        SpringApplication.run(InitAPPlication.class, args);
    }
}
