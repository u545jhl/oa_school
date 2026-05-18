package com.oa.service.impl;

import com.oa.entity.Course;
import com.oa.mapper.CourseMapper;
import com.oa.service.CourseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CourseServiceImpl implements CourseService {
    
    @Autowired
    private CourseMapper courseMapper;
    
    @Override
    public List<Course> getCourseList(String keyword) {
        if (keyword == null || keyword.isEmpty()) {
            return courseMapper.selectAll();
        }
        return courseMapper.selectByKeyword(keyword);
    }
    
    @Override
    public Course getCourseById(Long id) {
        return courseMapper.selectById(id);
    }
    
    @Override
    public void addCourse(Course course) {
        if (course.getStatus() == null) {
            course.setStatus(1);
        }
        courseMapper.insert(course);
    }
    
    @Override
    public void updateCourse(Course course) {
        courseMapper.update(course);
    }
    
    @Override
    public void deleteCourse(Long id) {
        courseMapper.deleteById(id);
    }
}
