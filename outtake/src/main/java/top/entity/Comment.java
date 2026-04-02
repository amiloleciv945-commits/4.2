package top.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 评价实体类
 */
@Data
public class Comment implements Serializable {

    private static final long serialVersionUID = 1L;

    private Long id;

    // 订单ID
    private Long orderId;

    // 用户ID
    private Long userId;

    // 用户名 (冗余字段，方便前端显示)
    private String userName;

    // 评分 1-5
    private Integer star;

    // 评价内容
    private String content;

    // 创建时间 (配置了自动填充，插入时自动生成时间)
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
}