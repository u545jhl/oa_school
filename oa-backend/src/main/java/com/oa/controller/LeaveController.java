package com.oa.controller;
import com.oa.entity.Leave;
import com.oa.service.LeaveService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/leave")
public class LeaveController {
    @Autowired
    private LeaveService leaveService;
    
    @GetMapping("/list")
    public Result<List<Leave>> list() {
        return Result.success(leaveService.list());
    }
    
    @GetMapping("/{id}")
    public Result<Leave> getById(@PathVariable Long id) {
        return Result.success(leaveService.getById(id));
    }
    
    @PostMapping
    public Result<Void> save(@RequestBody Leave leave) {
        leaveService.save(leave);
        return Result.success();
    }
    
    @PutMapping
    public Result<Void> update(@RequestBody Leave leave) {
        leaveService.update(leave);
        return Result.success();
    }
    
    @PutMapping("/{id}/approve")
    public Result<Void> approve(@PathVariable Long id, @RequestParam Integer status) {
        leaveService.approve(id, status);
        return Result.success();
    }
    
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        leaveService.delete(id);
        return Result.success();
    }
}