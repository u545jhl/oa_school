package com.oa.controller;

import com.oa.entity.Course;
import com.oa.service.CourseService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/course")
public class CourseController {
    
    @Autowired
    private CourseService courseService;
    
    @GetMapping("/list")
    public Result<List<Course>> getCourseList(
            @RequestParam(required = false) String keyword) {
        List<Course> list = courseService.getCourseList(keyword);
        return Result.success(list);
    }
    
    @PostMapping("/add")
    public Result<String> addCourse(@RequestBody Course course) {
        courseService.addCourse(course);
        return Result.success("添加成功");
    }
    
    @PostMapping("/update")
    public Result<String> updateCourse(@RequestBody Course course) {
        courseService.updateCourse(course);
        return Result.success("更新成功");
    }
    
    @GetMapping("/delete/{id}")
    public Result<String> deleteCourse(@PathVariable Long id) {
        courseService.deleteCourse(id);
        return Result.success("删除成功");
    }
}
