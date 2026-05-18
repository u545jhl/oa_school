package com.oa.service.impl;

import com.oa.entity.Student;
import com.oa.mapper.StudentMapper;
import com.oa.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class StudentServiceImpl implements StudentService {
    
    @Autowired
    private StudentMapper studentMapper;
    
    @Override
    public List<Student> getStudentList(String keyword, String grade) {
        if (keyword == null || keyword.isEmpty()) {
            return studentMapper.selectAll();
        }
        return studentMapper.selectByKeyword(keyword, grade);
    }
    
    @Override
    public Student getStudentById(Long id) {
        return studentMapper.selectById(id);
    }
    
    @Override
    public void addStudent(Student student) {
        if (student.getStatus() == null) {
            student.setStatus(1);
        }
        studentMapper.insert(student);
    }
    
    @Override
    public void updateStudent(Student student) {
        studentMapper.update(student);
    }
    
    @Override
    public void deleteStudent(Long id) {
        studentMapper.deleteById(id);
    }
}
