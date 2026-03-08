package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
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
 * @since 2024-02-27
 */
@Data
@TableName("culturist")
public class Culturist implements Serializable {


    @TableId
    private String personid;

    @TableField("Name")
    private String name;

    @TableField("Gender")
    private String gender;

    @TableField("Age")
    private Integer age;

    @TableField("Major")
    private String major;

    @TableField("Education")
    private String education;

    @TableField("Department")
    private String department;

    @TableField("Position")
    private String position;

    @TableField("WorkExperience")
    private Integer workexperience;


}
