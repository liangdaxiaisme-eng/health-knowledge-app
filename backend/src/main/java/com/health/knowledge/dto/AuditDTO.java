package com.health.knowledge.dto;

import lombok.Data;

@Data
public class AuditDTO {
    private Long userId;
    /** 状态: 1-通过 2-拒绝 */
    private Integer status;
}
