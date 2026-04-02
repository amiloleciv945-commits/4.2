package top.dto;

import top.entity.Comment;
import top.entity.OrderDetail;
import lombok.Data;
import java.util.List;

@Data
public class CommentDto extends Comment {
    // 多加一个属性，用来装订单里的菜品列表
    private List<OrderDetail> orderDetails;
}