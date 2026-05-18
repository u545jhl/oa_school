package com.oa.controller;

import com.oa.entity.Notice;
import com.oa.service.NoticeService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/notice")
public class NoticeController {

    @Autowired
    private NoticeService noticeService;

    @GetMapping("/list")
    public Result<List<Notice>> list() {
        return Result.success(noticeService.list());
    }
    
    @GetMapping("/{id}")
    public Result<Notice> getById(@PathVariable Long id) {
        return Result.success(noticeService.getById(id));
    }
    
    @PostMapping("/add")
    public Result<Integer> add(@RequestBody Notice notice) {
        return Result.success(noticeService.save(notice));
    }
    
    @PostMapping("/update")
    public Result<Integer> update(@RequestBody Notice notice) {
        return Result.success(noticeService.update(notice));
    }
    
    @GetMapping("/delete/{id}")
    public Result<Integer> delete(@PathVariable Long id) {
        return Result.success(noticeService.delete(id));
    }
}
