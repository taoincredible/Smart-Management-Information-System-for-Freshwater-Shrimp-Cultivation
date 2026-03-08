package com.aquainit.service.impl;

import com.aquainit.dto.SeedMgm;
import com.aquainit.dto.User;
import com.aquainit.mapper.SeedMgmMapper;
import com.aquainit.mapper.UserMapper;
import com.aquainit.service.SeedMgmService;
import com.aquainit.service.UserService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

@Service
public class UserServiceimpl  extends ServiceImpl<UserMapper, User> implements UserService {
}
