package com.oa.service;

import com.oa.entity.Teacher;

import java.util.List;

public interface TeacherService {
    List<Teacher> getTeacherList(String keyword, String department);
    Teacher getTeacherById(Long id);
    void addTeacher(Teacher teacher);
    void updateTeacher(Teacher teacher);
    void deleteTeacher(Long id);
}
