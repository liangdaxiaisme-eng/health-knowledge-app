package com.health.knowledge.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.health.knowledge.entity.Knowledge;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface KnowledgeMapper extends BaseMapper<Knowledge> {

    @Select("<script>" +
            "SELECT k.*, c.name as category_name, u.nickname as publisher_name " +
            "FROM knowledge k " +
            "LEFT JOIN categories c ON k.category_id = c.id " +
            "LEFT JOIN users u ON k.publisher_id = u.id " +
            "WHERE k.status = 1 " +
            "<if test='categoryId != null'> AND k.category_id = #{categoryId} </if> " +
            "<if test='keyword != null and keyword != \"\"'> AND (k.title LIKE CONCAT('%',#{keyword},'%') OR k.summary LIKE CONCAT('%',#{keyword},'%')) </if> " +
            "ORDER BY k.created_at DESC" +
            "</script>")
    IPage<Knowledge> selectPublishedPage(Page<Knowledge> page,
                                          @Param("categoryId") Long categoryId,
                                          @Param("keyword") String keyword);
}
