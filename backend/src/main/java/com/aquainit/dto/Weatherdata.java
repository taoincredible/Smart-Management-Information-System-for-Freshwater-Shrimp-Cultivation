package com.aquainit.dto;

import java.time.LocalDate;
import com.baomidou.mybatisplus.annotation.TableField;
import java.io.Serializable;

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
@TableName("WeatherData")
public class Weatherdata{
    @TableId
    private  int id;
    @TableField("DATE")
    private LocalDate date;

    @TableField("TMAX")
    private Float tmax;

    @TableField("TMIN")
    private Float tmin;

    @TableField("TEMP")
    private Float temp;

    @TableField("IRRAD")
    private Float irrad;

    @TableField("RAIN")
    private Float rain;

    @TableField("WIND")
    private Float wind;

    @TableField("VAP")
    private Float vap;

    @TableField("DAY")
    private Integer day;


}
