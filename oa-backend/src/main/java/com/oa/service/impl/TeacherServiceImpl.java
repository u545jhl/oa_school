package com.oa.service.impl;

import com.oa.entity.Teacher;
import com.oa.mapper.TeacherMapper;
import com.oa.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TeacherServiceImpl implements TeacherService {
    
    @Autowired
    private TeacherMapper teacherMapper;
    
    @Override
    public List<Teacher> getTeacherList(String keyword, String department) {
        if (keyword == null || keyword.isEmpty()) {
            return teacherMapper.selectAll();
        }
        return teacherMapper.selectByKeyword(keyword, department);
    }
    
    @Override
    public Teacher getTeacherById(Long id) {
        return teacherMapper.selectById(id);
    }
    
    @Override
    public void addTeacher(Teacher teacher) {
        if (teacher.getStatus() == null) {
            teacher.setStatus(1);
        }
        teacherMapper.insert(teacher);
    }
    
    @Override
    public void updateTeacher(Teacher teacher) {
        teacherMapper.update(teacher);
    }
    
    @Override
    public void deleteTeacher(Long id) {
        teacherMapper.deleteById(id);
    }
}
