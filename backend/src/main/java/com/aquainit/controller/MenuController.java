package com.aquainit.controller;

import com.aquainit.common.Result;
import com.aquainit.dto.Menu;
import com.aquainit.service.MenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/menu")
public class MenuController {
    @Autowired
    private MenuService menuService;
    @GetMapping("/list")
    public Result list(@RequestParam String id){
        List list = menuService.lambdaQuery().like(Menu::getRoles,id).list();
        return Result.suc(list);
    }
}
