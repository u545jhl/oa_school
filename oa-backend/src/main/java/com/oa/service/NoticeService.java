package com.oa.service;

import com.oa.entity.Notice;
import java.util.List;

public interface NoticeService {
    List<Notice> list();
    Notice getById(Long id);
    int save(Notice notice);
    int update(Notice notice);
    int delete(Long id);
}
