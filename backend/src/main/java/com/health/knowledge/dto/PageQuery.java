package com.health.knowledge.dto;

import lombok.Data;

@Data
public class PageQuery {
    private Integer page = 1;
    private Integer size = 10;
    private Long categoryId;
    private String keyword;
}
