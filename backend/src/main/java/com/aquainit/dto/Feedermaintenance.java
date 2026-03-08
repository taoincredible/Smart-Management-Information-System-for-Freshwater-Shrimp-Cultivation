package com.aquainit.dto;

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
 * @since 2024-02-29
 */
@Data
@TableName("feedermaintenance")
public class Feedermaintenance {
    @TableId
    private String recordid;
    private String id;
    private String equipmentname;

    private LocalDate maintenancetime;

    private String maintenancecontent;



    private String repaircontent;

    private String responsibleperson;


}
