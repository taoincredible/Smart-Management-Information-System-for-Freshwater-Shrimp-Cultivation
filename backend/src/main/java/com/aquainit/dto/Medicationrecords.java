package com.aquainit.dto;

import java.time.LocalDateTime;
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
 * @since 2024-02-21
 */
@Data
@TableName("medicationrecords")
public class Medicationrecords implements Serializable {
    @TableId
    private String medicationid;
    private String pondid;
    private LocalDateTime medicationtime;
    private String rolename;
    private String medicationname;
    private Float medicationamount;
    private String medicationmethod;
    private String remarks;
    private  String imgsrc;
    private  String dosage;
    private Float size;
}
