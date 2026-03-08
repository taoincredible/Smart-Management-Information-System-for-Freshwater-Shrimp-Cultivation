package com.aquainit.controller;


import com.aquainit.common.QueryPageParm;
import com.aquainit.common.Result;
import com.aquainit.dto.Purchaseorders;
import com.aquainit.dto.Signingmanagement;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author author
 * @since 2024-03-27
 */
@RestController
@RequestMapping("/purchaseorders")
public class PurchaseordersController {

    @Autowired
    private com.aquainit.service.IPurchaseordersService SeedPurService;//改
    private final JdbcTemplate jdbcTemplate;
    public PurchaseordersController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @PostMapping("/execute-stored-procedure1")
    public List<Map<String, Object>> executeStoredProcedur1() {
        try {
            // 调用存储过程并获取返回结果
            List<Map<String, Object>> result = jdbcTemplate.queryForList("CALL calculateShrimpQuantity()");
            return result;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }


    //新增
    @PostMapping("/save") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result save(@RequestBody Purchaseorders feedingrecords){
        return SeedPurService.save(feedingrecords)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //修改
    @PostMapping("/mod") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean mod(@RequestBody Purchaseorders feedingrecords){
        return SeedPurService.updateById(feedingrecords);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //新增或修改id存在就修改，不存在就新增
    @PostMapping("/update") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result update(@RequestBody Purchaseorders feedingrecords){
        return SeedPurService.updateById(feedingrecords)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //删除
    @DeleteMapping("/del")
    public Result del(@RequestParam String id){
        return SeedPurService.removeById(id)?Result.suc():Result.fail();

    }
    @DeleteMapping("/delyear")
    public Result delyear(@RequestParam String year){
        // 构建查询条件，以年份作为查询条件
        QueryWrapper<Purchaseorders> queryWrapper = new QueryWrapper<>();
        queryWrapper.like("orderdate", year); // 假设数据库中的日期字段为date_column，这里使用like匹配年份

        // 执行删除操作
        return SeedPurService.remove(queryWrapper) ? Result.suc() : Result.fail();
    }

    @PostMapping("/listPage")
    public Result listPage(@RequestBody QueryPageParm Query){
        System.out.println(Query);
        System.out.println("num=="+Query.getPageNum());
        System.out.println("size=="+Query.getPageSize());

//        HashMap param = Query.getParam();
//        String temperature= String.valueOf(Double.parseDouble(param.get("temperature").toString()));
//        System.out.println("temperature==" + Double.parseDouble(param.get("temperature").toString()));
//        HashMap<String, Object> param = Query.getParam();
        // 构造查询条件
        LambdaQueryWrapper<Purchaseorders> lambdaQueryWrapper = new LambdaQueryWrapper<>();

        String searchKeyword = Query.getSearchKeyword();

        // 在这里处理模糊查询逻辑，查询所有列
        // 示例代码：使用 MyBatis 的 LambdaQueryWrapper 进行模糊查询
        lambdaQueryWrapper.like(Purchaseorders::getOrderid, searchKeyword)
                .or().like(Purchaseorders::getOrderdate, searchKeyword)

                .or().like(Purchaseorders::getShrimpspecies, searchKeyword)
                .or().like(Purchaseorders::getTotalamount, searchKeyword)
                .or().like(Purchaseorders::getShrimpquantity, searchKeyword)

                .or().like(Purchaseorders::getOrderstatus, searchKeyword)
                // 添加其他列的模糊查询条件...
                .orderByAsc(Purchaseorders::getOrderid);//.orderByDesc是降序




        //mybats分页
        Page<Purchaseorders> page = new Page();
        page.setCurrent(Query.getPageNum());
        page.setSize(Query.getPageSize());//设置每页显示的数量

//        LambdaQueryWrapper<WaterQualityData> LambdaQueryWrapper = new LambdaQueryWrapper();
//        LambdaQueryWrapper.like(WaterQualityData::getTemperature,temperature);

//        IPage result =  drugService.page(page);
        IPage result =  SeedPurService.page(page,lambdaQueryWrapper);
        System.out.println("total=="+result.getTotal());

        return  Result.suc(result.getRecords(),result.getTotal());
    }
}
