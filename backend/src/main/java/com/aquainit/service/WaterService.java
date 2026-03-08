package com.aquainit.service;

import com.aquainit.dto.WaterQualityData;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import org.apache.ibatis.annotations.Param;
import sun.security.pkcs11.wrapper.Constants;

import java.util.List;
//继承了 IService<WaterQualityData> 接口
public interface WaterService extends IService<WaterQualityData> {
    IPage pageC(IPage<WaterQualityData> page);

    IPage pageCC(IPage<WaterQualityData> page, Wrapper wrapper);
}
