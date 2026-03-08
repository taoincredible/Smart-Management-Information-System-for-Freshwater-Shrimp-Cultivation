package com.aquainit.controller;


import com.aquainit.common.QueryPageParm;
import com.aquainit.common.Result;
import com.aquainit.dto.Fishfarm;
import com.aquainit.dto.Pestdiseaserecord;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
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
 * @since 2024-04-11
 */
@RestController
@RequestMapping("/pestdiseaserecord")
public class PestdiseaserecordController {

    @Autowired
    private com.aquainit.service.IPestdiseaserecordService drugService;
    @GetMapping("/list")
    public List<Pestdiseaserecord> list(){
        return drugService.list();
    }

    //新增
    @PostMapping("/save") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result save(@RequestBody Pestdiseaserecord Drugin){
        return drugService.save(Drugin)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //修改
    @PostMapping("/mod") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean mod(@RequestBody Pestdiseaserecord Drugin){
        return drugService.updateById(Drugin);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //新增或修改id存在就修改，不存在就新增
    @PostMapping("/update") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public Result update(@RequestBody Pestdiseaserecord Drugin){
        return drugService.updateById(Drugin)?Result.suc():Result.fail();//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //删除
    @DeleteMapping("/del")
    public Result del(@RequestParam String id){
        return drugService.removeById(id)?Result.suc():Result.fail();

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
        LambdaQueryWrapper<Pestdiseaserecord> lambdaQueryWrapper = new LambdaQueryWrapper<>();

        String searchKeyword = Query.getSearchKeyword();

        // 在这里处理模糊查询逻辑，查询所有列
        // 示例代码：使用 MyBatis 的 LambdaQueryWrapper 进行模糊查询
        lambdaQueryWrapper.like(Pestdiseaserecord::getRecordid, searchKeyword)
                .or().like(Pestdiseaserecord::getPestdiseasetype, searchKeyword)
                .or().like(Pestdiseaserecord::getDissolvedoxygen, searchKeyword)
                .or().like(Pestdiseaserecord::getLiquidlevel, searchKeyword)
                .or().like(Pestdiseaserecord::getTurbidity, searchKeyword)
                .or().like(Pestdiseaserecord::getTemperature, searchKeyword)

                // 添加其他列的模糊查询条件...
                .orderByAsc(Pestdiseaserecord::getRecordid);//.orderByDesc是降序

        //mybats分页
        Page<Pestdiseaserecord> page = new Page();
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
