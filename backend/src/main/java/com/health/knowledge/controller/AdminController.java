package com.health.knowledge.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.health.knowledge.dto.AuditDTO;
import com.health.knowledge.dto.PageQuery;
import com.health.knowledge.entity.User;
import com.health.knowledge.service.UserService;
import com.health.knowledge.util.Result;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
public class AdminController {

    private final UserService userService;

    /**
     * 查询待审核的专业人员列表
     */
    @GetMapping("/users/pending")
    public Result<IPage<User>> getPendingUsers(PageQuery query) {
        IPage<User> page = userService.page(
                new Page<>(query.getPage(), query.getSize()),
                new LambdaQueryWrapper<User>()
                        .eq(User::getRole, 1)
                        .eq(User::getStatus, 0)
                        .orderByDesc(User::getCreatedAt));
        // 清除密码
        page.getRecords().forEach(u -> u.setPassword(null));
        return Result.success(page);
    }

    /**
     * 审核专业人员注册
     */
    @PutMapping("/users/audit")
    public Result<Void> auditUser(@RequestBody AuditDTO dto) {
        try {
            User user = userService.getById(dto.getUserId());
            if (user == null) {
                return Result.error("用户不存在");
            }
            user.setStatus(dto.getStatus());
            userService.updateById(user);
            return Result.success();
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询所有用户列表
     */
    @GetMapping("/users")
    public Result<IPage<User>> getAllUsers(PageQuery query) {
        IPage<User> page = userService.page(
                new Page<>(query.getPage(), query.getSize()),
                new LambdaQueryWrapper<User>()
                        .orderByDesc(User::getCreatedAt));
        page.getRecords().forEach(u -> u.setPassword(null));
        return Result.success(page);
    }

    /**
     * 禁用/启用用户
     */
    @PutMapping("/users/{id}/status")
    public Result<Void> updateUserStatus(@PathVariable Long id,
                                          @RequestParam Integer status) {
        User user = userService.getById(id);
        if (user == null) {
            return Result.error("用户不存在");
        }
        user.setStatus(status);
        userService.updateById(user);
        return Result.success();
    }
}
