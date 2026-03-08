package com.aquainit.dto;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("User")
public class User {
    @TableId
    private String userid;
    private String username;
    private String password;
    private String fullname;
    private String email;
    private String phonenumber;
    private String rolename;
    private String createdat;
    private String updatedat;
    private String photourl;
    private String city;
}
