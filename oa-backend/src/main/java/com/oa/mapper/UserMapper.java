package com.oa.mapper;

import com.oa.entity.User;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface UserMapper {
    @Select("SELECT * FROM user WHERE username = #{username}")
    User findByUsername(@Param("username") String username);
    
    @Select("SELECT * FROM user ORDER BY create_time DESC")
    List<User> list();
    
    @Select("SELECT * FROM user WHERE id = #{id}")
    User getById(Long id);
    
    @Insert("INSERT INTO user(username, password, real_name, phone, email, status) VALUES(#{username}, #{password}, #{realName}, #{phone}, #{email}, #{status})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(User user);
    
    @Update("UPDATE user SET username=#{username}, real_name=#{realName}, phone=#{phone}, email=#{email}, status=#{status} WHERE id=#{id}")
    int update(User user);
    
    @Delete("DELETE FROM user WHERE id = #{id}")
    int delete(Long id);
}
