package com.oa.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Score {
    private Long id;
    private Long studentId;
    private String studentName;
    private Long courseId;
    private String courseName;
    private Double score;
    private String remark;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
