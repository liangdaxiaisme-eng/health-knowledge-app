package com.health.knowledge.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("emergency_phones")
public class EmergencyPhone {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String name;
    private String phone;
    private String icon;
    private Integer sortOrder;
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
}
