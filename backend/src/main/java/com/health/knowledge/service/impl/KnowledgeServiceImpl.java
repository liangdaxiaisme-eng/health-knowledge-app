package com.health.knowledge.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.health.knowledge.dto.KnowledgeDTO;
import com.health.knowledge.dto.PageQuery;
import com.health.knowledge.entity.Knowledge;
import com.health.knowledge.repository.KnowledgeMapper;
import com.health.knowledge.service.KnowledgeService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class KnowledgeServiceImpl extends ServiceImpl<KnowledgeMapper, Knowledge> implements KnowledgeService {

    private final KnowledgeMapper knowledgeMapper;

    @Override
    public IPage<Knowledge> getPublishedList(PageQuery query) {
        Page<Knowledge> page = new Page<>(query.getPage(), query.getSize());
        return knowledgeMapper.selectPublishedPage(page, query.getCategoryId(), query.getKeyword());
    }

    @Override
    public Knowledge getDetail(Long id) {
        Knowledge knowledge = getById(id);
        if (knowledge == null) {
            throw new RuntimeException("知识不存在");
        }
        // 增加浏览量
        knowledge.setViewCount(knowledge.getViewCount() + 1);
        updateById(knowledge);
        return knowledge;
    }

    @Override
    public void publishKnowledge(KnowledgeDTO dto, Long publisherId) {
        Knowledge knowledge = new Knowledge();
        knowledge.setTitle(dto.getTitle());
        knowledge.setSummary(dto.getSummary());
        knowledge.setContent(dto.getContent());
        knowledge.setCoverImage(dto.getCoverImage());
        knowledge.setCategoryId(dto.getCategoryId());
        knowledge.setPublisherId(publisherId);
        knowledge.setStatus(0); // 待审核
        knowledge.setViewCount(0);
        save(knowledge);
    }

    @Override
    public void updateKnowledge(KnowledgeDTO dto) {
        Knowledge knowledge = getById(dto.getId());
        if (knowledge == null) {
            throw new RuntimeException("知识不存在");
        }
        knowledge.setTitle(dto.getTitle());
        knowledge.setSummary(dto.getSummary());
        knowledge.setContent(dto.getContent());
        knowledge.setCoverImage(dto.getCoverImage());
        knowledge.setCategoryId(dto.getCategoryId());
        knowledge.setStatus(0); // 修改后重新审核
        updateById(knowledge);
    }

    @Override
    public void auditKnowledge(Long id, Integer status) {
        Knowledge knowledge = getById(id);
        if (knowledge == null) {
            throw new RuntimeException("知识不存在");
        }
        knowledge.setStatus(status);
        updateById(knowledge);
    }
}
