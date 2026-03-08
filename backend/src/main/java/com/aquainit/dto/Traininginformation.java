package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.IdType;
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
 * @since 2024-03-08
 */
@Data
@TableName("TrainingInformation")
public class Traininginformation{


    @TableId
    private String trainingid;

    @TableField("TrainingTime")
    private LocalDateTime trainingtime;

    @TableField("TrainingContent")
    private String trainingcontent;

    @TableField("Participants")
    private String participants;

    @TableField("Speaker")
    private String speaker;


}
