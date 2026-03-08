package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.TableField;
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
 * @since 2024-02-21
 */
@Data
@TableName("WaterChangeRecords")
public class Waterchangerecords implements Serializable {


    @TableId("RecordID")
    private String recordid;

    @TableField("PondID")
    private String pondid;

    @TableField("ChangeTime")
    private LocalDateTime changetime;

    @TableField("ChangeMethod")
    private String changemethod;

    private String rolename;

    @TableField("AddedWaterVolume")
    private Float addedwatervolume;

    @TableField("DrainWaterVolume")
    private Float drainwatervolume;

    @TableField("Remarks")
    private String remarks;
    private  String imgsrc;

}
