package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Date;

@Data
@TableName("SeedlingPurchase")
public class SeedPur {
    @TableId
    private String purchaseid;
    private String seedlingid;
    private String seedlingname;
    private LocalDateTime purchasedate;
    private int quantitypurchased;
    private BigDecimal purchaseprice;
    private BigDecimal totalpurchasevalue;
    private String supplier;
}
