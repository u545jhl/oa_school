package com.oa.entity;
import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
public class Leave {
    private Long id;
    private Long userId;
    private String userName;
    private Integer type;
    private LocalDate startDate;
    private LocalDate endDate;
    private Integer days;
    private String reason;
    private Integer status;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}