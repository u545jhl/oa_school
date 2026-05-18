package com.oa.service.impl;

import com.oa.entity.Score;
import com.oa.mapper.ScoreMapper;
import com.oa.service.ScoreService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ScoreServiceImpl implements ScoreService {
    
    @Autowired
    private ScoreMapper scoreMapper;
    
    @Override
    public List<Score> getScoreList(String keyword) {
        if (keyword == null || keyword.isEmpty()) {
            return scoreMapper.selectAll();
        }
        return scoreMapper.selectByKeyword(keyword);
    }
    
    @Override
    public Score getScoreById(Long id) {
        return scoreMapper.selectById(id);
    }
    
    @Override
    public void addScore(Score score) {
        scoreMapper.insert(score);
    }
    
    @Override
    public void updateScore(Score score) {
        scoreMapper.update(score);
    }
    
    @Override
    public void deleteScore(Long id) {
        scoreMapper.deleteById(id);
    }
}
