package top.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import top.common.BaseContext;
import top.common.R;
import top.dto.CommentDto;
import top.entity.Comment;
import top.entity.OrderDetail;
import top.service.CommentService;
import top.service.OrderDetailService;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/comment")
@Slf4j
public class CommentController {

    @Autowired
    private CommentService commentService;

    @Autowired
    private OrderDetailService orderDetailService;

    /**
     * 新增评价
     * @param comment
     * @return
     */
    @PostMapping
    public R<String> save(@RequestBody Comment comment) {
        // 使用工具类获取当前登录用户ID
        Long userId = BaseContext.getCurrentId();
        if (userId == null) {
            return R.error("请先登录");
        }
        comment.setUserId(userId);
        commentService.save(comment);
        return R.success("评价成功");
    }

    /**
     * 用户端分页查询个人评价（包含订单菜品详情）
     * @param page
     * @param pageSize
     * @return
     */
    @GetMapping("/userPage")
    public R<Page> userPage(int page, int pageSize) {
        Long userId = BaseContext.getCurrentId();
        log.info("用户查询评价列表，用户ID: {}", userId);

        if (userId == null) {
            return R.error("未登录，无法查看评价");
        }

        // 1. 分页构造器
        Page<Comment> pageInfo = new Page<>(page, pageSize);
        Page<CommentDto> dtoPage = new Page<>();

        // 2. 构造查询条件
        LambdaQueryWrapper<Comment> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(Comment::getUserId, userId);
        queryWrapper.orderByDesc(Comment::getCreateTime);

        // 3. 执行分页查询
        commentService.page(pageInfo, queryWrapper);

        // 4. 对象拷贝 (忽略 records 列表，我们手动处理)
        BeanUtils.copyProperties(pageInfo, dtoPage, "records");

        // 5. 提取记录并转换为 DTO
        List<Comment> records = pageInfo.getRecords();
        List<CommentDto> list = records.stream().map((item) -> {
            CommentDto commentDto = new CommentDto();
            // 拷贝基础属性
            BeanUtils.copyProperties(item, commentDto);

            // 获取订单ID
            Long orderId = item.getOrderId();
            if (orderId != null) {
                // 根据订单ID查询对应的菜品明细
                LambdaQueryWrapper<OrderDetail> detailWrapper = new LambdaQueryWrapper<>();
                detailWrapper.eq(OrderDetail::getOrderId, orderId);
                List<OrderDetail> orderDetails = orderDetailService.list(detailWrapper);
                commentDto.setOrderDetails(orderDetails);
            }
            return commentDto;
        }).collect(Collectors.toList());

        // 6. 将处理好的 DTO 列表塞回分页对象
        dtoPage.setRecords(list);

        return R.success(dtoPage);
    }

    /**
     * 根据订单ID查询评价
     * @param orderId
     * @return
     */
    @GetMapping("/{orderId}")
    public R<Comment> getByOrderId(@PathVariable Long orderId) {
        LambdaQueryWrapper<Comment> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(Comment::getOrderId, orderId);
        List<Comment> list = commentService.list(queryWrapper);
        if (list != null && !list.isEmpty()) {
            return R.success(list.get(0));
        }
        return R.success(null);
    }

    /**
     * 管理端分页查询所有评价
     * @param page
     * @param pageSize
     * @return
     */
    @GetMapping("/page")
    public R<Page> page(int page, int pageSize) {
        Page<Comment> pageInfo = new Page<>(page, pageSize);
        LambdaQueryWrapper<Comment> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.orderByDesc(Comment::getCreateTime);
        commentService.page(pageInfo, queryWrapper);
        return R.success(pageInfo);
    }
}