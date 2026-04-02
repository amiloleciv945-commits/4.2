package top.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import top.common.R;
import top.dto.OrdersDto;
import top.entity.OrderDetail;
import top.entity.Orders;
import top.service.OrderDetailService;
import top.service.OrdersService;

import java.util.List;

/**
 * 订单明细 Controller
 */
@Slf4j
@RestController
@RequestMapping("/orderDetail") // [修改1] 修正路径，必须是 orderDetail，配合前端 api
public class OrderDetailController {

    @Autowired
    private OrderDetailService orderDetailService;

    // [修改2] 注入 OrdersService，因为详情页需要查订单的主体信息(地址、电话等)
    @Autowired
    private OrdersService ordersService;

    /**
     * [修改3] 补充查询详情接口
     * 解决点击“查看”时报 404 和内容为空的问题
     */
    @GetMapping("/{id}")
    public R<OrdersDto> getById(@PathVariable Long id) {
        log.info("查询订单详情: {}", id);

        // 1. 查询订单基本信息
        Orders orders = ordersService.getById(id);
        if (orders == null) {
            return R.error("订单不存在");
        }

        // 2. 转换为 DTO 对象
        OrdersDto ordersDto = new OrdersDto();
        BeanUtils.copyProperties(orders, ordersDto);

        // 3. 查询订单下的菜品明细
        LambdaQueryWrapper<OrderDetail> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(OrderDetail::getOrderId, id);
        List<OrderDetail> orderDetailList = orderDetailService.list(queryWrapper);

        // 4. 填充明细
        ordersDto.setOrderDetails(orderDetailList);

        return R.success(ordersDto);
    }
}