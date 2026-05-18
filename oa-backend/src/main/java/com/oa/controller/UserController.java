package com.oa.controller;

import com.oa.dto.LoginDTO;
import com.oa.entity.User;
import com.oa.service.UserService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/user")
public class UserController {

    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public Result<User> login(@RequestBody LoginDTO loginDTO) {
        User user = userService.login(loginDTO.getUsername(), loginDTO.getPassword());
        if (user != null) {
            user.setPassword(null);
            return Result.success(user);
        }
        return Result.error("用户名或密码错误");
    }
    
    @GetMapping("/list")
    public Result<List<User>> list() {
        return Result.success(userService.list());
    }
    
    @GetMapping("/{id}")
    public Result<User> getById(@PathVariable Long id) {
        return Result.success(userService.getById(id));
    }
    
    @PostMapping
    public Result<Void> save(@RequestBody User user) {
        int result = userService.save(user);
        if (result > 0) {
            return Result.success();
        }
        return Result.error("新增失败");
    }
    
    @PutMapping
    public Result<Void> update(@RequestBody User user) {
        userService.update(user);
        return Result.success();
    }
    
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        userService.delete(id);
        return Result.success();
    }

    @GetMapping("/test")
    public Result<String> test() {
        return Result.success("测试成功！");
    }
}
