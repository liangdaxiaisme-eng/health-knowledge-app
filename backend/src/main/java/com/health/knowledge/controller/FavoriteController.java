package com.health.knowledge.controller;

import com.health.knowledge.entity.Knowledge;
import com.health.knowledge.service.FavoriteService;
import com.health.knowledge.util.Result;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/favorites")
@RequiredArgsConstructor
public class FavoriteController {

    private final FavoriteService favoriteService;

    @PostMapping("/{knowledgeId}")
    public Result<Void> addFavorite(@PathVariable Long knowledgeId,
                                     @RequestAttribute("userId") Long userId) {
        try {
            favoriteService.addFavorite(userId, knowledgeId);
            return Result.success();
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    @DeleteMapping("/{knowledgeId}")
    public Result<Void> removeFavorite(@PathVariable Long knowledgeId,
                                        @RequestAttribute("userId") Long userId) {
        favoriteService.removeFavorite(userId, knowledgeId);
        return Result.success();
    }

    @GetMapping
    public Result<List<Knowledge>> getMyFavorites(@RequestAttribute("userId") Long userId) {
        return Result.success(favoriteService.getUserFavorites(userId));
    }

    @GetMapping("/check/{knowledgeId}")
    public Result<Boolean> isFavorited(@PathVariable Long knowledgeId,
                                        @RequestAttribute("userId") Long userId) {
        return Result.success(favoriteService.isFavorited(userId, knowledgeId));
    }
}
