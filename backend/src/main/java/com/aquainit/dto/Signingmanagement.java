package com.aquainit.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.io.Serializable;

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
@TableName("signingmanagement")
public class Signingmanagement  {

    @TableId
    private String signingid;

    private String farmername;

    private String farmerid;

    private LocalDate signingdate;

    private LocalDate contractstartdate;

    private LocalDate contractenddate;

    private String shrimpspecies;

    private Integer deliveryquantity;

    private String deliveryperiod;

    private BigDecimal purchaseprice;

    private BigDecimal totalamount;

    private String paymentmethod;

    private String contractphoto;
    private String dosage;
  
}
