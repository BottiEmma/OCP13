package com.poc.p13.controller;

import com.poc.p13.dto.ChatMessage;
import com.poc.p13.model.Message;
import com.poc.p13.model.User;
import com.poc.p13.repository.MessageRepository;
import com.poc.p13.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;

import java.sql.Timestamp;
import java.time.Instant;

@Controller
public class ChatController {
    @Autowired
    private MessageRepository messageRepository;

    @Autowired
    private UserRepository userRepository;

    @MessageMapping("/send")
    @SendTo("/topic/messages")
    public ChatMessage handleMessage(ChatMessage message) {
        User user = userRepository.findById(message.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));

        Message m = new Message();
        m.setContent(message.getContent());
        m.setSender(message.getSender());
        m.setTimestamp(Timestamp.from(Instant.now()));
        m.setUser(user);

        messageRepository.save(m);
        return message;
    }
}
