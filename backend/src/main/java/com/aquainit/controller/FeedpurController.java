package com.aquainit.controller;


import com.aquainit.common.QueryPageParm;
import com.aquainit.common.Result;
import com.aquainit.dto.DrugPurchase;
import com.aquainit.dto.Feedpur;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author author
 * @since 2024-03-08
 */
@RestController
@RequestMapping("/feedpur")
public class FeedpurController {

    @Autowired
    private com.aquainit.service.IFeedpurService DrugPurService;

    //新增
    @PostMapping("/save") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result save(@RequestBody Feedpur feedingrecords){
        return DrugPurService.save(feedingrecords)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //修改
    @PostMapping("/mod") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean mod(@RequestBody Feedpur feedingrecords){
        return DrugPurService.updateById(feedingrecords);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //新增或修改id存在就修改，不存在就新增
    @PostMapping("/update") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result update(@RequestBody Feedpur feedingrecords){
        return DrugPurService.updateById(feedingrecords)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //删除
    @DeleteMapping("/del")
    public Result del(@RequestParam String id){
        return DrugPurService.removeById(id)?Result.suc():Result.fail();

    }
    @DeleteMapping("/pcdel")
    public Result pcdel(@RequestParam String id){
        QueryWrapper<Feedpur> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("purchasedate",id);

        return DrugPurService.remove(queryWrapper) ? Result.suc() : Result.fail();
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
        LambdaQueryWrapper<Feedpur> lambdaQueryWrapper = new LambdaQueryWrapper<>();

        String searchKeyword = Query.getSearchKeyword();

        // 在这里处理模糊查询逻辑，查询所有列
        // 示例代码：使用 MyBatis 的 LambdaQueryWrapper 进行模糊查询
        lambdaQueryWrapper.like(Feedpur::getPurchasebatchid, searchKeyword)

                .orderByAsc(Feedpur::getPurchasedate);//.orderByDesc是降序




        //mybats分页
        Page<Feedpur> page = new Page();
        page.setCurrent(Query.getPageNum());
        page.setSize(Query.getPageSize());//设置每页显示的数量

//        LambdaQueryWrapper<WaterQualityData> LambdaQueryWrapper = new LambdaQueryWrapper();
//        LambdaQueryWrapper.like(WaterQualityData::getTemperature,temperature);

//        IPage result =  drugService.page(page);
        IPage result =  DrugPurService.page(page,lambdaQueryWrapper);
        System.out.println("total=="+result.getTotal());

        return  Result.suc(result.getRecords(),result.getTotal());
    }
}
