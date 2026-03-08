package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import java.time.LocalDateTime;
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
@TableName("feedingrecords")
public class Feedingrecords {

    @TableId
    private String feedingid;

    private String pondid;

    private String feedname;

    private LocalDateTime feedingtime;

    private String feedername;

    private Float feedingamount;

    private String feedingmethod;

    private String remarks;
    private  String imgsrc;
    private  String specification;
    private  String  feedingunit;
    private  int size;

}
