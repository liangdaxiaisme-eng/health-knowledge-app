package com.health.knowledge.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.health.knowledge.dto.KnowledgeDTO;
import com.health.knowledge.dto.PageQuery;
import com.health.knowledge.entity.Knowledge;
import com.health.knowledge.service.KnowledgeService;
import com.health.knowledge.util.Result;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/knowledge")
@RequiredArgsConstructor
public class KnowledgeController {

    private final KnowledgeService knowledgeService;

    /**
     * 分页查询已发布的知识列表（公开接口）
     */
    @GetMapping("/published")
    public Result<IPage<Knowledge>> getPublishedList(PageQuery query) {
        return Result.success(knowledgeService.getPublishedList(query));
    }

    /**
     * 获取知识详情（公开接口）
     */
    @GetMapping("/published/{id}")
    public Result<Knowledge> getDetail(@PathVariable Long id) {
        try {
            return Result.success(knowledgeService.getDetail(id));
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 发布知识（专业人员）
     */
    @PostMapping("/publish")
    public Result<Void> publish(@Valid @RequestBody KnowledgeDTO dto,
                                 @RequestAttribute("userId") Long userId) {
        try {
            knowledgeService.publishKnowledge(dto, userId);
            return Result.success();
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 修改知识（专业人员）
     */
    @PutMapping("/update")
    public Result<Void> update(@Valid @RequestBody KnowledgeDTO dto) {
        try {
            knowledgeService.updateKnowledge(dto);
            return Result.success();
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 审核知识（管理员）
     */
    @PutMapping("/audit/{id}")
    public Result<Void> audit(@PathVariable Long id,
                               @RequestParam Integer status) {
        try {
            knowledgeService.auditKnowledge(id, status);
            return Result.success();
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询待审核知识列表（管理员）
     */
    @GetMapping("/pending")
    public Result<IPage<Knowledge>> getPendingList(PageQuery query) {
        IPage<Knowledge> page = knowledgeService.page(
                new com.baomidou.mybatisplus.extension.plugins.pagination.Page<>(query.getPage(), query.getSize()),
                new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<Knowledge>()
                        .eq(Knowledge::getStatus, 0)
                        .orderByDesc(Knowledge::getCreatedAt));
        return Result.success(page);
    }

    /**
     * 查询专业人员自己发布的知识
     */
    @GetMapping("/mine")
    public Result<IPage<Knowledge>> getMyKnowledge(PageQuery query,
                                                    @RequestAttribute("userId") Long userId) {
        IPage<Knowledge> page = knowledgeService.page(
                new com.baomidou.mybatisplus.extension.plugins.pagination.Page<>(query.getPage(), query.getSize()),
                new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<Knowledge>()
                        .eq(Knowledge::getPublisherId, userId)
                        .orderByDesc(Knowledge::getCreatedAt));
        return Result.success(page);
    }
}
