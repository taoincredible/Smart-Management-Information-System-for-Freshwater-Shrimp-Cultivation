// WaterQualityController.java
package com.aquainit.controller;

import com.aquainit.dto.WaterQualityDTO;
import com.aquainit.service.WaterQualityService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("water-quality")
public class WaterQualityController {

    private final WaterQualityService waterQualityService;

    @Autowired
    public WaterQualityController(WaterQualityService waterQualityService) {
        this.waterQualityService = waterQualityService;
    }

    @GetMapping
    public WaterQualityDTO getWaterQualityData() {
        return waterQualityService.getWaterQualityData();
    }
}
