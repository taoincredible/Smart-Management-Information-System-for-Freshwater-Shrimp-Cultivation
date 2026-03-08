package com.aquainit.dto;

import java.io.Serializable;
import java.math.BigDecimal;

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
 * @since 2024-04-06
 */
@Data
@TableName("alarmcounts")
public class Alarmcounts{
    @TableId
    private String id;
    private String alarmtype;
    private Integer alarmcount;
    private BigDecimal highcount;
    private BigDecimal lowcount;
}
