package com.aquainit.common;

import lombok.Data;

import java.util.HashMap;

@Data
public class QueryPageParm {
    //默认
    private static int Page_size=10;
    private static int Page_num=1;

    private  int pageSize=Page_size;
    private int pageNum=Page_num;

    private HashMap param;
    private String searchKeyword;


}
