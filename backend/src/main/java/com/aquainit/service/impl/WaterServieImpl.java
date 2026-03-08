package com.aquainit.service.impl;

import com.aquainit.dto.WaterQualityData;
import com.aquainit.mapper.WaterQtyMapper;
import com.aquainit.service.WaterService;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

@Service
// 是一个 Spring Framework 中的注解，用于标识一个类是服务层的组件，通常用于定义业务逻辑。在 Spring 中，服务层（Service Layer）是应用程序的核心部
// 分之一，负责处理业务逻辑、调用数据访问层（DAO）、执行事务管理等操作。通过使用 @Service 注解，Spring 框架会自动将标记的类识别为服务组件，
// 并将其纳入 Spring IoC 容器进行管理。这样，你可以通过依赖
// 注入的方式在其他组件中使用这个服务。
public class WaterServieImpl extends ServiceImpl<WaterQtyMapper, WaterQualityData> implements WaterService {

    @Autowired
    private WaterQtyMapper waterQtyMapper;
    @Override
    public IPage pageC(IPage<WaterQualityData> page) {
        return waterQtyMapper.pageC(page);
    }

    @Override
    public IPage pageCC(IPage<WaterQualityData> page, Wrapper wrapper) {
        return waterQtyMapper.pageCC(page,wrapper);
    }
}
