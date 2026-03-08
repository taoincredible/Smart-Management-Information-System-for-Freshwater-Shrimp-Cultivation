// WaterQualityServiceImpl.java
package com.aquainit.service.impl;

import com.aquainit.dto.WaterQualityDTO;
import com.aquainit.service.WaterQualityService;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.Random;

@Service
public class WaterQualityServiceImpl implements WaterQualityService {

    private final Random random = new Random();

    @Override
    public WaterQualityDTO getWaterQualityData() {
        WaterQualityDTO waterQualityDTO = new WaterQualityDTO();
        waterQualityDTO.setDissolvedOxygen(generateRandomValue(5, 10));
        waterQualityDTO.setPhValue(generateRandomValue(6, 8));
        waterQualityDTO.setTemperature(generateRandomValue(20, 30));
        waterQualityDTO.setTurbidity(generateRandomValue(0, 5));
        return waterQualityDTO;
    }

    private double generateRandomValue(double min, double max) {
        return min + (max - min) * random.nextDouble();
    }
}
