package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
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
 * @since 2024-02-28
 */
@Data
@TableName("FeederMachine")
public class Feedermachine {
    @TableId
    private String id;

    private String equipmenttype;

    private String brand;

    private String model;

    private BigDecimal bincapacity;

    private BigDecimal maxfeedrate;

    private BigDecimal feedingarea;

    private BigDecimal feedsectorangle;

    private BigDecimal power;

    private Integer voltage;

    private LocalDate manufacturingdate;


}
