package com.health.knowledge.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.health.knowledge.entity.Category;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface CategoryMapper extends BaseMapper<Category> {
}
