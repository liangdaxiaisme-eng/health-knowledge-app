package com.health.knowledge.controller;

import com.health.knowledge.util.Result;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
public class IndexController {

    @GetMapping("/")
    public Result<Map<String, Object>> index() {
        Map<String, Object> info = new HashMap<>();
        info.put("name", "全民健康医疗知识科普工具 - 后端服务");
        info.put("version", "1.0.0");
        info.put("status", "running");
        info.put("api", "/api/**");
        return Result.success(info);
    }
}
