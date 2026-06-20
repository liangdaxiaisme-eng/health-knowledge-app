package com.health.knowledge.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.health.knowledge.entity.EmergencyPhone;
import java.util.List;

public interface EmergencyPhoneService extends IService<EmergencyPhone> {
    List<EmergencyPhone> getAllPhones();
}
