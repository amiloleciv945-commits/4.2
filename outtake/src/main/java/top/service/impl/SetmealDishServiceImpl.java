package top.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import top.entity.SetmealDish;
import top.mapper.SetmealDishMapper;
import top.service.SetmealDishService;
import org.springframework.stereotype.Service;

@Service
public class SetmealDishServiceImpl extends ServiceImpl<SetmealDishMapper, SetmealDish> implements SetmealDishService {
}
