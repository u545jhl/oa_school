package com.oa.service.impl;
import com.oa.entity.Leave;
import com.oa.mapper.LeaveMapper;
import com.oa.service.LeaveService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class LeaveServiceImpl implements LeaveService {
    @Autowired
    private LeaveMapper leaveMapper;
    
    @Override
    public List<Leave> list() {
        return leaveMapper.list();
    }
    
    @Override
    public Leave getById(Long id) {
        return leaveMapper.getById(id);
    }
    
    @Override
    public int save(Leave leave) {
        return leaveMapper.insert(leave);
    }
    
    @Override
    public int update(Leave leave) {
        return leaveMapper.update(leave);
    }
    
    @Override
    public int approve(Long id, Integer status) {
        return leaveMapper.updateStatus(id, status);
    }
    
    @Override
    public int delete(Long id) {
        return leaveMapper.delete(id);
    }
}