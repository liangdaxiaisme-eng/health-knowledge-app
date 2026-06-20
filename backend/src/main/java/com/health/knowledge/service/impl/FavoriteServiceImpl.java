package com.health.knowledge.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.health.knowledge.entity.Favorite;
import com.health.knowledge.entity.Knowledge;
import com.health.knowledge.repository.FavoriteMapper;
import com.health.knowledge.repository.KnowledgeMapper;
import com.health.knowledge.service.FavoriteService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FavoriteServiceImpl extends ServiceImpl<FavoriteMapper, Favorite> implements FavoriteService {

    private final KnowledgeMapper knowledgeMapper;

    @Override
    public void addFavorite(Long userId, Long knowledgeId) {
        // 检查是否已收藏
        if (isFavorited(userId, knowledgeId)) {
            throw new RuntimeException("已收藏该知识");
        }
        Favorite favorite = new Favorite();
        favorite.setUserId(userId);
        favorite.setKnowledgeId(knowledgeId);
        save(favorite);
    }

    @Override
    public void removeFavorite(Long userId, Long knowledgeId) {
        remove(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .eq(Favorite::getKnowledgeId, knowledgeId));
    }

    @Override
    public List<Knowledge> getUserFavorites(Long userId) {
        List<Favorite> favorites = list(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .orderByDesc(Favorite::getCreatedAt));
        List<Long> knowledgeIds = favorites.stream()
                .map(Favorite::getKnowledgeId)
                .collect(Collectors.toList());
        if (knowledgeIds.isEmpty()) {
            return List.of();
        }
        return knowledgeMapper.selectBatchIds(knowledgeIds);
    }

    @Override
    public boolean isFavorited(Long userId, Long knowledgeId) {
        return count(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .eq(Favorite::getKnowledgeId, knowledgeId)) > 0;
    }
}
