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
 * @since 2024-02-22
 */
@Data
@TableName("InOutPoolRecords")
public class Inoutpoolrecords implements Serializable {

    @TableId("RecordID")
    private String recordid;

    @TableField("PondID")
    private String pondid;

    @TableField("InOutTime")
    private LocalDateTime inouttime;

    @TableField("InOutType")
    private String inouttype;

    @TableField("roleName")
    private String rolename;

    @TableField("ShrimpCount")
    private Integer shrimpcount;

    @TableField("ShrimpType")
    private String shrimptype;

    @TableField("Remarks")
    private String remarks;


}
