package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("Menu")
public class Menu {
    @TableId
    private int menuid;
    private String title;
    private String icon;
    private String indexpath;
    private String roles;
    private int level;
    private int parentid;
}
