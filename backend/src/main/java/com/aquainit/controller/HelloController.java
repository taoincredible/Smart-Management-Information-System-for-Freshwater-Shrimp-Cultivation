package com.aquainit.controller;

import com.aquainit.common.QueryPageParm;
import com.aquainit.common.Result;
import com.aquainit.dto.WaterQualityData;
import com.aquainit.service.WaterService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.conditions.query.LambdaQueryChainWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;

@RestController
@RequestMapping("/index")
public class HelloController {
    @GetMapping
    public String hello(){
        return "hello zhoutao";
    }
    @Autowired
    private WaterService WaterService;

    @GetMapping("/list")
    public List<WaterQualityData> list(){
        return WaterService.list();
        //return WaterService.listAll();
    }

    //新增
    @PostMapping("/save") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean save(@RequestBody WaterQualityData WaterQualityData){
        return WaterService.save(WaterQualityData);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //修改
    @PostMapping("/mod") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean mod(@RequestBody WaterQualityData WaterQualityData){
        return WaterService.updateById(WaterQualityData);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //新增或修改id存在就修改，不存在就新增
    @PostMapping("/saveOrMod") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean saveOrMod(@RequestBody WaterQualityData WaterQualityData){
        return WaterService.save(WaterQualityData);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //删除
    @GetMapping("/delete") //是一个用于映射HTTP POST请求的注解。具体来说，这个方法将处理路径为"/save"的POST请求
    public boolean delete(Integer id){
        return WaterService.removeById(id);//@RequestBody: 这是Spring注解，表示从HTTP请求的body中提取数据，
        // 并将其转换为Java对象。在这里，它用于将POST请求的body中的数据转换为WaterQualityData对象。
    }
    //查询
    @PostMapping("/listP")
    public List<WaterQualityData> listP(@RequestBody WaterQualityData requestData){
        LambdaQueryWrapper<WaterQualityData> LambdaQueryWrapper = new LambdaQueryWrapper();
        LambdaQueryWrapper.like(WaterQualityData::getTemperature,requestData.getTemperature());//eq是等于,like是模糊
        return WaterService.list(LambdaQueryWrapper);
    }
    //分页,mybats自带方法
    @PostMapping("/listPage")
    public List<WaterQualityData> listPage(@RequestBody QueryPageParm Query){
        System.out.println(Query);
        System.out.println("num=="+Query.getPageNum());
        System.out.println("size=="+Query.getPageSize());

        HashMap param = Query.getParam();
        String temperature= String.valueOf(Double.parseDouble(param.get("temperature").toString()));
//        System.out.println("temperature==" + Double.parseDouble(param.get("temperature").toString()));
        //mybats分页
        Page<WaterQualityData> page = new Page();
        page.setCurrent(Query.getPageNum());
        page.setSize(Query.getPageSize());//设置每页显示的数量

        LambdaQueryWrapper<WaterQualityData> LambdaQueryWrapper = new LambdaQueryWrapper();
        LambdaQueryWrapper.like(WaterQualityData::getTemperature,temperature);

//        IPage result =  WaterService.page(page);
        IPage result =  WaterService.page(page,LambdaQueryWrapper);
        System.out.println("total=="+result.getTotal());

        return  result.getRecords();
    }

    //自定义分页
    @PostMapping("/listPageC")
    public Result listPageC(@RequestBody QueryPageParm Query){
        System.out.println(Query);
        System.out.println("num=="+Query.getPageNum());
        System.out.println("size=="+Query.getPageSize());

        HashMap param = Query.getParam();
        String temperature= String.valueOf(Double.parseDouble(param.get("temperature").toString()));
//        System.out.println("temperature==" + Double.parseDouble(param.get("temperature").toString()));
        //mybats分页
        Page<WaterQualityData> page = new Page();
        page.setCurrent(Query.getPageNum());
        page.setSize(Query.getPageSize());//设置每页显示的数量

        //过滤
        LambdaQueryWrapper<WaterQualityData> LambdaQueryWrapper = new LambdaQueryWrapper();
        LambdaQueryWrapper.like(WaterQualityData::getTemperature,temperature);

        //只分页
//        IPage result =  WaterService.pageC(page);
        //过滤分页
        IPage result =  WaterService.pageCC(page,LambdaQueryWrapper);
        System.out.println("total=="+result.getTotal());

        return  Result.suc(result.getRecords(),result.getTotal());
    }



}
