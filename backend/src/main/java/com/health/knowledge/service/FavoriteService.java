package com.health.knowledge.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.health.knowledge.entity.Favorite;
import com.health.knowledge.entity.Knowledge;
import java.util.List;

public interface FavoriteService extends IService<Favorite> {
    void addFavorite(Long userId, Long knowledgeId);
    void removeFavorite(Long userId, Long knowledgeId);
    List<Knowledge> getUserFavorites(Long userId);
    boolean isFavorited(Long userId, Long knowledgeId);
}
