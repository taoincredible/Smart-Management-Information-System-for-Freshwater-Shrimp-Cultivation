package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableField;
import java.io.Serializable;
import java.time.LocalDateTime;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * <p>
 * 
 * </p>
 *
 * @author author
 * @since 2024-03-01
 */
@Data
@TableName("WaterQualityMonitoringNew1")
public class Waterqualitymonitoring{
 @TableId
   private  int id;


    @TableField("SectionName")
    private String sectionname;

 @TableField("MonitoringTime")
 private LocalDateTime monitoringtime; // 修改数据类型为 LocalDateTime


    @TableField("WaterQualityCategory")
    private String waterqualitycategory;


    @TableField("pH")
    private String ph;

    @TableField("DissolvedOxygen")
    private String dissolvedoxygen;

    @TableField("ElectricalConductivity")
    private String electricalconductivity;

    @TableField("Turbidity")
    private String turbidity;

    @TableField("PermanganateIndex")
    private String permanganateindex;

    @TableField("AmmoniaNitrogen")
    private String ammonianitrogen;

    @TableField("TotalPhosphorus")
    private String totalphosphorus;

    @TableField("TotalNitrogen")
    private String totalnitrogen;

    @TableField("Chlorophyll")
    private String chlorophyll;
    private String pondid;
}
