package com.oa.service;

import com.oa.entity.Course;

import java.util.List;

public interface CourseService {
    List<Course> getCourseList(String keyword);
    Course getCourseById(Long id);
    void addCourse(Course course);
    void updateCourse(Course course);
    void deleteCourse(Long id);
}
