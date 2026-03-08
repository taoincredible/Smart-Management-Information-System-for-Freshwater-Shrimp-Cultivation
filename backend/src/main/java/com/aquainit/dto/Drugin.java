package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Date;

@Data
@TableName("DrugInventory")

public class Drugin {
    @TableId
    private int id;
    private String drugid;
    private String purchasebatchid;
    private String drugname;
    private int quantity;
    private BigDecimal unitprice;
    private BigDecimal totalprice;
    private String guige;
    private LocalDate expirydate;
    private String supplier;
    private String Useage;
    private String dosage;
}
