package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
@TableName("FeedInventory")
public class FeedIn {
    @TableId
    private String feedingid;
    private String feedingname;
    private int quantityinstock;
    private BigDecimal unitprice;
    private BigDecimal totalvalue;
    private String expirydate;
    private int usedquantity;
    private int minstocklevel;
    private String useage;
}
