package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import java.io.Serializable;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * <p>
 * 
 * </p>
 *
 * @author author
 * @since 2024-02-28
 */
@Data
@TableName("equipmentmenu")
public class Equipmentmenu {



    /**
     * 菜单ID
     */
    @TableId(value = "id")
    private String id;

    /**
     * 菜单标题
     */
    private String label;

    /**
     * 菜单路径
     */


    private Integer level;

    /**
     * 父菜单ID，用于关联子菜单
     */
    @TableField("ParentID")
    private String parentid;


}
