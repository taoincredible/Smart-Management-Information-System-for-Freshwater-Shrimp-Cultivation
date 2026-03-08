package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import java.io.Serializable;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * <p>
 * 
 * </p>
 *
 * @author author
 * @since 2024-04-05
 */
@Data

public class Farmingplanitems{

    @TableId("typeID")
    private String typeid;

    @TableField("PlanType")
    private String plantype;


}
