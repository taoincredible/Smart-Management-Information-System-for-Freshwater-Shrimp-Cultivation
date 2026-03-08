package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.io.Serializable;
import java.util.Date;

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
 * @since 2024-03-27
 */
@Data
@TableName("purchaseorders")
public class Purchaseorders{
    @TableId
    private String orderid;

    private Date orderdate;

    private String suppliername;

    private BigDecimal totalamount;

    private String shrimpspecies;

    private Integer shrimpquantity;

    private BigDecimal unitprice;

    private BigDecimal totalprice;

    private String orderstatus;


}
