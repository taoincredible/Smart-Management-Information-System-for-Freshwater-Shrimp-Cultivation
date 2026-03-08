package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("SeedlingManagement")
public class SeedMgm {
    @TableId
    private String batchid;
    private LocalDate indate;
    private String origin;
    private int fishage;
    private String supplier;
    private int quantity;
    private String sizecm;
    private String Seedlingname;
    private BigDecimal seedlingprice;
    private String inspectioncertificate;
    private  String imgsrc;
    private String dosage;
    private int size;
    private String pondname;
}
