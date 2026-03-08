package com.aquainit.service.impl;

import com.aquainit.dto.DrugPurchase;
import com.aquainit.dto.SeedPur;
import com.aquainit.mapper.DrugPurMapper;
import com.aquainit.mapper.SeedPurMapper;
import com.aquainit.service.DrugPurService;
import com.aquainit.service.SeedPurService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class SeedPurServiceimpl extends ServiceImpl<SeedPurMapper, SeedPur> implements SeedPurService {
}
