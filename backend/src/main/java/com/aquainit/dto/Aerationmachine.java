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
 * @since 2024-02-29
 */
@Data
@TableName("aerationmachine")
public class Aerationmachine {
    @TableId
    private String id;
    private String equipmenttype;
    private String brand;
    private String pondid;
    private String model;

    private BigDecimal aerationarea;

    private Integer power;

    private Integer voltage;

    private LocalDate manufacturingdate;


}
