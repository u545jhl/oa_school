package com.oa.service;

import com.oa.entity.User;
import java.util.List;

public interface UserService {
    User login(String username, String password);
    List<User> list();
    User getById(Long id);
    int save(User user);
    int update(User user);
    int delete(Long id);
}
