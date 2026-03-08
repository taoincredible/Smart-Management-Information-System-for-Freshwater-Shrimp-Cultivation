package com.aquainit.controller;

import com.aquainit.dto.MessageEntity;
import com.aquainit.service.MessageService;
import io.github.asleepyfish.util.OpenAiUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

// MessageController.java
@RestController
@RequestMapping("/chatapi")
public class MessageController {

    @Autowired
    private MessageService messageService;

    @PostMapping("/sendMessage")
    public ResponseEntity<MessageEntity> sendMessage(@RequestBody MessageEntity messageEntity) {

        MessageEntity response = messageService.processMessage(messageEntity.getContent());
        return ResponseEntity.ok(response);
    }

}
