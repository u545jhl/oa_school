package com.oa.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Course {
    private Long id;
    private String courseName;
    private Long teacherId;
    private String teacherName;
    private String grade;
    private String className;
    private Double credit;
    private String schedule;
    private String classroom;
    private Integer status;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
