package top.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import top.common.R;
import top.entity.OrderDetail;

public interface OrderDetailService extends IService<OrderDetail> {
    R<Page> pageOrderDetail(int page, int pageSize);
}
