// WaterQualityDTO.java
package com.aquainit.dto;

import lombok.Data;

@Data
public class WaterQualityDTO {
    private double dissolvedOxygen;
    private double phValue;
    private double temperature;
    private double turbidity;

    // 省略构造函数和getter/setter
}
