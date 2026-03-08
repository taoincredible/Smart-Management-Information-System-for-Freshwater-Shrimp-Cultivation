package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;



@Data
@TableName("DrugStock")
public class Drugstock{

    /**
     * 药品唯一标识
     */
    @TableId("DrugID")
    private String drugid;

    /**
     * 药品名称
     */
    @TableField("DrugName")
    private String drugname;
    private String guige;
    /**
     * 总库存数量
     */
    @TableField("TotalQuantity")
    private Integer totalquantity;

    /**
     * 已使用数量
     */
    @TableField("UsedQuantity")
    private Integer usedquantity;

    /**
     * 库存数量
     */
    @TableField("StockQuantity")
    private Integer stockquantity;

    /**
     * 总库存总额
     */
    @TableField("TotalTotalprice")
    private BigDecimal totaltotalprice;

    /**
     * 平均库存单价
     */
    @TableField("AverageUnitPrice")
    private BigDecimal averageunitprice;

    /**
     * 最低警戒库存
     */
    @TableField("MinStockLevel")
    private Integer minstocklevel;

    /**
     * 用途
     */
    @TableField("Useage")
    private String useage;
    private String categoryid;
    /**
     * 最近进货日期
     */
    @TableField("LastPurchaseDate")
    private LocalDate lastpurchasedate;

    /**
     * 最近进货批次
     */
    @TableField("LastPurchaseBatchId")
    private String lastpurchasebatchid;

    /**
     * 供应商
     */
    @TableField("Supplier")
    private String supplier;
    private String dosage;

}
