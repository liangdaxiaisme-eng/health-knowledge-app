package com.health.knowledge;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.health.knowledge.repository")
public class HealthKnowledgeApplication {
    public static void main(String[] args) {
        SpringApplication.run(HealthKnowledgeApplication.class, args);
    }
}
