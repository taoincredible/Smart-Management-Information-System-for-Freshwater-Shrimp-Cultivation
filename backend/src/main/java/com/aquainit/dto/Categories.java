package com.aquainit.dto;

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
 * @since 2024-04-23
 */
@Data
@TableName("categories")
public class Categories  {
    @TableId
    private String categoryid;
    private String categoryname;


}
