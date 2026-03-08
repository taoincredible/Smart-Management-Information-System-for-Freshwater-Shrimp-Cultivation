package com.aquainit.dto;

import java.math.BigDecimal;
import com.baomidou.mybatisplus.annotation.IdType;
import java.time.LocalDate;
import com.baomidou.mybatisplus.annotation.TableId;
import java.io.Serializable;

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
@TableName("shrimpquality")
public class Shrimpquality{
    @TableId
    private String purchasebatchid;
    private LocalDate purchasedate;
    private String suppliername;
    private String shrimpspecies;
    private String origin;
    private BigDecimal weight;
    private LocalDate inspectiondate;
    private String appearancecheck;
    private String colorcheck;
    private String texturecheck;
    private String musclecheck;
    private String odorcheck;
    private String chemicalcheck;
    private Boolean ispass;
    private String remarks;
}
