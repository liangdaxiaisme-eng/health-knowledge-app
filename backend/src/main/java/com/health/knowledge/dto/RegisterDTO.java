package com.health.knowledge.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class RegisterDTO {
    @NotBlank(message = "用户名不能为空")
    private String username;
    @NotBlank(message = "密码不能为空")
    private String password;
    private String nickname;
    /** 角色: 0-普通用户 1-专业人员 */
    private Integer role;
    /** 用户选择的身份，如餐饮从业者、建筑工人等 */
    private String identity;
    private String phone;
}
