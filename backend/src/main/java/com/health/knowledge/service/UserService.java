package com.health.knowledge.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.health.knowledge.dto.LoginDTO;
import com.health.knowledge.dto.RegisterDTO;
import com.health.knowledge.entity.User;

import java.util.Map;

public interface UserService extends IService<User> {
    Map<String, Object> login(LoginDTO dto);
    void register(RegisterDTO dto);
    User getUserById(Long id);
}
