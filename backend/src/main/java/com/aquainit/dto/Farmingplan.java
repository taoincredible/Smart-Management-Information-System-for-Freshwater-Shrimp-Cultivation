package com.aquainit.dto;

import java.time.LocalDate;
import com.baomidou.mybatisplus.annotation.TableId;
import java.time.LocalDateTime;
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
 * @since 2024-02-22
 */
@Data
@TableName("FarmingPlan")
public class Farmingplan implements Serializable {


    @TableId("PlanID")
    private String planid;

    @TableField("PondID")
    private String pondid;

    @TableField("PlanDate")
    private LocalDateTime plandate;

    @TableField("EndDate")
    private LocalDateTime enddate;

    @TableField("PlanType")
    private String plantype;

    private  String rolename;
    private  String material;
    private  String state;

    private  String feedingunit;
    private  String materialusage;
    private  String specification;
    private  int intervaldays;
    private  int size;
    @TableField("MethodOrDescription")
    private String methodordescription;

}
