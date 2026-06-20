package com.health.knowledge.controller;

import com.health.knowledge.entity.EmergencyPhone;
import com.health.knowledge.service.EmergencyPhoneService;
import com.health.knowledge.util.Result;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/emergency")
@RequiredArgsConstructor
public class EmergencyPhoneController {

    private final EmergencyPhoneService emergencyPhoneService;

    @GetMapping("/phones")
    public Result<List<EmergencyPhone>> getAllPhones() {
        return Result.success(emergencyPhoneService.getAllPhones());
    }
}
