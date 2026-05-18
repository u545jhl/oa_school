package com.oa.mapper;

import com.oa.entity.Teacher;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TeacherMapper {
    List<Teacher> selectAll();
    List<Teacher> selectByKeyword(@Param("keyword") String keyword, @Param("department") String department);
    Teacher selectById(Long id);
    void insert(Teacher teacher);
    void update(Teacher teacher);
    void deleteById(Long id);
}
