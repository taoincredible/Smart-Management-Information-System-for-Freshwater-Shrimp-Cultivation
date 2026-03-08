package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Date;

@Data
@TableName("DrugPurchase")

public class DrugPurchase {
    @TableId
    private String purchasebatchid;
    private LocalDate purchasedate;
    private String agent;
    private BigDecimal totalprice;
}
