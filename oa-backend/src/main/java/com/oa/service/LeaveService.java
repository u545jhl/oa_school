package com.oa.service;
import com.oa.entity.Leave;
import java.util.List;

public interface LeaveService {
    List<Leave> list();
    Leave getById(Long id);
    int save(Leave leave);
    int update(Leave leave);
    int approve(Long id, Integer status);
    int delete(Long id);
}