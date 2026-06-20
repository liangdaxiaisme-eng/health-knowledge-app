package com.health.knowledge.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.health.knowledge.entity.Favorite;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface FavoriteMapper extends BaseMapper<Favorite> {
}
