package com.aquainit.mapper;

import com.aquainit.dto.WaterQualityData;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
//@Mapper 是一个注解，通常用于 Java 持久层框架 MyBatis 中。它的作用是将一个 Java 接口标记为 MyBatis 的映射器（Mapper），
// 告诉 MyBatis 在运行时自动创建实现该接口的代理对象。
// 在 MyBatis 中，映射器（Mapper）是用于定义与数据库交互的 SQL 映射的接口。通过在接口的方法上使用 MyBatis 提供的注解，
// 可以将 SQL 查询、插入、更新、删除等操作与 Java 方法进行映射。而 @Mapper 注解告诉 MyBatis 在运行时生成这些接口的实现。
public interface WaterQtyMapper extends BaseMapper<WaterQualityData> {
    IPage pageC(IPage<WaterQualityData> page);

    IPage pageCC(IPage<WaterQualityData> page, @Param("ew") Wrapper wrapper);
}
