package com.aquainit.dto;

import java.math.BigDecimal;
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
 * @since 2024-04-11
 */
@Data
@TableName("PestDiseaseRecord")
public class Pestdiseaserecord{
    @TableId("RecordID")
    private String recordid;
    @TableField("PondID")
    private String pondid;
    @TableField("RecordTime")
    private LocalDateTime recordtime;
    @TableField("PestDiseaseType")
    private String pestdiseasetype;

    @TableField("ImpactScope")
    private String impactscope;

    @TableField("TreatmentMeasures")
    private String treatmentmeasures;

    @TableField("Remarks")
    private String remarks;

    @TableField("pH")
    private BigDecimal ph;

    @TableField("Temperature")
    private BigDecimal temperature;

    @TableField("LiquidLevel")
    private BigDecimal liquidlevel;

    @TableField("Turbidity")
    private BigDecimal turbidity;

    @TableField("DissolvedOxygen")
    private BigDecimal dissolvedoxygen;
    private String drugname;

}
