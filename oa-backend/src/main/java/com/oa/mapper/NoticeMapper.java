package com.oa.mapper;

import com.oa.entity.Notice;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface NoticeMapper {
    @Select("SELECT * FROM notice ORDER BY create_time DESC")
    List<Notice> list();
    
    @Select("SELECT * FROM notice WHERE id = #{id}")
    Notice getById(Long id);
    
    @Insert("INSERT INTO notice(title, content, type, status) VALUES(#{title}, #{content}, #{type}, #{status})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Notice notice);
    
    @Update("UPDATE notice SET title=#{title}, content=#{content}, type=#{type}, status=#{status} WHERE id=#{id}")
    int update(Notice notice);
    
    @Delete("DELETE FROM notice WHERE id = #{id}")
    int delete(Long id);
}
