package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
@Data
@TableName("PondManagement")
public class PondManagement {
    @TableId
    private String pondid;
    private String pondname;
    private String location;
    private BigDecimal size;
    private BigDecimal depth;
    private BigDecimal temperature;
    private BigDecimal phlevel;
    private BigDecimal dissolvedoxygen;
    private BigDecimal liquidlevel;
    private BigDecimal turbidity;
    private String beizhu;
}
