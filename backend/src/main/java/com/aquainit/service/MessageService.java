package com.aquainit.service;

import com.aquainit.dto.MessageEntity;

public interface MessageService {
    MessageEntity processMessage(String userMessage);
}