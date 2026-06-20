package com.health.knowledge.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.health.knowledge.dto.KnowledgeDTO;
import com.health.knowledge.dto.PageQuery;
import com.health.knowledge.entity.Knowledge;
import com.baomidou.mybatisplus.core.metadata.IPage;

public interface KnowledgeService extends IService<Knowledge> {
    IPage<Knowledge> getPublishedList(PageQuery query);
    Knowledge getDetail(Long id);
    void publishKnowledge(KnowledgeDTO dto, Long publisherId);
    void updateKnowledge(KnowledgeDTO dto);
    void auditKnowledge(Long id, Integer status);
}
