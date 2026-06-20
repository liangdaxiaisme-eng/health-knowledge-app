package com.health.knowledge.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.health.knowledge.entity.EmergencyPhone;
import com.health.knowledge.repository.EmergencyPhoneMapper;
import com.health.knowledge.service.EmergencyPhoneService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class EmergencyPhoneServiceImpl extends ServiceImpl<EmergencyPhoneMapper, EmergencyPhone> implements EmergencyPhoneService {

    @Override
    public List<EmergencyPhone> getAllPhones() {
        return list();
    }
}
