package com.oa.mapper;

import com.oa.entity.Score;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface ScoreMapper {
    List<Score> selectAll();
    List<Score> selectByKeyword(@Param("keyword") String keyword);
    Score selectById(Long id);
    void insert(Score score);
    void update(Score score);
    void deleteById(Long id);
}
