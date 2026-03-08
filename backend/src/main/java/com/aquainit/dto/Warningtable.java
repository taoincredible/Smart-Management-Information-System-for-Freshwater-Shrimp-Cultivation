package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

import com.baomidou.mybatisplus.annotation.IdType;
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
 * @since 2024-03-07
 */
@Data
@TableName("WarningTable")
public class Warningtable  {
    @TableId
    private String warningname;
    /**
     * 报警时间
     */
    @TableField("WarningTime")
    private String warningtime;
    /**
     * 报警类型
     */
    @TableField("WarningType")
    private String warningtype;

    /**
     * 报警名称
     */


    /**
     * 库存数量
     */
    @TableField("StockQuantity")
    private BigDecimal stockquantity;

    /**
     * 警戒值
     */
    @TableField("AlertLevel")
    private BigDecimal alertlevel;
    private String  suggestion;
    private String farmid;
    private String companyname;
    private String email;
}
