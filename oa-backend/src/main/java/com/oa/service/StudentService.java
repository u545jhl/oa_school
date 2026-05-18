package com.oa.service;

import com.oa.entity.Student;

import java.util.List;

public interface StudentService {
    List<Student> getStudentList(String keyword, String grade);
    Student getStudentById(Long id);
    void addStudent(Student student);
    void updateStudent(Student student);
    void deleteStudent(Long id);
}
