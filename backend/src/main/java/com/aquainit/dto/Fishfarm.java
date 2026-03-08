package com.aquainit.dto;

import java.math.BigDecimal;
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
 * @since 2024-02-29
 */
@Data
@TableName("fishfarm")
public class Fishfarm{

    private String farmid ;
    private String companyname;
    private String basicinfo;
    private String location;
    private String phonenumber;
    private String legalrepresentative;
    private String address;
    @TableId
    private String userid;
    private Integer totalponds;
    private BigDecimal totalpondarea;
    private String useraccount;
}
