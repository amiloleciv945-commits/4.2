package top.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import top.entity.OrderDetail;
import java.util.List;
import java.util.Map;

@Mapper
public interface OrderDetailMapper extends BaseMapper<OrderDetail> {

    // 创新点：自定义 SQL 查询热销商品 Top 10
    // 逻辑：根据菜品名称分组，对数量求和，降序排列，取前 10
    @Select("SELECT name, SUM(number) as value FROM order_detail GROUP BY name ORDER BY value DESC LIMIT 10")
    List<Map<String, Object>> getTop10();
}
