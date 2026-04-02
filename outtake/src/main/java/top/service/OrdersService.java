package top.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import top.common.R;
import top.entity.Orders;

import java.util.Date;

public interface OrdersService extends IService<Orders> {
    R<String> submitOrder(Orders orders);

    Page<Orders> pageOrders(int page, int pageSize, String number, Date beginTime, Date endTime);
}
