
package com.aquainit.dto;

        import com.baomidou.mybatisplus.annotation.TableId;
        import com.baomidou.mybatisplus.annotation.TableName;
        import lombok.Data;

@Data
@TableName("WaterQualityData")
public class WaterQualityData {
    @TableId
    private int recordid;
    private int farmid;
    private String timestamp;
    private float temperature;
    private float ph;
    private float dissolvedoxygen;

    public int getRecordid() {
        return recordid;
    }

    public int getFarmid() {
        return farmid;
    }

    public String getTimestamp() {
        return timestamp;
    }

    public float getTemperature() {
        return temperature;
    }

    public float getPh() {
        return ph;
    }

    public float getDissolvedoxygen() {
        return dissolvedoxygen;
    }

    public void setRecordid(int recordid) {
        this.recordid = recordid;
    }

    public void setFarmid(int farmid) {
        this.farmid = farmid;
    }

    public void setTimestamp(String timestamp) {
        this.timestamp = timestamp;
    }

    public void setTemperature(float temperature) {
        this.temperature = temperature;
    }

    public void setPh(float ph) {
        this.ph = ph;
    }

    public void setDissolvedoxygen(float dissolvedoxygen) {
        this.dissolvedoxygen = dissolvedoxygen;
    }
}
