package com.aquainit.service.impl;

import com.aquainit.dto.DrugPurchase;
import com.aquainit.mapper.DrugPurMapper;
import com.aquainit.service.DrugPurService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class DrugPurServiceImpl extends ServiceImpl<DrugPurMapper, DrugPurchase> implements DrugPurService {
}
