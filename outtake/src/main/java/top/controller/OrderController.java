package top.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;
import top.common.BaseContext;
import top.common.R;
import top.dto.OrdersDto;
import top.entity.OrderDetail;
import top.entity.Orders;
import top.entity.ShoppingCart;
import top.service.OrderDetailService;
import top.service.OrdersService;
import top.service.ShoppingCartService;

import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Slf4j
@RestController
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrdersService ordersService;

    @Autowired
    private OrderDetailService orderDetailService;

    @Autowired
    private ShoppingCartService shoppingCartService;

    /**
     * 用户下单
     */
    @PostMapping("/submit")
    public R<String> submitOrder(@RequestBody Orders orders) {
        return ordersService.submitOrder(orders);
    }

    /**
     * 取消订单 (用户端)
     */
    @PostMapping("/cancel")
    public R<String> cancel(@RequestBody Orders orders){
        Orders orderInDB = ordersService.getById(orders.getId());
        if(orderInDB == null){
            return R.error("订单不存在");
        }
        if(orderInDB.getStatus() > 2){
            return R.error("订单已在处理中，无法取消，请联系商家");
        }
        orderInDB.setStatus(5);
        ordersService.updateById(orderInDB);
        return R.success("订单已取消");
    }

    /**
     * 修改订单状态 (管理端：派送、完成等)
     * 对应前端 order.js 中的 editOrderDetail 接口路径 /order/changeStatus
     */
    @PostMapping("/changeStatus")
    public R<String> changeStatus(@RequestBody Orders orders){
        log.info("管理端修改订单状态，订单ID：{}，新状态：{}", orders.getId(), orders.getStatus());
        if(orders.getId() == null || orders.getStatus() == null){
            return R.error("请求参数缺失");
        }
        // 直接调用 MyBatis-Plus 的更新方法修改状态
        ordersService.updateById(orders);
        return R.success("订单状态修改成功");
    }

    /**
     * 用户端订单分页查询
     */
    @GetMapping("/userPage")
    public R<Page> userPage(int page, int pageSize) {
        Page<Orders> pageInfo = new Page<>(page, pageSize);
        Page<OrdersDto> pageDto = new Page<>(page, pageSize);

        LambdaQueryWrapper<Orders> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(Orders::getUserId, BaseContext.getCurrentId());
        queryWrapper.orderByDesc(Orders::getOrderTime);

        ordersService.page(pageInfo, queryWrapper);
        BeanUtils.copyProperties(pageInfo, pageDto, "records");

        List<Orders> records = pageInfo.getRecords();
        List<OrdersDto> list = records.stream().map((item) -> {
            OrdersDto ordersDto = new OrdersDto();
            BeanUtils.copyProperties(item, ordersDto);
            LambdaQueryWrapper<OrderDetail> wrapper = new LambdaQueryWrapper<>();
            wrapper.eq(OrderDetail::getOrderId, item.getId());
            List<OrderDetail> orderDetailList = orderDetailService.list(wrapper);
            ordersDto.setOrderDetails(orderDetailList);
            return ordersDto;
        }).collect(Collectors.toList());

        pageDto.setRecords(list);
        return R.success(pageDto);
    }

    /**
     * 再来一单
     */
    @PostMapping("/again")
    public R<String> again(@RequestBody Map<String, String> map) {
        String ids = map.get("id");
        long id = Long.parseLong(ids);
        LambdaQueryWrapper<OrderDetail> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(OrderDetail::getOrderId, id);
        List<OrderDetail> detailList = orderDetailService.list(queryWrapper);

        Long userId = BaseContext.getCurrentId();
        LambdaQueryWrapper<ShoppingCart> cartWrapper = new LambdaQueryWrapper<>();
        cartWrapper.eq(ShoppingCart::getUserId, userId);
        shoppingCartService.remove(cartWrapper);

        List<ShoppingCart> shoppingCartList = detailList.stream().map((item) -> {
            ShoppingCart shoppingCart = new ShoppingCart();
            shoppingCart.setUserId(userId);
            shoppingCart.setImage(item.getImage());
            shoppingCart.setDishId(item.getDishId());
            shoppingCart.setSetmealId(item.getSetmealId());
            shoppingCart.setName(item.getName());
            shoppingCart.setDishFlavor(item.getDishFlavor());
            shoppingCart.setNumber(item.getNumber());
            shoppingCart.setAmount(item.getAmount());
            shoppingCart.setCreateTime(java.time.LocalDateTime.now());
            return shoppingCart;
        }).collect(Collectors.toList());

        shoppingCartService.saveBatch(shoppingCartList);
        return R.success("操作成功");
    }

    /**
     * 管理端订单明细分页查询
     */
    @GetMapping("/page")
    public R<Page<Orders>> page(int page, int pageSize, String number,
                                @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss") Date beginTime,
                                @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss") Date endTime) {
        return R.success(ordersService.pageOrders(page, pageSize, number, beginTime, endTime));
    }
}