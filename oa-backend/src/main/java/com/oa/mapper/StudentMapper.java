package com.oa.mapper;

import com.oa.entity.Student;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface StudentMapper {
    List<Student> selectAll();
    List<Student> selectByKeyword(@Param("keyword") String keyword, @Param("grade") String grade);
    Student selectById(Long id);
    void insert(Student student);
    void update(Student student);
    void deleteById(Long id);
}
