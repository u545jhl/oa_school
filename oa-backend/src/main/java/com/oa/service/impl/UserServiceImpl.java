package com.oa.service.impl;

import com.oa.entity.User;
import com.oa.mapper.UserMapper;
import com.oa.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public User login(String username, String password) {
        User user = userMapper.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }
    
    @Override
    public List<User> list() {
        return userMapper.list();
    }
    
    @Override
    public User getById(Long id) {
        return userMapper.getById(id);
    }
    
    @Override
    public int save(User user) {
        return userMapper.insert(user);
    }
    
    @Override
    public int update(User user) {
        return userMapper.update(user);
    }
    
    @Override
    public int delete(Long id) {
        return userMapper.delete(id);
    }
}
