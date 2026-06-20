package com.health.knowledge.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.health.knowledge.entity.Category;
import java.util.List;

public interface CategoryService extends IService<Category> {
    List<Category> getAllCategories();
}
