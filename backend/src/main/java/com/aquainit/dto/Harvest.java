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
@TableName("Harvest")
public class Harvest implements Serializable {

    @TableId("RecordID")
    private String recordid;

    @TableField("PondID")
    private String pondid;

    @TableField("HarvestTime")
    private LocalDateTime harvesttime;

    @TableField("roleName")
    private String rolename;

    @TableField("HarvestMethod")
    private String harvestmethod;

    @TableField("SmallShrimps")
    private Float smallshrimps;

    @TableField("LargeShrimps")
    private Float largeshrimps;

    @TableField("TotalWeight")
    private Float totalweight;

    @TableField("Remarks")
    private String remarks;
    private  String imgsrc;
    private  String seedlingname;

}
