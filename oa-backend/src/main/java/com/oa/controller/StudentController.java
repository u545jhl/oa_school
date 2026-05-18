package com.oa.controller;

import com.oa.entity.Student;
import com.oa.service.StudentService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/student")
public class StudentController {
    
    @Autowired
    private StudentService studentService;
    
    @GetMapping("/list")
    public Result<List<Student>> getStudentList(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String grade) {
        List<Student> list = studentService.getStudentList(keyword, grade);
        return Result.success(list);
    }
    
    @PostMapping("/add")
    public Result<String> addStudent(@RequestBody Student student) {
        studentService.addStudent(student);
        return Result.success("添加成功");
    }
    
    @PostMapping("/update")
    public Result<String> updateStudent(@RequestBody Student student) {
        studentService.updateStudent(student);
        return Result.success("更新成功");
    }
    
    @GetMapping("/delete/{id}")
    public Result<String> deleteStudent(@PathVariable Long id) {
        studentService.deleteStudent(id);
        return Result.success("删除成功");
    }
}
