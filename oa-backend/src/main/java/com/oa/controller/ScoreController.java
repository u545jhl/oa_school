package com.oa.controller;

import com.oa.entity.Score;
import com.oa.service.ScoreService;
import com.oa.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/score")
public class ScoreController {
    
    @Autowired
    private ScoreService scoreService;
    
    @GetMapping("/list")
    public Result<List<Score>> getScoreList(
            @RequestParam(required = false) String keyword) {
        List<Score> list = scoreService.getScoreList(keyword);
        return Result.success(list);
    }
    
    @PostMapping("/add")
    public Result<String> addScore(@RequestBody Score score) {
        scoreService.addScore(score);
        return Result.success("录入成功");
    }
    
    @PostMapping("/update")
    public Result<String> updateScore(@RequestBody Score score) {
        scoreService.updateScore(score);
        return Result.success("更新成功");
    }
    
    @GetMapping("/delete/{id}")
    public Result<String> deleteScore(@PathVariable Long id) {
        scoreService.deleteScore(id);
        return Result.success("删除成功");
    }
}
