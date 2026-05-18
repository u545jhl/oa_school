package com.oa.service;

import com.oa.entity.Score;

import java.util.List;

public interface ScoreService {
    List<Score> getScoreList(String keyword);
    Score getScoreById(Long id);
    void addScore(Score score);
    void updateScore(Score score);
    void deleteScore(Long id);
}
