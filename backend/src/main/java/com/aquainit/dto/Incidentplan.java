package com.aquainit.dto;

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
 * @since 2024-04-24
 */
@Data
@TableName("IncidentPlan")
public class Incidentplan  {

    @TableId("PlanID")
    private String planid;

    @TableField("PlanName")
    private String planname;

    private String drugid;

    private String drugname;

    @TableField("EmergencySupplies")
    private String emergencysupplies;

    private String otheractions;

    @TableField("Description")
    private String description;

    private String dosage;
}
