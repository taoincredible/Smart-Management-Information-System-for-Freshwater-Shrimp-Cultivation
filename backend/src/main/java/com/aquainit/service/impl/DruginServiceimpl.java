package com.aquainit.service.impl;

import com.aquainit.dto.Drugin;
import com.aquainit.mapper.DruginMapper;
import com.aquainit.service.DrugService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class DruginServiceimpl extends ServiceImpl<DruginMapper, Drugin> implements DrugService {
//    @Autowired
//    private DruginMapper druginMapper;
}
