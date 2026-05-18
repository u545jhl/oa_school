package com.oa.mapper;
import com.oa.entity.Leave;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface LeaveMapper {
    @Select("SELECT * FROM `leave` ORDER BY create_time DESC")
    List<Leave> list();
    
    @Select("SELECT * FROM `leave` WHERE id = #{id}")
    Leave getById(Long id);
    
    @Insert("INSERT INTO `leave`(user_id, user_name, type, start_date, end_date, days, reason, status) VALUES(#{userId}, #{userName}, #{type}, #{startDate}, #{endDate}, #{days}, #{reason}, #{status})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Leave leave);
    
    @Update("UPDATE `leave` SET user_id=#{userId}, user_name=#{userName}, type=#{type}, start_date=#{startDate}, end_date=#{endDate}, days=#{days}, reason=#{reason}, status=#{status} WHERE id=#{id}")
    int update(Leave leave);
    
    @Update("UPDATE `leave` SET status=#{status} WHERE id=#{id}")
    int updateStatus(Long id, Integer status);
    
    @Delete("DELETE FROM `leave` WHERE id = #{id}")
    int delete(Long id);
}