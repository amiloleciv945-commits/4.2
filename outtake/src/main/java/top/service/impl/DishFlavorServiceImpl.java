package top.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import top.entity.DishFlavor;
import top.mapper.DishFlavorMapper;
import top.service.DishFlavorService;
import org.springframework.stereotype.Service;

@Service
public class DishFlavorServiceImpl extends ServiceImpl<DishFlavorMapper,DishFlavor> implements DishFlavorService {
}
