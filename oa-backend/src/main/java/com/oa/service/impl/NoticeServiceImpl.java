package com.oa.service.impl;

import com.oa.entity.Notice;
import com.oa.mapper.NoticeMapper;
import com.oa.service.NoticeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class NoticeServiceImpl implements NoticeService {

    @Autowired
    private NoticeMapper noticeMapper;

    @Override
    public List<Notice> list() {
        return noticeMapper.list();
    }
    
    @Override
    public Notice getById(Long id) {
        return noticeMapper.getById(id);
    }
    
    @Override
    public int save(Notice notice) {
        return noticeMapper.insert(notice);
    }
    
    @Override
    public int update(Notice notice) {
        return noticeMapper.update(notice);
    }
    
    @Override
    public int delete(Long id) {
        return noticeMapper.delete(id);
    }
}
