package top.dto;

import top.entity.Setmeal;
import top.entity.SetmealDish;
import lombok.Data;
import java.util.List;

@Data
public class SetmealDishDto extends Setmeal {

    private List<SetmealDish> setmealDishes;

    private String categoryName;
}
