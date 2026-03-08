package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;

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
 * @since 2024-03-08
 */
@Data
@TableName("FeedPuritems")
public class Feedpuritems {

    @TableId(value = "ID", type = IdType.AUTO)
    private Integer id;
    /**
     * 批次
     */
    @TableField("purchaseBatchId")
    private String purchasebatchid;

    /**
     * 饲料唯一标识
     */
    @TableField("FeedingID")
    private String feedingid;

    /**
     * 饲料名称
     */
    @TableField("FeedingName")
    private String feedingname;

    /**
     * 进货日期
     */
    @TableField("PurchaseDate")
    private LocalDate purchasedate;

    /**
     * 饲料过期日期
     */
    @TableField("ExpiryDate")
    private LocalDate expirydate;

    /**
     * 进货数量
     */
    @TableField("Quantity")
    private Integer quantity;

    /**
     * 进货单价
     */
    @TableField("unitPrice")
    private BigDecimal unitprice;

    /**
     * 进货总额
     */
    @TableField("TotalPrice")
    private BigDecimal totalprice;

    /**
     * 供应商
     */
    @TableField("Supplier")
    private String supplier;


}
