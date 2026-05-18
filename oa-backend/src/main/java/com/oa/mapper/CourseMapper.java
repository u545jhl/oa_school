package com.oa.mapper;

import com.oa.entity.Course;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface CourseMapper {
    List<Course> selectAll();
    List<Course> selectByKeyword(@Param("keyword") String keyword);
    Course selectById(Long id);
    void insert(Course course);
    void update(Course course);
    void deleteById(Long id);
}
