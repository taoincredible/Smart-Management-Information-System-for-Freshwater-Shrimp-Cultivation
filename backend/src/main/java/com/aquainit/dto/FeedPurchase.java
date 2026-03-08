package com.aquainit.dto;


import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
@TableName("FeedPurchase")
public class FeedPurchase {
    @TableId
    private String purchaseid;
    private String feedingid;
    private String feedingname;
    private String purchasedate;
    private String expirydate;
    private int quantitypurchased;
    private BigDecimal purchaseprice;
    private BigDecimal totalpurchasevalue;
    private String supplier;
}
