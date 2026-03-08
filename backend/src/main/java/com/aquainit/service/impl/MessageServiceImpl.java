package com.aquainit.service.impl;

import com.aquainit.dto.MessageEntity;
import com.aquainit.service.MessageService;
import cn.hutool.http.HttpResponse;
import cn.hutool.http.HttpUtil;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class MessageServiceImpl implements MessageService {

    @Override
    public MessageEntity processMessage(String userMessage) {
        // 在这里实现你的业务逻辑，例如调用ChatGPT或其他处理

        // 调用 ChatGPT API
        String chatGPTResponse = invokeChatGPT(userMessage);

        // 解析 ChatGPT 的响应
        String assistantResponse = parseChatGPTResponse(chatGPTResponse);

        // 创建消息实体
        MessageEntity messageEntity = new MessageEntity();
        messageEntity.setContent(assistantResponse);

        return messageEntity;
    }

    private String invokeChatGPT(String userMessage) {
        // 创建包含用户消息的 JSON 数组
        JSONArray messagesArray = new JSONArray();
        JSONObject userMessageJson = new JSONObject();
        userMessageJson.put("role", "user");
        userMessageJson.put("content", userMessage);
        messagesArray.add(userMessageJson);

        JSONObject json = new JSONObject();
        json.put("messages", messagesArray);
        json.put("model", "gpt-3.5-turbo");
        json.put("temperature", 0.9);

        // 设置请求头
        Map<String, String> headers = new HashMap<>();
        headers.put("Content-Type", "application/json");
        headers.put("Authorization", "Bearer sk-HIUcj9YkDEaSNdSv02474f399e8142C6A1D30b9880FeC6B4");



        // 发送 HTTP 请求
        HttpResponse response = HttpUtil.createPost("https://api.bianxieai.com/v1/chat/completions")
//                .setHttpProxy("127.0.0.1",10809)
                .headerMap(headers, false)
                .body(json.toJSONString())
                .timeout(10 * 60 * 1000)
                .execute();

        // 处理响应
        if (response.isOk()) {
            return response.body();
        } else {
            throw new RuntimeException("ChatGPT request failed. Status code: " + response.getStatus());
        }
    }

    private String parseChatGPTResponse(String chatGPTResponse) {
        // 这里根据 ChatGPT 的响应结构解析出 assistant 的回复
        // 此处的实现需要根据实际响应进行调整

        JSONObject responseObject = JSONObject.parseObject(chatGPTResponse);
        JSONArray choicesArray = responseObject.getJSONArray("choices");
        if (choicesArray != null && choicesArray.size() > 0) {
            JSONObject choice = choicesArray.getJSONObject(0);
            JSONObject message = choice.getJSONObject("message");
            if (message != null) {
                return message.getString("content");
            }
        }

        throw new RuntimeException("Failed to parse ChatGPT response.");
    }
}
