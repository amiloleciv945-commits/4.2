package top.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import top.entity.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper extends BaseMapper<User> {
}
