package com.health.knowledge.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.health.knowledge.entity.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper extends BaseMapper<User> {
}
