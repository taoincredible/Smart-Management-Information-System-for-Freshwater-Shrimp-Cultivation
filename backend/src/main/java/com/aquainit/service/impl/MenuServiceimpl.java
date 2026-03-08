package com.aquainit.service.impl;


import com.aquainit.dto.Menu;

import com.aquainit.mapper.MenuMapper;

import com.aquainit.service.MenuService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class MenuServiceimpl extends ServiceImpl<MenuMapper, Menu> implements MenuService {
}
