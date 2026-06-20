package com.health.knowledge.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("users")
public class User {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String username;
    private String password;
    private String nickname;
    private String avatar;
    /** 角色: 0-普通用户 1-专业人员 2-管理员 */
    private Integer role;
    /** 用户选择的身份 */
    private String identity;
    /** 状态: 0-待审核 1-已通过 2-已拒绝 */
    private Integer status;
    private String phone;
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
}
