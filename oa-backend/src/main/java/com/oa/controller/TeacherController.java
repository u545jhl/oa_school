package com.oa.controller;

import com.oa.entity.Teacher;
import com.oa.service.TeacherService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/teacher")
public class TeacherController {
    
    @Autowired
    private TeacherService teacherService;
    
    @GetMapping("/list")
    public Result<List<Teacher>> getTeacherList(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String department) {
        List<Teacher> list = teacherService.getTeacherList(keyword, department);
        return Result.success(list);
    }
    
    @PostMapping("/add")
    public Result<String> addTeacher(@RequestBody Teacher teacher) {
        teacherService.addTeacher(teacher);
        return Result.success("添加成功");
    }
    
    @PostMapping("/update")
    public Result<String> updateTeacher(@RequestBody Teacher teacher) {
        teacherService.updateTeacher(teacher);
        return Result.success("更新成功");
    }
    
    @GetMapping("/delete/{id}")
    public Result<String> deleteTeacher(@PathVariable Long id) {
        teacherService.deleteTeacher(id);
        return Result.success("删除成功");
    }
}
