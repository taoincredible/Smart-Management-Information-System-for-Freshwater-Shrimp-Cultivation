package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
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
 * @since 2024-03-08
 */
@Data
@TableName("FeedPur")
public class Feedpur {


    @TableId("purchaseBatchId")
    private String purchasebatchid;

    @TableField("purchaseDate")
    private LocalDate purchasedate;

    private String agent;

    @TableField("totalPrice")
    private BigDecimal totalprice;


}
