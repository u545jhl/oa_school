package com.oa.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Teacher {
    private Long id;
    private String teacherId;
    private String name;
    private Integer gender;
    private String department;
    private String title;
    private String phone;
    private String email;
    private Integer status;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
