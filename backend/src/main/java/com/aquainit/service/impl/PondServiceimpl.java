package com.aquainit.service.impl;

import com.aquainit.dto.Menu;
import com.aquainit.dto.PondManagement;
import com.aquainit.mapper.MenuMapper;
import com.aquainit.mapper.PondMapper;
import com.aquainit.service.MenuService;
import com.aquainit.service.PondService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class PondServiceimpl extends ServiceImpl<PondMapper, PondManagement> implements PondService {
}
