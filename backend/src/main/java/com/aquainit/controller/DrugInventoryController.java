package com.aquainit.controller;


import com.aquainit.common.QueryPageParm;
import com.aquainit.common.Result;
import com.aquainit.dto.DrugPurchase;
import com.aquainit.dto.Drugin;
import com.aquainit.dto.Purchaseorders;
import com.aquainit.dto.WaterQualityData;
import com.aquainit.service.DrugService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;

@RestController
@RequestMapping("/drugin")
public class DrugInventoryController {

    @Autowired
    private com.aquainit.service.DrugService drugService;

    private final JdbcTemplate jdbcTemplate;

    public DrugInventoryController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    //新增
    @PostMapping("/save") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result save(@RequestBody Drugin Drugin){
        return drugService.save(Drugin)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    // 修改后端接口
    @PostMapping("/saveall")
    public Result save(@RequestBody List<Drugin> drugList) {
        // 遍历 drugList，逐个保存药品信息
        for (Drugin drug : drugList) {
            if (!drugService.save(drug)) {
                return Result.fail();
            }
        }
        return Result.suc();
    }

    //修改
    @PostMapping("/mod") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean mod(@RequestBody Drugin Drugin){
        return drugService.updateById(Drugin);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    @PostMapping("/execute-stored-procedure1")
    public Result executeStoredProcedur1() {
        try {
            // 调用存储过程
            jdbcTemplate.execute("CALL UpdateDrugStock1()");
            return Result.suc("Stored procedure executed successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("Error executing stored procedure: " + e.getMessage());
        }
    }
    @PostMapping("/execute-stored-procedure")
    public Result executeStoredProcedure() {
        try {
            // 调用存储过程
            jdbcTemplate.execute("CALL UpdateDrugStock()");
            jdbcTemplate.execute("CALL UpdateDrugStock1()");
            return Result.suc("Stored procedure executed successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("Error executing stored procedure: " + e.getMessage());
        }
    }

    @PostMapping("/updateall")
    public Result mod(@RequestBody List<Drugin> drugList) {
        // Check if the drugList is not empty
        if (drugList != null && !drugList.isEmpty()) {
            // Iterate through the list and update each record
            for (Drugin drug : drugList) {
                if (!drugService.updateById(drug)) {
                    return Result.fail();
                }
            }
            return Result.suc();
        } else {
            // Handle the case where the drugList is empty
            return Result.fail();
        }
    }

    //新增或修改id存在就修改，不存在就新增
    @PostMapping("/update") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result update(@RequestBody Drugin Drugin){
        return drugService.updateById(Drugin)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //删除
    @DeleteMapping("/del")
    public Result del(@RequestParam String id){
        return drugService.removeById(id)?Result.suc():Result.fail();

    }
    @DeleteMapping("/delyear")
    public Result delyear(@RequestParam String year){
        // 构建查询条件，以年份作为查询条件
        QueryWrapper<Drugin> queryWrapper = new QueryWrapper<>();
        queryWrapper.like("purchasebatchid", year); // 假设数据库中的日期字段为date_column，这里使用like匹配年份

        // 执行删除操作
        return drugService.remove(queryWrapper) ? Result.suc() : Result.fail();
    }
    @DeleteMapping("/deleteDateNode")
    public Result deleteDateNode(@RequestParam List<String> childLabels) {
        try {
            // 遍历 childLabels，使用 QueryWrapper 删除数据
            for (String label : childLabels) {
                QueryWrapper<Drugin> queryWrapper = new QueryWrapper<>();
                queryWrapper.eq("purchasebatchid", label);
                drugService.remove(queryWrapper);
                // 可以根据实际情况处理其他逻辑
            }

            return Result.suc("删除成功");
        } catch (Exception e) {
            // 异常处理
            e.printStackTrace();
            return Result.fail("删除失败：" + e.getMessage());
        }
    }

    @DeleteMapping("/pcdel")
    public Result pcdel(@RequestParam String purchasebatchid){
        QueryWrapper<Drugin> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("purchasebatchid", purchasebatchid);

        return drugService.remove(queryWrapper) ? Result.suc() : Result.fail();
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
        LambdaQueryWrapper<Drugin> lambdaQueryWrapper = new LambdaQueryWrapper<>();

        String searchKeyword = Query.getSearchKeyword();

        // 在这里处理模糊查询逻辑，查询所有列
        // 示例代码：使用 MyBatis 的 LambdaQueryWrapper 进行模糊查询
        lambdaQueryWrapper.like(Drugin::getDrugid, searchKeyword)
                .or().like(Drugin::getDrugname, searchKeyword)
                .or().like(Drugin::getExpirydate, searchKeyword)
                .or().like(Drugin::getPurchasebatchid, searchKeyword)
                .or().like(Drugin::getQuantity, searchKeyword)
                .or().like(Drugin::getUnitprice, searchKeyword)
                .or().like(Drugin::getTotalprice, searchKeyword)

                // 添加其他列的模糊查询条件...

                .orderByAsc(Drugin::getDrugid);//.orderByDesc是降序




        //mybats分页
        Page<Drugin> page = new Page();
        page.setCurrent(Query.getPageNum());
        page.setSize(Query.getPageSize());//设置每页显示的数量

//        LambdaQueryWrapper<WaterQualityData> LambdaQueryWrapper = new LambdaQueryWrapper();
//        LambdaQueryWrapper.like(WaterQualityData::getTemperature,temperature);

//        IPage result =  drugService.page(page);
        IPage result =  drugService.page(page,lambdaQueryWrapper);
        System.out.println("total=="+result.getTotal());

        return  Result.suc(result.getRecords(),result.getTotal());
    }
}
