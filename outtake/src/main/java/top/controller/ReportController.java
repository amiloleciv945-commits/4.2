package top.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import top.common.R;
import top.entity.Orders;
import top.mapper.OrderDetailMapper;
import top.service.OrdersService;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/report")
@Slf4j
public class ReportController {

    @Autowired
    private OrdersService ordersService;

    @Autowired
    private OrderDetailMapper orderDetailMapper;

    /**
     * 获取数据驾驶舱统计数据 (正式版：只统计今天)
     */
    @GetMapping("/dashboard")
    public R<Map<String, Object>> dashboard() {
        Map<String, Object> resultMap = new HashMap<>();

        // [回归正式逻辑] 只统计今天 00:00 ~ 23:59
        LocalDateTime todayStart = LocalDateTime.of(LocalDate.now(), LocalTime.MIN);
        LocalDateTime todayEnd = LocalDateTime.of(LocalDate.now(), LocalTime.MAX);

        // 1. 统计今日订单数
        LambdaQueryWrapper<Orders> orderCountWrapper = new LambdaQueryWrapper<>();
        orderCountWrapper.between(Orders::getOrderTime, todayStart, todayEnd);
        int orderCount = ordersService.count(orderCountWrapper);

        // 2. 统计今日营业额 (必须是：今天 + 状态为4已完成)
        LambdaQueryWrapper<Orders> amountWrapper = new LambdaQueryWrapper<>();
        amountWrapper.between(Orders::getOrderTime, todayStart, todayEnd);
        amountWrapper.eq(Orders::getStatus, 4);
        List<Orders> finishedOrders = ordersService.list(amountWrapper);

        BigDecimal revenue = BigDecimal.ZERO;
        for (Orders order : finishedOrders) {
            if (order.getAmount() != null) {
                revenue = revenue.add(order.getAmount());
            }
        }

        // 3. 获取热销 Top 10
        List<Map<String, Object>> top10List = orderDetailMapper.getTop10();
        if (top10List == null) {
            top10List = new ArrayList<>();
        }

        // 4. 封装结果
        resultMap.put("todayOrderCount", orderCount);
        resultMap.put("todayRevenue", revenue);
        resultMap.put("top10", top10List);

        log.info("今日数据: 订单数={}, 营业额={}", orderCount, revenue);

        return R.success(resultMap);
    }
}