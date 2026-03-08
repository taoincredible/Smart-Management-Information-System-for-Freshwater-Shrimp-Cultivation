create database AquaDB;
use AquaDB;

-- 水质表
drop table if exists WaterQualityMonitoring;
select * from WaterQualityMonitoring;

-- 创建新表 WaterQualityMonitoringNew
drop table if exists WaterQualityMonitoringNew;
CREATE TABLE IF NOT EXISTS WaterQualityMonitoringNew (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Province TEXT,
    Basin TEXT,
    SectionName TEXT,
    MonitoringTime DATETIME,
    WaterQualityCategory TEXT,
    WaterTemperature TEXT,
    pH TEXT,
    DissolvedOxygen TEXT,
    ElectricalConductivity TEXT,
    Turbidity TEXT,
    PermanganateIndex TEXT,
    AmmoniaNitrogen TEXT,
    TotalPhosphorus TEXT,
    TotalNitrogen TEXT,
    Chlorophyll TEXT,
    AlgaeDensity TEXT,
    StationStatus TEXT,
    pondid VARCHAR(10)
);
select * from WaterQualityMonitoringNew;
-- 复制原表数据五次，保持原有顺序，并修改 MonitoringTime 和添加 pondid 字段
INSERT INTO WaterQualityMonitoringNew (
    Province, Basin, SectionName, MonitoringTime, WaterQualityCategory, 
    WaterTemperature, pH, DissolvedOxygen, ElectricalConductivity, 
    Turbidity, PermanganateIndex, AmmoniaNitrogen, TotalPhosphorus, 
    TotalNitrogen, Chlorophyll, AlgaeDensity, StationStatus
)
SELECT 
    Province, Basin, SectionName, 
    DATE_ADD(MonitoringTime, INTERVAL ((n.n - 1) * 5 + (rn - 1)) DAY) AS MonitoringTime, 
    WaterQualityCategory, WaterTemperature, pH, DissolvedOxygen, ElectricalConductivity, 
    Turbidity, PermanganateIndex, AmmoniaNitrogen, TotalPhosphorus, 
    TotalNitrogen, Chlorophyll, AlgaeDensity, StationStatus
FROM (
    SELECT *, ROW_NUMBER() OVER (ORDER BY MonitoringTime) AS rn
    FROM WaterQualityMonitoring
) AS t
CROSS JOIN 
    (SELECT 1 AS n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5) AS n;


-- 创建一个临时表，将原表的数据按照 SectionName 分组，并为每个分组的数据添加一个新的序列
CREATE TEMPORARY TABLE TempTable AS
SELECT 
    *, 
    ROW_NUMBER() OVER (PARTITION BY SectionName ORDER BY RAND()) AS SectionSequence
FROM 
    WaterQualityMonitoringNew;

-- 清空目标表
TRUNCATE TABLE WaterQualityMonitoringNew;

-- 插入打乱后的数据
INSERT INTO WaterQualityMonitoringNew (
    Province, Basin, SectionName, MonitoringTime, WaterQualityCategory, 
    WaterTemperature, pH, DissolvedOxygen, ElectricalConductivity, 
    Turbidity, PermanganateIndex, AmmoniaNitrogen, TotalPhosphorus, 
    TotalNitrogen, Chlorophyll, AlgaeDensity, StationStatus, pondid
)
SELECT 
    Province, Basin, SectionName, MonitoringTime, WaterQualityCategory, 
    WaterTemperature, pH, DissolvedOxygen, ElectricalConductivity, 
    Turbidity, PermanganateIndex, AmmoniaNitrogen, TotalPhosphorus, 
    TotalNitrogen, Chlorophyll, AlgaeDensity, StationStatus, pondid
FROM 
    TempTable
ORDER BY 
    SectionSequence;

-- 删除临时表
DROP TEMPORARY TABLE IF EXISTS TempTable;

DROP TABLE IF EXISTS WaterQualityMonitoringNew1;
CREATE TABLE IF NOT EXISTS WaterQualityMonitoringNew1 (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Province TEXT,
    Basin TEXT,
    SectionName TEXT,
    MonitoringTime DATETIME,
    WaterQualityCategory TEXT,
    WaterTemperature TEXT,
    pH TEXT,
    DissolvedOxygen TEXT,
    ElectricalConductivity TEXT,
    Turbidity TEXT,
    PermanganateIndex TEXT,
    AmmoniaNitrogen TEXT,
    TotalPhosphorus TEXT,
    TotalNitrogen TEXT,
    Chlorophyll TEXT,
    AlgaeDensity TEXT,
    StationStatus TEXT,
    pondid VARCHAR(10)
);
select * from WaterQualityMonitoringNew1;
drop procedure if exists InsertWaterQualityData;
DELIMITER //

CREATE PROCEDURE InsertWaterQualityData()
BEGIN
    SET @start_date = '2021-07-05 00:00:00';
    SET @end_date = '2024-04-03 00:00:00';
    SET @current_date = @start_date;
    SET @current_pondid = 'pond01';

    WHILE @current_date < @end_date DO
        INSERT INTO WaterQualityMonitoringNew1 (Province, Basin, SectionName, MonitoringTime, WaterQualityCategory, WaterTemperature, pH, DissolvedOxygen, ElectricalConductivity, Turbidity, PermanganateIndex, AmmoniaNitrogen, TotalPhosphorus, TotalNitrogen, Chlorophyll, AlgaeDensity, StationStatus, pondid)
        SELECT Province, Basin, SectionName, MonitoringTime, WaterQualityCategory, WaterTemperature, pH, DissolvedOxygen, ElectricalConductivity, Turbidity, PermanganateIndex, AmmoniaNitrogen, TotalPhosphorus, TotalNitrogen, Chlorophyll, AlgaeDensity, StationStatus, @current_pondid
        FROM WaterQualityMonitoringNew
        LIMIT 24;

        SET @current_date = DATE_ADD(@current_date, INTERVAL 1 DAY);
        SET @current_pondid = CONCAT('pond', LPAD(CAST(SUBSTRING(@current_pondid FROM 5) + 1 AS CHAR), 2, '0'));
    END WHILE;
END//

DELIMITER ;

call InsertWaterQualityData();
CREATE TEMPORARY TABLE TempTable AS
SELECT *,
       (@row_number := CASE WHEN @prev_pondid = pondid THEN @row_number + 1 ELSE 1 END) AS row_number1,
       (@prev_pondid := pondid) AS dummy
FROM WaterQualityMonitoringNew1
CROSS JOIN (SELECT @row_number1 := 0, @prev_pondid := '') AS vars
ORDER BY pondid, MonitoringTime;

UPDATE WaterQualityMonitoringNew1 AS t1
JOIN TempTable AS t2 ON t1.ID = t2.ID
SET t1.MonitoringTime = TIMESTAMPADD(HOUR, t2.row_number1 - 1, '2021-07-05 00:00:00');

DROP TEMPORARY TABLE IF EXISTS TempTable;









-- 天气表
drop table if exists WeatherData;
select * from WeatherData;


drop table if exists culturist;
CREATE TABLE culturist (
    PersonID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Gender VARCHAR(10),
    Age INT,
    Major VARCHAR(50),
    Education VARCHAR(50),
    Department VARCHAR(50),
    Position VARCHAR(50),
    WorkExperience INT
);
select * from culturist;
INSERT INTO culturist (PersonID,Name, Gender, Age, Major, Education, Department, Position, WorkExperience)
VALUES
  ('p01','陈阿美', '男', 40, '水产养殖', '博士', '养殖部', '首席养殖专家', 15),
('p02','王彬', '男', 25, '水产养殖', '博士', '养殖部', '首席养殖专家', 15),
('p03','李丽', '女', 28, '水产养殖', '博士', '市场部', '市场总监', 12),
('p04','张强', '女', 32, '兽医学', '博士', '养殖部', '养殖技术总监', 18),
('p05','刘明', '男', 28, '兽医学', '博士', '养殖部', '兽医专家', 55),
('p06','陈娟', '男', 30, '农学', '博士', '养殖部', '农学专家', 58),
('p07','杨平', '男', 29, '植物学', '博士', '养殖部', '植物学专家', 45),
('p08','黄明', '男', 31, '酿酒工程', '本科', '酿酒部', '酿酒师', 30),
('p09','赵红', '男', 28, '土壤学', '硕士', '养殖部', '土壤学专家', 52),
('p10','周丽', '女', 29, '食品科学与工程', '硕士', '食品部', '食品科学家', 48),
('p11','孙刚', '男', 30, '畜牧兽医', '博士', '养殖部', '畜牧专家', 55),
('p12','郑芳', '女', 28, '农业经济学', '博士', '市场部', '市场经理', 40),
('p13','王龙', '男', 32, '水产养殖', '博士', '财务部', '财务总监', 20),
('p14','李秀芳', '女', 30, '农业经济管理', '博士', '人力资源部', '人力资源总监', 17),
('p15','张丽华', '女', 29, '养殖学', '本科', '养殖部', '养殖员', 5),
('p16','陈红', '女', 28, '农业经济管理', '硕士', '市场部', '市场专员', 4),
('p17','刘明', '男', 30, '农学', '本科', '财务部', '财务分析师', 8),
('p18','周丽', '女', 29, '人力资源', '硕士', '人力资源部', '人力资源经理', 7),
('p19','孙强', '女', 28, '农学', '本科', '养殖部', '养殖员', 3),
('p20','吴明', '男', 28, '农学', '博士', '养殖部', '水稻专家', 60),
('p21','郑敏', '女', 32, '园艺学', '博士', '养殖部', '花卉专家', 50),
('p22','王娟', '男', 30, '生物学', '博士', '养殖部', '兽医专家', 55),
('p23','赵红', '女', 28, '植物学', '博士', '养殖部', '植物学专家', 45),
('p25','李明华', '男', 35, '水产养殖', '博士', '养殖部', '养殖技术总监', 18),
('p26','刘红梅', '女', 33, '兽医学', '博士', '养殖部', '兽医专家', 55),
('p27','周云飞', '男', 31, '农学', '博士', '养殖部', '农学专家', 58),
('p28','赵晓华', '男', 29, '植物学', '博士', '养殖部', '植物学专家', 45),
('p29','吴丽丽', '男', 33, '酿酒工程', '本科', '酿酒部', '酿酒师', 30),
('p30','孙小红', '男', 28, '土壤学', '硕士', '养殖部', '土壤学专家', 52),
('p31','郑燕', '女', 30, '食品科学与工程', '硕士', '食品部', '食品科学家', 48),
('p32','王建华', '男', 32, '畜牧兽医', '博士', '养殖部', '畜牧专家', 55),
('p33','张小霞', '女', 29, '农业经济学', '博士', '市场部', '市场经理', 40),
('p34','李小龙', '男', 35, '水产养殖', '博士', '财务部', '财务总监', 20),
('p35','周秀英', '女', 33, '农业经济管理', '博士', '人力资源部', '人力资源总监', 17),
('p36','孙明明', '女', 32, '养殖学', '本科', '养殖部', '养殖员', 5),
('p37','郑小红', '女', 31, '农业经济管理', '硕士', '市场部', '市场专员', 4),
('p38','王小飞', '男', 35, '农学', '本科', '财务部', '财务分析师', 8),
('p39','吴丽', '女', 33, '人力资源', '硕士', '人力资源部', '人力资源经理', 7),
('p40','孙小强', '女', 32, '农学', '本科', '养殖部', '养殖员', 3),
('p41','郑小明', '男', 35, '农学', '博士', '养殖部', '水稻专家', 60),
('p42','王敏', '女', 32, '园艺学', '博士', '养殖部', '花卉专家', 50),
('p43','李明', '男', 30, '生物学', '博士', '养殖部', '兽医专家', 55),
('p44','赵燕', '女', 32, '植物学', '博士', '养殖部', '植物学专家', 45);



drop table if exists equipmentmenu;
create table equipmentmenu(
    id VARCHAR(15) PRIMARY KEY,
    label VARCHAR(50) NOT NULL COMMENT '菜单标题',
    level int,
    ParentID VARCHAR(15) COMMENT '父菜单ID，用于关联子菜单'
  
    );
    select * from equipmentmenu;
INSERT INTO equipmentmenu (ID,label, level, ParentID) VALUES('1','设备管理',1,NULL),('dto1','投饵机',2,'1'), ('item1','投饵机维修保养信息',3,'dto1'),
 ('dto2','增氧机',2,'1'), ('item2','增氧机维修保养信息',3,'dto2');
    
    
-- 创建 Menu 表
drop table if exists Menu;
CREATE TABLE Menu (
    MenuID INT PRIMARY KEY AUTO_INCREMENT COMMENT '菜单ID',
    Title VARCHAR(50) NOT NULL COMMENT '菜单标题',
    Icon VARCHAR(50) COMMENT '菜单图标',
    IndexPath VARCHAR(50) NOT NULL COMMENT '菜单路径',
    Roles VARCHAR(5) NOT NULL COMMENT '权限，0表示管理员，1表示养殖员',
    level int,
    ParentID INT COMMENT '父菜单ID，用于关联子菜单',
    FOREIGN KEY (ParentID) REFERENCES Menu(MenuID)
);
select * from Menu;
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('首页', 'el-icon-video-camera', 'base', '0', 1,NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles,level,ParentID) VALUES ('养殖监控', 'el-icon-video-camera', 'index', '1', 1,NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles,level, ParentID) VALUES ('养殖户板块', 'el-icon-odometer', 'table', '0', 1,NULL);

INSERT INTO Menu (Title, Icon, IndexPath, Roles,level, ParentID) VALUES ('养殖场基本信息', NULL, 'farm', '0', 2,3);
INSERT INTO Menu (Title, Icon, IndexPath, Roles,level, ParentID) VALUES ('培训信息记录', NULL, 'train', '0', 2,3);
INSERT INTO Menu (Title, Icon, IndexPath, Roles,level,ParentID) VALUES ('生产管理', 'el-icon-video-camera', 'index', '1', 1,NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('虾塘管理', NULL, 'pond', '1', 2,6);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('操作管理', NULL, 'operation', '1', 2,6);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('进出池记录', NULL, 'in_out_pool', '1', 3,6);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('投喂记录', NULL, 'feeding', '1', 3,8);
INSERT INTO Menu (Title, Icon, IndexPath, Roles,level, ParentID) VALUES ('用药记录', NULL, 'medication', '1', 3,8);
INSERT INTO Menu (Title, Icon, IndexPath, Roles,level, ParentID) VALUES ('换水操作', NULL, 'water_change', '1', 3,8);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('收获操作', NULL, 'harvesting', '1', 3,8);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('养殖计划', NULL, 'breeding_plan', '1', 2,6);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('年终总结', NULL, 'summary', '1', 2,6);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('基础管理', 'el-icon-set-up', 'basic_management', '1', 1,NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('苗种管理', NULL, 'seedling_management', '1', 2,6);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('药品管理', NULL, 'drugtree', '1',2,16);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('饲料管理', NULL, 'feed_management', '1', 2,16);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('进货管理', 'el-icon-truck', 'purchase_management', '1',1, NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('苗种进货', NULL, 'seedling_purchase', '3',2,20);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('药品进货', NULL, 'drug_purchase', '1', 2,20);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('饲料进货', NULL, 'feed_purchase', '1', 2,20);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('设备管理', 'el-icon-data-line', 'mymap', '1',1, NULL);

INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('投饵机管理', NULL, 'feeder', '1', 2,24);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('投饵机维修保养记录', NULL, 'feederitems', '1', 2,24);

INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('增氧机管理', NULL, 'oxygenmachine', '1', 2,24);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('增氧机维修报修记录', NULL, 'oxygenmachineitems', '1', 2,24);


INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('环境监测', 'el-icon-pie-chart', 'environment_monitoring', '1',1, NULL);

INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('水质预警参数设置', NULL, 'setting', '1', 2,29);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('病虫害监测记录', NULL, 'disease_pest_monitoring', '1', 2,29);

INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('水质信息记录', NULL, 'sensor_records', '1', 2,29);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('天气信息记录', NULL, 'environmental_forecast', '1', 2,29);

INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('监控大屏', 'el-icon-s-platform', 'monitoring', '0',1, NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('签约管理', 'el-icon-connection', 'contract', '0',1, NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('采购订单管理', 'el-icon-s-order', 'orders', '0',1, NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('质检管理', 'el-icon-document-checked', 'Quality', '0',1, NULL);


INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('知识库模块', 'el-icon-folder-opened', 'knowledge_base', '01',1, NULL);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('AI助手水精灵', NULL, 'expert_consultation', '01', 2,38);
INSERT INTO Menu (Title, Icon, IndexPath, Roles, level,ParentID) VALUES ('知识库', NULL, 'case_based_reasoning', '01', 2,38);


drop table if exists fishfarm;
CREATE TABLE fishfarm (
    farmid VARCHAR(15) ,
    companyname VARCHAR(100) NOT NULL,
    location  VARCHAR(30),
    basicinfo TEXT,
    phonenumber VARCHAR(20),
    legalrepresentative VARCHAR(50),
    address TEXT,
    userid VARCHAR(30) PRIMARY KEY,
    totalponds INT,
    totalpondarea DECIMAL(10, 2),
    useraccount VARCHAR(100)
);
select * from fishfarm;
INSERT INTO fishfarm (farmid, companyname, location,basicinfo, phonenumber, legalrepresentative, address, userid, totalponds, totalpondarea,useraccount)
VALUES
('farm001', '浙江金华', '120.170131, 30.543659','专业从事青虾养殖的水产养殖公司，致力于提供新鲜优质的青虾产品。', '123-456-7890', '管理员蒋总', '市区街123号', 'user001', 5, 120.50,'admin'),
('farm002', '江苏镇江', '119.51, 31.96','以清澈水质养殖青虾为主，推崇绿色养殖理念，打造独特口感的水产品。', '987-654-3210', '养殖员小龙', '新区路456号', 'user002', 8, 200.75,'zhoutao2'),
('farm003', '安徽宣州', '118.72,30.84','为本地市场提供新鲜的青虾和虹彩虾产品，秉持健康养殖和可持续发展。', '555-123-4567', '养殖员小蒋', '村庄街789号', 'user003', 10, 300.25,'xiaojiang'),
('farm004', '江苏无锡', '120.311889,31.491064','主要从事清水养殖青虾业务，注重水质管理和养殖技术创新。', '111-222-3333', '养殖员小马', '湖边路10号', 'user004', 6, 150.30,'xiaoma'),
('farm005', '江苏常州', '119.974092,31.811313','致力于生产优质的青虾和淡水虾类产品，追求养殖和环保的平衡。', '666-777-8888', '刘东', '河畔街20号', 'user005', 12, 250.50,'qiangdong'),
('farm006', '浙江绍兴', '120.582886,30.051549','专注于高端青虾养殖与供应，打造品牌青虾产品。', '999-888-7777', '杨庆', '湖滨大道30号', 'user006', 15, 400.00,'yuanqin'),
('farm007', '浙江长兴', '119.911212,31.026962','专业从事各类清水青虾养殖，致力于提供健康、优质的水产品。', '333-444-5555', '陈任桥', '河畔路40号', 'user007', 8, 180.75,'tianqiao'),
('farm008', '江苏南京','118.796624,32.059344', '以养殖优质青虾为主，秉承传统工艺和绿色养殖理念。', '888-999-0000', '许印', '湖心岛1号', 'user008', 10, 220.30,'jiayin'),
('farm009', '安徽巢湖', '117.890236,31.624464','集中力量发展清水青虾养殖事业，打造本地青虾产业品牌。', '555-666-7777', '丁安', '水产路50号', 'user009', 6, 120.50,'dinglei'),
('farm010', '安徽芜湖', '118.433065,31.352614','致力于高端清水青虾的养殖和销售，产品远销国内外市场。', '111-222-3333', '雷哈', '滨湖大道60号', 'user010', 12, 250.80,'leijun'),
('farm011', '浙江嘉兴', '120.755623,30.746814','以新鲜清水青虾养殖为主，引进先进的养殖技术和管理经验。', '777-888-9999', '胡歌看', '海滨路70号', 'user011', 15, 300.50,'huge'),
('farm012', '浙江德清','120.210792,30.246026', '打造清澈水质的青虾品牌，提供可持续发展的水产养殖服务。', '444-555-6666', '养殖员小周', '渔人岛80号', 'user012', 20, 400.00,'zhoutao');

select * from fishfarm;
-- 用户表
drop table if exists User;
CREATE TABLE User (
    UserID VARCHAR(20) PRIMARY KEY COMMENT '用户ID',
    UserName VARCHAR(50) NOT NULL COMMENT '用户名',
    Password VARCHAR(100) NOT NULL COMMENT '密码',
    FullName VARCHAR(100) COMMENT '用户全名',
    Email VARCHAR(100) COMMENT '电子邮件',
    PhoneNumber VARCHAR(20) COMMENT '电话号码',
    Rolename VARCHAR(20) COMMENT '用户角色（例如：管理员0、养殖员1等）',
    CreatedAt DATETIME COMMENT '创建时间',
    UpdatedAt DATETIME COMMENT '更新时间',
    PhotoURL VARCHAR(100) COMMENT '照片地址',
    city VARCHAR(20)
);
select * from User;
-- 插入用户数据
INSERT INTO User (UserID, UserName, Password, FullName, Email, PhoneNumber, Rolename, CreatedAt, UpdatedAt,PhotoURL,city)
VALUES
('user001', 'admin', '123', '管理员蒋总', 'admin@example.com', '18768201387', '0', NOW(), NOW(),'zt.jpg',''),
('user012', 'zhoutao', '123', '养殖员小周', '2529808965@qq.com', '987654321', '1', NOW(), NOW(),'zt.jpg','德清县'),
('user003', 'xiaojiang', '123', '小蒋', '2658520972@qq.com', '987654321', '1', NOW(), NOW(),'zt.jpg','宣州区'),
('user004', 'xiaoma', '123', '养殖员小马', 'admin2@example.com', '123456789', '1', NOW(), NOW(),'zt.jpg','嘉兴市');



-- 气象数据表
drop table if exists WeatherData;
CREATE TABLE WeatherData (
    RecordID INT PRIMARY KEY AUTO_INCREMENT, -- 记录ID
    FarmID INT,                             -- 养殖场ID
    Timestamp TIMESTAMP,                    -- 检测时间
    Temperature DECIMAL(5,2),               -- 温度
    Humidity DECIMAL(5,2),                  -- 湿度
    WindSpeed DECIMAL(5,2),                 -- 风速
    FOREIGN KEY (FarmID) REFERENCES User(UserID)  -- 外键关联到用户表
);

-- 养殖设备种类表
drop table if exists DeviceTypes;
CREATE TABLE IF NOT EXISTS DeviceTypes (
    TypeID varchar(15) PRIMARY KEY ,         -- 类型ID，主键，自增
    TypeName VARCHAR(50) NOT NULL                  -- 类型名称，非空
);

-- 插入一些设备类型的示例数据
INSERT INTO DeviceTypes (TypeID,TypeName) VALUES
    ('DevicetpA1','水温传感器'),
    ('DevicetpA2','pH传感器'),
    ('DevicetpA3','溶解氧传感器'),
    ('DevicetpA4','浊度传感器'),
    ('DevicetpA5','增氧泵'),
    ('DevicetpA6','远程投料机'),
    ('DevicetpA7','增氧机'),
    ('DevicetpA8','远程热泵'),
    ('DevicetpA9','远程灯光'),
    ('DevicetpA10','视频监控');

    
drop table if exists aerationmachine;
CREATE TABLE aerationmachine (
    id VARCHAR(15) PRIMARY KEY,
    equipmenttype VARCHAR(55) NOT NULL,
    brand VARCHAR(55),
    model VARCHAR(55),
    pondid VARCHAR(15),
    aerationarea DECIMAL(10, 2),
    power INT,
    voltage INT,
    manufacturingdate DATE
);
INSERT INTO aerationmachine (id, equipmenttype, brand, model, pondid, aerationarea, power, voltage, manufacturingdate)
VALUES ('p01', '养虾增氧机', 'Yamaha', 'Model-X', 'pond01', 25.5, 100, 220, '2023-01-15'),
       ('p02', '养虾增氧机', 'Honda', 'Model-Y', 'pond02', 30.2, 120, 220, '2023-02-20'),
       ('p03', '养虾增氧机', 'Toyota', 'Model-Z', 'pond03', 28.8, 110, 220, '2023-03-25'),
       ('p04', '养虾增氧机', 'Mitsubishi', 'Model-W', 'pond04', 26.0, 105, 220, '2023-04-30'),
       ('p05', '养虾增氧机', 'Nissan', 'Model-V', 'pond05', 27.3, 115, 220, '2023-05-05'),
       ('p06', '养虾增氧机', 'Subaru', 'Model-U', 'pond06', 29.6, 125, 220, '2023-06-10'),
       ('p07', '养虾增氧机', 'Suzuki', 'Model-T', 'pond07', 24.8, 95, 220, '2023-07-15'),
       ('p08', '养虾增氧机', 'Hyundai', 'Model-S', 'pond08', 22.1, 85, 220, '2023-08-20'),
       ('p09', '养虾增氧机', 'Kia', 'Model-R', 'pond09', 21.5, 80, 220, '2023-09-25'),
       ('p10', '养虾增氧机', 'Chevrolet', 'Model-Q', 'pond10', 23.7, 90, 220, '2023-10-30'),
       ('p11', '养虾增氧机', 'Ford', 'Model-P', 'pond11', 25.9, 100, 220, '2023-11-05'),
       ('p12', '养虾增氧机', 'Chrysler', 'Model-O', 'pond12', 27.2, 110, 220, '2023-12-10'),
       ('p13', '养虾增氧机', 'Audi', 'Model-N', 'pond13', 28.4, 115, 220, '2024-01-15'),
       ('p14', '养虾增氧机', 'BMW', 'Model-M', 'pond14', 29.6, 125, 220, '2024-02-20'),
       ('p15', '养虾增氧机', 'Mercedes-Benz', 'Model-L', 'pond15', 30.8, 130, 220, '2024-03-25'),
       ('p16', '养虾增氧机', 'Volvo', 'Model-K', 'pond16', 26.5, 105, 220, '2024-04-30'),
       ('p17', '养虾增氧机', 'Porsche', 'Model-J', 'pond17', 24.3, 95, 220, '2024-05-05'),
       ('p18', '养虾增氧机', 'Lexus', 'Model-I', 'pond18', 22.7, 85, 220, '2024-06-10'),
       ('p19', '养虾增氧机', 'Infiniti', 'Model-H', 'pond19', 21.2, 80, 220, '2024-07-15'),
       ('p20', '养虾增氧机', 'Jaguar', 'Model-G', 'pond20', 23.9, 90, 220, '2024-08-20');

select * from aerationmachine;

    select * from aerationmachineitems;
drop table if exists aerationmachineitems;
CREATE TABLE aerationmachineitems (
recordid VARCHAR(25),
   id VARCHAR(15) PRIMARY KEY,
    equipmentname VARCHAR(55) NOT NULL,
     brand VARCHAR(255),
    model VARCHAR(255),
    maintenancetime DATE,
    maintenancecontent TEXT,
    repairtime DATE,
    repaircontent TEXT,
    responsibleperson VARCHAR(55)
);
-- 插入一些数据
INSERT INTO aerationmachineitems (recordid, id, equipmentname, brand, model, maintenancetime, maintenancecontent, repairtime, repaircontent, responsibleperson)
VALUES 
('2024041701', 'p01', 'Yamaha', 'BrandX', 'Model-X', '2024-04-22', '检查传感器工作状态', NULL, '控制面板故障', '小周'),
('2024041702', 'p02', 'Sony', 'BrandY', 'Model-Y', '2024-04-20', '清洁和润滑齿轮和传动系统', '2024-04-21', '电机故障', '小周'),
('2024041703', 'p03', 'Panasonic', 'BrandZ', 'Model-Z', '2024-04-18', '检查和更换润滑油', NULL, '机械故障', '小周'),
('2024041704', 'p04', 'Toshiba', 'BrandX', 'Model-X', '2024-04-16', '清理电机风扇和冷却系统', '2024-04-17', '齿轮损坏', '小周'),
('2024041705', 'p05', 'LG', 'BrandY', 'Model-Y', '2024-04-14', '检查电路连接和控制面板状态', NULL, '润滑油漏', '小周'),
('2024041706', 'p06', 'Samsung', 'BrandZ', 'Model-Z', '2024-04-12', '清洁和维护投饵器和投饵系统', '2024-04-13', '电机故障', '小周'),
('2024041707', 'p07', 'Yamaha', 'BrandX', 'Model-X', '2024-04-10', '检查部件磨损情况', NULL, '控制面板故障', '小周'),
('2024041708', 'p08', 'Sony', 'BrandY', 'Model-Y', '2024-04-08', '系统性能测试', '2024-04-09', '按钮失灵', '小周'),
('2024041709', 'p09', 'Panasonic', 'BrandZ', 'Model-Z', '2024-04-06', '其他保养内容', NULL, '机械故障', '小周'),
('2024041710', 'p10', 'Toshiba', 'BrandX', 'Model-X', '2024-04-04', '检查传感器工作状态', '2024-04-05', '电机故障', '小周'),
('2024041711', 'p11', 'LG', 'BrandY', 'Model-Y', '2024-04-02', '检查和更换润滑油', NULL, '齿轮损坏', '小周'),
('2024041712', 'p12', 'Samsung', 'BrandZ', 'Model-Z', '2024-03-31', '清洁和润滑齿轮和传动系统', '2024-04-01', '电机故障', '小周'),
('2024041713', 'p13', 'Yamaha', 'BrandX', 'Model-X', '2024-03-29', '检查电路连接和控制面板状态', NULL, '机械故障', '小周'),
('2024041714', 'p14', 'Sony', 'BrandY', 'Model-Y', '2024-03-27', '清理电机风扇和冷却系统', '2024-03-28', '润滑油漏', '小周'),
('2024041715', 'p15', 'Panasonic', 'BrandZ', 'Model-Z', '2024-03-25', '检查部件磨损情况', NULL, '控制面板故障', '小周'),
('2024041716', 'p16', 'Toshiba', 'BrandX', 'Model-X', '2024-03-23', '清洁和维护投饵器和投饵系统', '2024-03-24', '按钮失灵', '小周'),
('2024041717', 'p17', 'LG', 'BrandY', 'Model-Y', '2024-03-21', '系统性能测试', '2024-03-22', '机械故障', '小周'),
('2024041718', 'p18', 'Samsung', 'BrandZ', 'Model-Z', '2024-03-19', '其他保养内容', NULL, '电机故障', '小周'),
('2024041719', 'p19', 'Yamaha', 'BrandX', 'Model-X', '2024-03-17', '检查传感器工作状态', '2024-03-18', '齿轮损坏', '小周'),
('2024041720', 'p20', 'Sony', 'BrandY', 'Model-Y', '2024-03-15', '检查和更换润滑油', NULL, '电机故障', '小周');




drop table if exists FeederMachine;
CREATE TABLE FeederMachine (
	
    id VARCHAR(15) PRIMARY KEY,
    equipmenttype VARCHAR(255),
    brand VARCHAR(255),
    model VARCHAR(255),
    bincapacity DECIMAL(10, 2),
    maxfeedrate DECIMAL(10, 2),
    feedingarea DECIMAL(10, 2),
    feedsectorangle DECIMAL(10, 2),
    power DECIMAL(10, 2),
    voltage INT,
    manufacturingdate DATE
);
INSERT INTO FeederMachine (id,equipmenttype, brand, model, bincapacity, maxfeedrate, feedingarea, feedsectorangle, power, voltage, manufacturingdate) 
VALUES 
('p01','全自动投饵机', 'ABC', '型号123', 100, 50, 20, 120, 500, 220, '2022-01-01'),
('p02','半自动投饵机', 'XYZ', '型号456', 75, 30, 15, 90, 300, 110, '2022-02-15'),
('p03','智能投饵机', '123公司', '型号789', 150, 80, 25, 150, 700, 240, '2022-03-10'),
('p04','全自动投饵机', 'ABC', '型号123', 100, 50, 20, 120, 500, 220, '2022-01-01'),
('p05','半自动投饵机', 'XYZ', '型号456', 75, 30, 15, 90, 300, 110, '2022-02-15'),
('p06','智能投饵机', '123公司', '型号789', 150, 80, 25, 150, 700, 240, '2022-03-10'),
('p07','全自动投饵机', 'ABC', '型号123', 100, 50, 20, 120, 500, 220, '2022-01-01'),
('p08','半自动投饵机', 'XYZ', '型号456', 75, 30, 15, 90, 300, 110, '2022-02-15'),
('p09','智能投饵机', '123公司', '型号789', 150, 80, 25, 150, 700, 240, '2022-03-10'),
('p10','全自动投饵机', 'ABC', '型号123', 100, 50, 20, 120, 500, 220, '2022-01-01'),
('p11','半自动投饵机', 'XYZ', '型号456', 75, 30, 15, 90, 300, 110, '2022-02-15'),
('p12','智能投饵机', '123公司', '型号789', 150, 80, 25, 150, 700, 240, '2022-03-10');
select * from FeederMachine;

-- 投饵机维修保养
select * from feedermaintenance;
drop table if exists feedermaintenance;
CREATE TABLE feedermaintenance (
	recordid VARCHAR(20),
   id VARCHAR(15) PRIMARY KEY,
    equipmentname VARCHAR(55) NOT NULL,
    maintenancetime DATE,
    maintenancecontent TEXT,
    repaircontent TEXT,
    responsibleperson VARCHAR(55)
);
INSERT INTO feedermaintenance (recordid,id, equipmentname, maintenancetime, maintenancecontent, repaircontent, responsibleperson)
VALUES('2024041703', 'p03', '智能投饵机', '2024-04-22', '检查和更换润滑油', '齿轮损坏', '小周'),
       ('2024041704', 'p04', '全自动投饵机', '2024-04-20', '清洁和润滑齿轮和传动系统', '控制面板故障', '小周'),
       ('2024041705', 'p05', '半自动投饵机', '2024-04-19', '清理和维护投饵器和投饵系统', '电路故障', '小周'),
       ('2024041706', 'p06', '智能投饵机', '2024-04-25', '系统性能测试', '传感器故障', '小周'),
       ('2024041707', 'p07', '全自动投饵机', '2024-04-23', '检查电路连接和控制面板状态', '润滑油漏', '小周'),
       ('2024041708', 'p08', '半自动投饵机', '2024-04-21', '检查部件磨损情况', '按钮失灵', '小周'),
       ('2024041709', 'p09', '智能投饵机', '2024-04-17', '检查和紧固连接线和电线', '其他维修内容', '小周'),
       ('2024041710', 'p10', '全自动投饵机', '2024-04-16', '清理电机风扇和冷却系统', '齿轮损坏', '小周'),
       ('2024041711', 'p11', '半自动投饵机', '2024-04-15', '清洁和润滑齿轮和传动系统', '机械故障', '小周'),
       ('2024041712', 'p12', '智能投饵机', '2024-04-14', '检查和更换润滑油', '电路故障', '小周'),
       ('2024041713', 'p13', '全自动投饵机', '2024-04-13', '检查电路连接和控制面板状态', '电机故障', '小周'),
       ('2024041714', 'p14', '半自动投饵机', '2024-04-12', '清理和维护投饵器和投饵系统', '润滑油漏', '小周'),
       ('2024041715', 'p15', '智能投饵机', '2024-04-11', '系统性能测试', '控制面板故障', '小周'),
       ('2024041716', 'p16', '全自动投饵机', '2024-04-10', '检查部件磨损情况', '传感器故障', '小周'),
       ('2024041717', 'p17', '半自动投饵机', '2024-04-09', '清理电机风扇和冷却系统', '按钮失灵', '小周'),
       ('2024041718', 'p18', '智能投饵机', '2024-04-08', '检查和紧固连接线和电线', '其他维修内容', '小周'),
       ('2024041719', 'p19', '全自动投饵机', '2024-04-07', '清理和润滑齿轮和传动系统', '齿轮损坏', '小周'),
       ('2024041720', 'p20', '半自动投饵机', '2024-04-06', '检查和更换润滑油', '机械故障', '小周'),
       ('2024041721', 'p21', '智能投饵机', '2024-04-05', '检查电路连接和控制面板状态', '电路故障', '小周'),
       ('2024041722', 'p22', '全自动投饵机', '2024-04-04', '清理和维护投饵器和投饵系统', '润滑油漏', '小周');



drop table if exists DeviceManagement;
CREATE TABLE IF NOT EXISTS DeviceManagement (
    DeviceID  varchar(10)  PRIMARY KEY,         -- 设备ID，主键，自增
    DeviceName VARCHAR(100) NOT NULL,                -- 设备名称，非空
    TypeID  varchar(15) ,                                     -- 设备类型ID，外键，关联设备种类表的TypeID
    Quantity INT DEFAULT 1,                          -- 设备数量，默认为1
    InstallationLocation VARCHAR(255),               -- 安装位置
    PurchaseDate DATE,                               -- 购买日期
    Manufacturer VARCHAR(100),                       -- 制造商
    WarrantyExpirationDate DATE,                     -- 保修截止日期
    MaintenanceCycle INT,                            -- 维护周期（以天为单位）
    LastMaintenanceDate DATE,                        -- 上次维护日期
    Status VARCHAR(20) DEFAULT 'Active',             -- 设备状态，默认为激活
    Description TEXT,                                -- 设备描述
    FOREIGN KEY (TypeID) REFERENCES DeviceTypes(TypeID)
);

-- 插入一些设备管理的示例数据
INSERT INTO DeviceManagement (DeviceID,DeviceName, TypeID, Quantity, InstallationLocation, PurchaseDate, Manufacturer, WarrantyExpirationDate, MaintenanceCycle, LastMaintenanceDate, Status, Description)
VALUES
    ('Device01','水温传感器1', 'DevicetpA1', 2, '位置A', '2022-01-01', '制造商A', '2023-01-01', 30, '2022-12-01', 'Active', '描述A'),
    ('Device02','水温传感器2','DevicetpA1', 1, '位置B', '2022-02-01', '制造商B', '2023-02-01', 30, '2022-11-01', 'Inactive', '描述B');
    -- 添加更多设备的示例数据


-- 养殖设备状态表
drop table if exists EquipmentStatus;
CREATE TABLE EquipmentStatus (
    RecordID INT PRIMARY KEY AUTO_INCREMENT, -- 记录ID
    FarmID INT,                             -- 养殖场ID
    Timestamp TIMESTAMP,                    -- 检测时间
    EquipmentName VARCHAR(255),             -- 设备名称
    Status VARCHAR(50),                     -- 运行状态
    FOREIGN KEY (FarmID) REFERENCES User(UserID)  -- 外键关联到用户表
);

select * from EquipmentStatus;
-- 养殖计划表

DROP TABLE IF EXISTS FarmingPlan;
CREATE TABLE IF NOT EXISTS FarmingPlan (
   PlanID VARCHAR(20) PRIMARY KEY,          -- 计划ID
    PondID VARCHAR(200),                      -- 虾塘ID，关联虾塘管理表的虾塘ID
    PlanDate DATETIME,                        -- 开始日期
    roleName VARCHAR(20),                     -- 角色名称
    EndDate DATETIME,                         -- 结束日期
    PlanType VARCHAR(20),                     -- 计划类型
    MethodOrDescription TEXT,                 -- 使用的具体方式或描述
    IntervalDays INT,  
    state VARCHAR(20),-- 间隔天数
    Material VARCHAR(100),                    -- 物料
    MaterialUsage VARCHAR(200),                       -- 用料描述
    size int,
    specification VARCHAR(20),
    feedingunit  VARCHAR(20)
    /*FOREIGN KEY (PondID) REFERENCES PondManagement(PondID) -- 外键关联到虾塘管理表*/
);

select * from FarmingPlan;


-- 插入模拟数据
INSERT INTO FarmingPlan (PlanID, PlanDate, roleName, EndDate, PlanType, MethodOrDescription, IntervalDays,state)
VALUES
('20231101A',  '2023-11-01', 'Administrator', '2023-11-03', '整塘', '加固池埂，堵塞漏洞，消除过多的淤泥', 2,'未完成'),
('20231104B',  '2023-11-04', 'Administrator', '2023-11-14', '晒塘', '晒塘要求晒至塘底全面发白、干硬开裂，若遇阴雨天气，则要适当延长晒塘时间', 10,'未完成'),
('20231115C',  '2023-11-15', 'Administrator', '2023-11-15', '进水', '种草时池水深不能超过50cm', 1,'未完成'),
('20231117D',  '2023-11-15', 'Administrator', '2023-11-17', '水草种植', '最好选择沉水植物，如轮叶黑藻等。水草覆盖率为池塘面积的25％～60％', 3,'未完成'),
('20231130E',  '2023-11-22', 'Administrator', '2023-11-30', '调水质', '池塘注水50cm～80cm后', 9,'未完成'),
('20231130F', '2023-11-28', 'Administrator', '2023-11-30', '施肥', '选用符合国家相关规定的肥料肥水', 3,'未完成'),
('20231201G',  '2023-12-01', 'Administrator', '2023-12-01', '虾苗入池', '挑选', 1,'未完成'),
('20231202H', '2023-12-01', 'Administrator', '2023-12-02', '采购', '采购价值高的', 2,'未完成'),
('20231203I',  '2023-12-02', 'Administrator', '2023-12-03', '投放', '放养前先试水。虾苗放养宜选择晴好天气', 2,'未完成'),
('20231218J',  '2023-12-03', 'Administrator', '2023-12-18', '投喂', '生长季节，日投1次～2次', 15,'未完成'),
('20231124K',  '2023-11-22', 'Administrator', '2023-11-24', '设备维护', '每隔几天', 3,'未完成'),
('20231125L',  '2023-11-23', 'Administrator', '2023-11-25', '澄清水质', '透明度控制在30cm～40cm，防止生长青苔', 3,'未完成'),
('20231202M',  '2023-11-27', 'Administrator', '2023-12-02', '防疾', '在养殖过程中坚持以防为主、防重于治的原则', 6,'未完成'),
('20240219N',  '2024-02-19', 'Administrator', '2024-02-19', '捕捞', '捕捞工具有抄网、地笼、虾拖网等。', 1,'未完成');

/*('Pond01', '2023-11-22', 'Administrator', '2023-11-22', '进水', '要待水草长出或成活后，渐渐加高水位'),*/
-- 养殖计划明细表
DROP TABLE IF EXISTS FarmingPlanitems;
CREATE TABLE IF NOT EXISTS FarmingPlanitems (
    typeID VARCHAR(20) PRIMARY KEY,          -- 计划ID
    PlanType VARCHAR(20) NOT NULL          -- 计划类型，进水 调水质 施肥 品种 采购 投放 澄清水质 投喂 渔获 设备维护 病虫害防治
);
-- 插入模拟数据
INSERT INTO FarmingPlanitems (typeID, PlanType)
VALUES
('A', '整塘'),
('B', '晒塘'),
('C', '进水'),
('D', '水草种植'),
('E', '调水质'),
('F', '施肥'),
('G', '虾苗入池'),
('H', '采购'),
('J', '投喂'),
('K', '设备维护'),
('L', '澄清水质'),
('M', '防疾'),
('N', '捕捞');




-- 虾塘管理表
DROP TABLE IF EXISTS PondManagement;

CREATE TABLE PondManagement (
    pondid VARCHAR(10) PRIMARY KEY,
    pondname VARCHAR(255),
    location VARCHAR(255),
    size DECIMAL(10, 2),
    Depth DECIMAL(5, 2),                 
    temperature DECIMAL(5, 2),
    phlevel DECIMAL(5, 2),
    dissolvedoxygen DECIMAL(5, 2),
    liquidlevel DECIMAL(5, 2),
    turbidity DECIMAL(5, 2), -- 新添加的浊度字段
    beizhu VARCHAR(255)
);


INSERT INTO PondManagement (pondid, pondname, location, size, Depth, temperature, phlevel, dissolvedoxygen, liquidlevel, turbidity)
VALUES
('pond01', '虾塘A', '120.170131,30.543659', 20.00, 5.0, 28.0, 7.5, 6.5, 80.0, 5.5),
('pond02', '虾塘B', '120.170121,30.544116', 15.50, 6.5, 27.5, 7.2, 7.0, 75.5, 6.0),
('pond03', '虾塘C', 'Location C', 20.75, 4.5, 29.5, 7.8, 6.8, 85.0, 7.5),
('pond04', '虾塘D', 'Location D', 18.25, 5.8, 26.8, 7.0, 6.2, 78.5, 8.0),
('pond05', '虾塘E', 'Location A', 20.00, 5.0, 28.0, 7.5, 6.5, 80.0, 5.7),
('pond06', '虾塘F', 'Location B', 15.50, 6.5, 27.5, 7.2, 7.0, 75.5, 6.2),
('pond07', '虾塘G', 'Location C', 10.75, 4.5, 29.5, 7.8, 6.8, 85.0, 7.8),
('pond08', '虾塘H', 'Location D', 16.25, 5.8, 26.8, 7.0, 6.2, 78.5, 8.3),
('pond09', '虾塘I', 'Location A', 20.00, 5.0, 28.0, 7.5, 6.5, 80.0, 5.9),
('pond10', '虾塘J', 'Location B', 18.50, 6.5, 27.5, 7.2, 7.0, 75.5, 6.4),
('pond11', '虾塘K', 'Location C', 17.75, 4.5, 29.5, 7.8, 6.8, 85.0, 7.1),
('pond12', '虾塘L', 'Location D', 10.25, 5.8, 26.8, 7.0, 6.2, 78.5, 8.5);

select * from PondManagement;


-- 销售订单表
drop table if exists SalesOrder;
CREATE TABLE SalesOrder (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,  -- 订单ID
    CustomerID INT,                         -- 客户ID
    OrderTime TIMESTAMP,                    -- 订单时间
    OrderAmount DECIMAL(10,2),              -- 订单金额
    FOREIGN KEY (CustomerID) REFERENCES User(UserID)  -- 外键关联到用户表
);

-- 用户表插入数据
INSERT INTO User (Username, Password, Contact) VALUES
('admin', 'adminpass', 'admin@example.com'),
('user1', 'userpass', 'user1@example.com'),
('user2', 'userpass', 'user2@example.com');


-- 气象数据表插入数据
INSERT INTO WeatherData (FarmID, Timestamp, Temperature, Humidity, WindSpeed) VALUES
(1, '2024-01-01 08:00:00', 26.5, 60.0, 5.5),
(1, '2024-01-01 12:00:00', 27.0, 58.0, 6.0),
(2, '2024-01-01 10:00:00', 25.5, 62.0, 4.5);
-- ... 添加更多的模拟数据

-- 养殖设备状态表插入数据
INSERT INTO EquipmentStatus (FarmID, Timestamp, EquipmentName, Status) VALUES
(1, '2024-01-01 08:00:00', '水泵', '正常'),
(1, '2024-01-01 12:00:00', '通气设备', '正常'),
(2, '2024-01-01 10:00:00', '投喂器', '故障');
-- ... 添加更多的模拟数据

-- 养殖计划表插入数据
INSERT INTO FarmingPlan (FarmID, PlanType, PlanContent, PlanTime) VALUES
(1, '投喂计划', '每天两次投喂', '2024-01-01 08:00:00'),
(1, '换水计划', '每周一次换水', '2024-01-02 10:00:00'),
(2, '药物投放计划', '每月一次', '2024-01-05 12:00:00');
-- ... 添加更多的模拟数据

-- 鱼塘管理表插入数据
INSERT INTO PondManagement (FarmID, Area, Depth, Location) VALUES
(1, 100.0, 2.0, '北塘'),
(1, 120.0, 2.5, '南塘'),
(2, 80.0, 1.8, '西塘');
-- ... 添加更多的模拟数据


-- 销售订单表插入数据
INSERT INTO SalesOrder (CustomerID, OrderTime, OrderAmount) VALUES
(2, '2024-01-10 14:30:00', 1200.0),
(3, '2024-01-12 09:45:00', 800.0),
(1, '2024-01-15 11:20:00', 2500.0);
-- ... 添加更多的模拟数据

-- 客户表
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,  -- 客户ID
    CustomerName VARCHAR(255),                   -- 客户姓名
    Contact VARCHAR(255),                         -- 联系方式
    CustomerType ENUM('企业客户', '个人客户') DEFAULT '个人客户' -- 客户类型，默认为个人客户
);

-- 插入客户表的数据
INSERT INTO Customer (CustomerName, Contact, CustomerType) VALUES
('企业客户1', '企业客户1联系方式', '企业客户'),
('企业客户2', '企业客户2联系方式', '企业客户'),
('个人客户1', '个人客户1联系方式', '个人客户');
-- ... 添加更多的模拟数据


-- 病虫害监测表
drop table if exists PestDetection;
CREATE TABLE PestDetection (
    DetectionID INT PRIMARY KEY AUTO_INCREMENT,  -- 监测ID
    FarmID INT,                                  -- 养殖场ID
    Timestamp TIMESTAMP,                         -- 检测时间
    PestName VARCHAR(255),                       -- 病虫害名称
    PestLevel VARCHAR(50),                       -- 病虫害级别
    FOREIGN KEY (FarmID) REFERENCES User(UserID) -- 外键关联到用户表
);

-- 插入病虫害监测表的数据
INSERT INTO PestDetection (FarmID, Timestamp, PestName, PestLevel) VALUES
(1, '2024-01-05 12:00:00', '白虫', '中度'),
(2, '2024-01-06 14:30:00', '褐虫', '轻度'),
(1, '2024-01-08 10:00:00', '红虫', '重度');
-- ... 添加更多的模拟数据

-- 环境监测模块表
drop table if exists SensorData;
CREATE TABLE SensorData (
    DataID INT PRIMARY KEY AUTO_INCREMENT,      -- 数据ID
    FarmID INT,                                 -- 养殖场ID
    Timestamp TIMESTAMP,                        -- 检测时间
    SensorType VARCHAR(255),                    -- 传感器类型
    Value DECIMAL(10,2),                        -- 传感器数值
    FOREIGN KEY (FarmID) REFERENCES User(UserID) -- 外键关联到用户表
);

-- 插入环境监测模块表的数据
INSERT INTO SensorData (FarmID, Timestamp, SensorType, Value) VALUES
(1, '2024-01-01 08:00:00', '水温', 25.5),
(1, '2024-01-01 12:00:00', '湿度', 60.0),
(2, '2024-01-01 10:00:00', '气压', 101.2);
-- ... 添加更多的模拟数据



-- 专家咨询表
drop table if exists ExpertConsultation;
CREATE TABLE ExpertConsultation (
    ConsultationID INT PRIMARY KEY AUTO_INCREMENT, -- 咨询ID
    UserID INT,                                    -- 用户ID
    ExpertName VARCHAR(255),                       -- 专家姓名
    Question TEXT,                                 -- 咨询问题
    Answer TEXT,                                   -- 专家回答
    Timestamp TIMESTAMP,                           -- 咨询时间
    FOREIGN KEY (UserID) REFERENCES User(UserID)   -- 外键关联到用户表
);

-- 插入专家咨询表的数据
INSERT INTO ExpertConsultation (UserID, ExpertName, Question, Answer, Timestamp) VALUES
(1, '李专家', '如何防治水产病害？', '建议使用XX药剂进行治疗，每隔一周进行检测。', '2024-01-05 15:30:00'),
(2, '张专家', '如何提高水产养殖效益？', '合理投喂，定期换水，注意病虫害防治。', '2024-01-06 10:45:00');
-- ... 添加更多的模拟数据

-- 案例推理表
drop table if exists CaseInference;
CREATE TABLE CaseInference (
    InferenceID INT PRIMARY KEY AUTO_INCREMENT,  -- 推理ID
    UserID INT,                                  -- 用户ID
    CaseDescription TEXT,                        -- 案例描述
    InferenceResult TEXT,                        -- 推理结果
    Timestamp TIMESTAMP,                         -- 推理时间
    FOREIGN KEY (UserID) REFERENCES User(UserID) -- 外键关联到用户表
);

-- 插入案例推理表的数据
INSERT INTO CaseInference (UserID, CaseDescription, InferenceResult, Timestamp) VALUES
(1, '养殖场水质突然恶化', '可能是水泵故障导致水循环不畅，建议检修水泵。', '2024-01-08 11:30:00'),
(2, '鱼塘苗种死亡', '初步推测是因为水温过高，建议调整水温控制设备。', '2024-01-08 11:30:00');

-- 销售订单表关联到客户表
drop table if exists SalesOrder;
CREATE TABLE SalesOrder (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,      -- 订单ID
    CustomerID INT,                             -- 客户ID
    OrderTime TIMESTAMP,                        -- 下单时间
    TotalAmount DECIMAL(10,2),                  -- 订单总金额
    ProductType VARCHAR(255),                   -- 产品种类
    ProductWeight DECIMAL(10,2),                -- 产品重量
    AdditionalInfo TEXT,                        -- 其他信息，如规格等
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID) -- 外键关联到客户表
);

-- 插入销售订单表的数据
INSERT INTO SalesOrder (CustomerID, OrderTime, TotalAmount, ProductType, ProductWeight, AdditionalInfo) VALUES
(2, '2024-01-10 14:30:00', 1200.0, '青虾', 50.0, '大号'),
(3, '2024-01-12 09:45:00', 800.0, '青虾', 30.0, '中号'),
(1, '2024-01-15 11:20:00', 2500.0, '青虾', 80.0, '特大号');
-- ... 添加更多的模拟数据


-- 苗种管理表
drop table if exists SeedlingManagement;
CREATE TABLE SeedlingManagement (
    batchid VARCHAR(10) PRIMARY KEY ,
    indate DATE,
    pondname VARCHAR(10),
    origin VARCHAR(55)  COMMENT '苗种产地',
    supplier VARCHAR(55)  COMMENT '苗种供应商',
    Seedlingname VARCHAR(55)  COMMENT '苗种鱼种',
    fishage INT  COMMENT '苗种鱼龄',
    quantity INT  COMMENT '苗种数量',
    sizecm VARCHAR(55) COMMENT '苗种规格（单位：cm）',
    inspectioncertificate VARCHAR(55) COMMENT '检验检疫证明',
	SeedlingPrice DECIMAL(10,2) COMMENT '苗种价格',
    imgsrc VARCHAR(55),
    dosage VARCHAR(55),
    size int
);

select * from SeedlingManagement;
INSERT INTO SeedlingManagement (batchid,indate,origin, supplier, SeedlingName, fishage, quantity, sizecm, inspectioncertificate, SeedlingPrice)
VALUES
  ('2024021401','2024-02-14', '浙江省湖州市德清县', '湖州本地水产养殖公司', '太湖一号', 1, 100, 5.0, '湖州水产检验证明001', 10.5),
  ('2024021402', '2024-02-14','浙江省湖州市长兴县', '湖之鲜水产批发', '太湖一号', 2, 150, 6.5, '湖州水产检验证明002', 12.8),
  ('2024021501','2024-02-14', '浙江省湖州市安吉县', '湖之源苗种公司', '太湖二号', 1, 120, 5.5, '湖州水产检验证明003', 11.2),
  ('2024021601', '2024-02-14','江苏省苏州市相城区', '苏州水产集团', '太湖二号', 3, 180, 7.0, '苏州水产检验证明004', 15.0),
  ('2024021701', '2024-02-14','江苏省苏州市吴中区', '苏州水之源公司', '太湖三号', 2, 130, 6.0, '苏州水产检验证明005', 13.5);


-- 模拟10条苗种进货表数据
INSERT INTO SeedlingPurchase (PurchaseID, SeedlingID, SeedlingName, PurchaseDate, QuantityPurchased, PurchasePrice, Supplier)
VALUES
    ('seedpur001', 'seed001', '苗种A', '2022-01-01', 50, 4.50,  'SupplierA'),
    ('seedpur002', 'seed002', '苗种B', '2022-01-02', 30, 5.20,  'SupplierB'),
    ('seedpur003', 'seed003', '苗种C', '2022-01-03', 40, 3.80,  'SupplierC'),
    ('seedpur004', 'seed004', '苗种D', '2022-01-04', 60, 6.00, 'SupplierD'),
    ('seedpur005', 'seed005', '苗种E', '2022-01-05', 45, 5.50, 'SupplierE'),
    ('seedpur006', 'seed006', '苗种F', '2022-01-06', 55, 6.50,  'SupplierF'),
    ('seedpur007', 'seed007', '苗种G', '2022-01-07', 35, 4.20, 'SupplierG'),
    ('seedpur008', 'seed008', '苗种H', '2022-01-08', 70, 7.80, 'SupplierH'),
    ('seedpur009', 'seed009', '苗种I', '2022-01-09', 48, 5.60, 'SupplierI'),
    ('seedpur010', 'seed010', '苗种J', '2022-01-10', 65, 7.00, 'SupplierJ');
    
    
-- 药品库存表
drop table if exists DrugStock;
	CREATE TABLE DrugStock (
		DrugID VARCHAR(10) PRIMARY KEY COMMENT '药品唯一标识',
		DrugName VARCHAR(255) COMMENT '药品名称',
		TotalQuantity INT COMMENT '总库存数量',
		UsedQuantity INT COMMENT '已使用数量',
		StockQuantity INT COMMENT '库存数量',
        guige VARCHAR(55),
		TotalTotalprice DECIMAL(12,2) COMMENT '总库存总额',
		AverageUnitPrice DECIMAL(10,2) COMMENT '平均库存单价',
		MinStockLevel INT COMMENT '最低警戒库存',
		Useage VARCHAR(255) COMMENT '药品用途分类',
		LastPurchaseDate DATE COMMENT '最近过期日期',
		LastPurchaseBatchId VARCHAR(55) COMMENT '最近进货批次',
		Supplier VARCHAR(55) COMMENT '供应商',
        Dosage VARCHAR(100)
	);
    select * from DrugStock;
    UPDATE DrugStock
SET LastPurchaseDate = DATE_ADD(LastPurchaseDate, INTERVAL 1 YEAR);
    drop table if exists DrugStockreally;
	CREATE TABLE DrugStockreally (
		DrugID VARCHAR(10) PRIMARY KEY COMMENT '药品唯一标识',
		DrugName VARCHAR(255) COMMENT '药品名称',
		TotalQuantity INT COMMENT '总库存数量',
		UsedQuantity INT COMMENT '已使用数量',
		StockQuantity INT COMMENT '库存数量',
        guige VARCHAR(55),
		TotalTotalprice DECIMAL(12,2) COMMENT '总库存总额',
		AverageUnitPrice DECIMAL(10,2) COMMENT '平均库存单价',
		MinStockLevel INT COMMENT '最低警戒库存',
		Useage VARCHAR(255) COMMENT '用途',
		LastPurchaseDate DATE COMMENT '最近过期日期',
		LastPurchaseBatchId VARCHAR(55) COMMENT '最近进货批次',
		Supplier VARCHAR(55) COMMENT '供应商'
	);
INSERT INTO DrugStock (DrugID, DrugName, TotalQuantity, UsedQuantity, StockQuantity, TotalTotalprice, AverageUnitPrice, MinStockLevel, Useage, LastPurchaseDate, LastPurchaseBatchId, Supplier)
SELECT DrugID, DrugName, TotalQuantity, UsedQuantity, StockQuantity, TotalTotalprice, AverageUnitPrice, MinStockLevel, Useage, LastPurchaseDate, LastPurchaseBatchId, Supplier
FROM DrugStockreally;

DROP PROCEDURE IF EXISTS UpdateDrugStock;
DELIMITER //

CREATE PROCEDURE UpdateDrugStock()
BEGIN
    SET SQL_SAFE_UPDATES = false;

    -- 更新数据
    UPDATE DrugStock ds
    INNER JOIN (
        SELECT 
            DrugID,
            SUM(Quantity) AS TotalQuantity,
            SUM(Totalprice) AS TotalTotalprice,
            AVG(UnitPrice) AS AverageUnitPrice,
            MAX(ExpiryDate) AS LastPurchaseDate,
            MAX(purchaseBatchId) AS LastPurchaseBatchId,
            MAX(Supplier) AS Supplier
        FROM DrugInventory
        GROUP BY DrugID
    ) di ON ds.DrugID = di.DrugID
    SET 
        ds.TotalQuantity = di.TotalQuantity,
        ds.TotalTotalprice = di.TotalTotalprice,
        ds.AverageUnitPrice = di.AverageUnitPrice,
        ds.LastPurchaseDate = di.LastPurchaseDate,
        ds.LastPurchaseBatchId = di.LastPurchaseBatchId,
        ds.Supplier = di.Supplier,
        ds.StockQuantity = di.TotalQuantity; -- 更新库存数量

END //

DELIMITER ;

CALL UpdateDrugStock();

INSERT INTO DrugStock (DrugName,DrugID, UsedQuantity,guige,TotalQuantity, TotalTotalprice, AverageUnitPrice, LastPurchaseDate, LastPurchaseBatchId, Supplier, StockQuantity,MinStockLevel,Useage,Dosage)
SELECT 
DrugName,
    DrugID,
     0 as UsedQuantity,
      guige  as guige,
    SUM(Quantity) AS TotalQuantity,
    SUM(Totalprice) AS TotalTotalprice,
    AVG(UnitPrice) AS AverageUnitPrice,
    MAX(ExpiryDate) AS LastPurchaseDate,
    MAX(purchaseBatchId) AS LastPurchaseBatchId,
    MAX(Supplier) AS Supplier,
    SUM(Quantity) AS StockQuantity,
      20 as MinStockLevel,
       Useage,
       Dosage
FROM DrugInventory
GROUP BY DrugID;


            
DROP PROCEDURE IF EXISTS UpdateDrugStock1;
DELIMITER //
CREATE PROCEDURE UpdateDrugStock1()
BEGIN
    SET SQL_SAFE_UPDATES = false;
    -- 计算库存数量并更新
    UPDATE DrugStock
    SET StockQuantity = CASE
                            WHEN TotalQuantity - UsedQuantity < 0 THEN 0
                            ELSE TotalQuantity - UsedQuantity
                        END
    WHERE DrugID IS NOT NULL;

    -- 如果需要执行其他操作，可以在此处添加
END //
DELIMITER ;
CALL UpdateDrugStock1();

-- 查看 DrugStock 表的内容
SELECT * FROM DrugStock;

select * from categories;
drop table if exists categories;
CREATE TABLE categories (
    categoryid VARCHAR(10) PRIMARY KEY,
    categoryname VARCHAR(100) NOT NULL
);
INSERT INTO categories (categoryid, categoryname) VALUES 
    ('A', '抗菌药物'),
    ('B', '抗寄生虫药物'),
    ('C', '抗病毒药物'),
    ('D', '生长促进剂'),
    ('E', '抗氧化剂'),
    ('F', '营养补充剂'),
    ('G', '水质调节剂'),
    ('H', '麻醉剂');
    
SET SQL_SAFE_UPDATES = false;
ALTER TABLE DrugStock
ADD COLUMN CategoryID VARCHAR(1);

UPDATE DrugStock
SET CategoryID = CASE 
    WHEN Useage = '抗菌药物' THEN 'A'
    WHEN Useage = '抗寄生虫药物' THEN 'B'
    WHEN Useage = '抗病毒药物' THEN 'C'
    WHEN Useage = '生长促进剂' THEN 'D'
    WHEN Useage = '抗氧化剂' THEN 'E'
    WHEN Useage = '营养补充剂' THEN 'F'
    WHEN Useage = '水质调节剂' THEN 'G'
    WHEN Useage = '麻醉剂' THEN 'H'
    ELSE NULL
END;
-- 药品进货明细表
drop table if exists DrugInventory;
CREATE TABLE DrugInventory (
	id INT PRIMARY KEY AUTO_INCREMENT,
    DrugID VARCHAR(10) COMMENT '药品唯一标识',
    DrugName VARCHAR(255) COMMENT '药品名称',
    Quantity INT COMMENT '入库数量',
	purchaseBatchId VARCHAR(55) COMMENT '批次',
    Supplier VARCHAR(55) COMMENT '供应商',
    guige VARCHAR(55),
    UnitPrice DECIMAL(10,2) COMMENT '库存单价',
    Totalprice DECIMAL(12,2) COMMENT '入库总额',
    ExpiryDate DATE COMMENT '药品过期日期',
    MinStockLevel INT COMMENT '最低警戒库存',
    Useage VARCHAR(55),
    Dosage VARCHAR(100)
);
-- 插入一些进货明细数据

INSERT INTO DrugInventory (DrugID, purchaseBatchId, DrugName, Quantity, UnitPrice, guige, ExpiryDate, Supplier, Useage,Dosage)
VALUES
('drug001', '2024021501', '肥水师傅', 80, 25.00, '200ml/瓶', '2023-12-01', '浙江省杭州市某某药业有限公司', '抗菌药物', '0.5瓶/每亩'),
('drug002', '2024021501', '增氧解毒快', 100, 30.00, '100g/袋', '2024-02-15', '浙江省宁波市某某药业有限公司', '抗氧化剂', '0.75袋/每亩'),
('drug003', '2024021601', '噬菌蛭弧菌微生态制剂', 120, 15.00, '50g/盒', '2023-11-10', '浙江省温州市某某药业有限公司', '抗寄生虫药物', '1盒/每亩'),
('drug004', '2024021701', '生物水底双改', 50, 50.00, '200g/罐', '2023-09-05', '浙江省绍兴市某某药业有限公司', '水质调节剂', '1.5罐/每亩'),
('drug005', '2024021601', '效敏生态菌', 90, 18.00, '100g/袋', '2023-10-20', '浙江省嘉兴市某某药业有限公司', '抗寄生虫药物', '0.5袋/每亩'),
('drug006', '2024021601', '水产应激灵', 60, 40.00, '50ml/瓶', '2024-04-30', '浙江省湖州市某某药业有限公司', '抗病毒药物', '1瓶/每亩'),
('drug007', '2024021601', '绿水利生素', 60, 20.00, '100g/袋', '2023-08-15', '浙江省绍兴市某某药业有限公司', '抗寄生虫药物', '0.5袋/每亩'),
('drug008', '2024021502', '爽水安', 45, 35.00, '150ml/瓶', '2023-11-25', '浙江省金华市某某药业有限公司', '抗菌药物', '1瓶/每亩'),
('drug009', '2024021502', '多糖壮虾素', 75, 28.00, '50g/袋', '2024-03-10', '浙江省衢州市某某药业有限公司', '营养补充剂', '0.75袋/每亩'),
('drug010', '2024021701', '肝胆舒', 30, 60.00, '100ml/瓶', '2023-10-01', '浙江省舟山市某某药业有限公司', '抗菌药物', '0.5瓶/每亩'),
('drug011', '2024021701', '生石灰', 25, 45.00, '200g/袋', '2024-01-12', '浙江省台州市某某药业有限公司', '抗菌药物', '1袋/每亩'),
('drug012', '2024021701', '浓缩芽孢杆菌', 40, 22.00, '100g/袋', '2024-06-05', '浙江省丽水市某某药业有限公司', '抗寄生虫药物', '0.5袋/每亩'),
('drug013', '2024021601', '霉清', 30, 25.00, '200ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗寄生虫药物', '1瓶/每亩'),
('drug014', '2024021601', '离子对钙', 50, 30.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1袋/每亩'),
('drug015', '2024021602', '超浓缩芽孢杆菌', 20, 40.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗寄生虫药物', '0.5袋/每亩'),
('drug016', '2024021602', '单胞藻源动力', 30, 35.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '0.5袋/每亩'),
('drug017', '2024061902', '聚维酮碘', 40, 25.00, '100ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗菌药物', '1瓶/每亩'),
('drug018', '2024021602', '虾利源', 50, 30.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '营养补充剂', '0.5袋/每亩'),
('drug019', '2024021602', '亚硝净', 60, 20.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '0.5袋/每亩'),
('drug020', '2024021601', '促长增蛋强力补', 70, 40.00, '200ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '营养补充剂', '1瓶/每亩'),
('drug021', '2024021601', '肝胆宝', 80, 30.00, '100ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '营养补充剂', '0.5瓶/每亩'),
('drug022', '2024031801', '利生素活菌制剂', 90, 35.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗寄生虫药物', '0.5袋/每亩'),
('drug023', '2024031801', '净水宝', 100, 40.00, '100ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '1瓶/每亩'),
('drug024', '2024051901', '水改冰露', 110, 45.00, '200ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1瓶/每亩'),
('drug025', '2024051901', '对虾免疫蛋白', 120, 50.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗病毒药物', '0.5袋/每亩'),
('drug026', '2024051901', 'BACS水质处理剂', 130, 55.00, '200ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1瓶/每亩'),
('drug027', '2024021601', '氨基酸养水宝', 140, 60.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '营养补充剂', '0.5袋/每亩'),
('drug028', '2024061902', '颗粒增氧底净', 150, 65.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '0.5袋/每亩'),
('drug029', '2024021601', '单细胞藻类营养素', 160, 70.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '营养补充剂', '0.5袋/每亩'),
('drug030', '2024031801', '解毒护水王磺胺嘧啶', 170, 75.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗寄生虫药物', '0.5袋/每亩'),
('drug031', '2024051802', '钙尔奇', 180, 80.00, '100ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '生长促进剂', '1瓶/每亩'),
('drug032', '2024021601', '漂白粉', 190, 85.00, '200g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗菌药物', '1袋/每亩'),
('drug033', '2024051802', '三氯异氰尿酸', 200, 90.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '未知', '0.5袋/每亩'),
('drug034', '2024051802', 'EM菌王', 210, 95.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗寄生虫药物', '1袋/每亩'),
('drug035', '2024021701', '普乐健—肥水型光合细菌', 220, 100.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗寄生虫药物', '1袋/每亩'),
('drug036', '2024021601', '硝化细菌', 230, 105.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '0.5袋/每亩'),
('drug037', '2024021601', '鱼虾可乐', 240, 110.00, '100ml/瓶', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1瓶/每亩'),
('drug038', '2024021701', '塘毒清', 250, 115.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '0.5袋/每亩'),
('drug039', '2024021601', '生物酵素肥', 260, 120.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1袋/每亩'),
('drug040', '2024021701', '肥水利生素', 270, 125.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '生长促进剂', '0.5袋/每亩'),
('drug041', '2024021601', '单细胞生长素', 280, 130.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '生长促进剂', '1袋/每亩'),
('drug042', '2024021601', '三氯异氰尿酸', 290, 135.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗菌药物', '1袋/每亩'),
('drug043', '2024021601', '亚硝净', 300, 140.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '0.5袋/每亩'),
('drug044', '2024051901', '应激安中敖聚维碘', 310, 145.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1袋/每亩'),
('drug045', '2024021601', '水产养殖环境调节剂C型', 320, 150.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '1袋/每亩'),
('drug046', '2024021601', '净水王（环境改良剂）', 330, 155.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '1袋/每亩'),
('drug047', '2024061902', '二氧化氯', 340, 160.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '1袋/每亩'),
('drug048', '2024061902', '氧原子', 350, 165.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '水质调节剂', '1袋/每亩'),
('drug049', '2024061902', '富碘', 360, 170.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗氧化剂', '1袋/每亩'),
('drug050', '2024061902', '诺氟沙星', 370, 175.00, '100g/袋', '2023-11-16', '浙江省杭州市某某药业有限公司', '抗菌药物', '1袋/每亩');





select * from DrugInventory;
-- 药品进货表
drop table if exists DrugPurchase;
CREATE TABLE DrugPurchase (
    purchaseBatchId VARCHAR(55) PRIMARY KEY,
    purchaseDate DATE NOT NULL,
    agent VARCHAR(55) NOT NULL,
    totalPrice DECIMAL(10,2) COMMENT ''
);
INSERT INTO DrugPurchase (purchaseBatchId, purchaseDate, agent) VALUES
('2024021501', '2024-02-15', 'AgentA'),
('2024021502', '2024-02-15', 'AgentB'),
('2024021601', '2024-02-16', 'AgentC'),
('2024021602', '2024-02-16', 'AgentA'),
('2024021701', '2024-02-17', 'AgentB'),
('2024031702', '2024-03-17', 'AgentC'),
('2024031801', '2024-03-18', 'AgentA'),
('2024051802', '2024-05-18', 'AgentB'),
('2024051901', '2024-05-19', 'AgentC'),
('2024061902', '2024-06-19', 'AgentA');

select * from DrugInventory;
select * from DrugPurchase;

-- 插入药品库存表数据
-- 插入养虾所需的药品库存表数据


delete from DrugInventory where drugid='drug14';


-- 插入药品进货表数据
-- 插入药品进货表数据





select * from DrugPurchase;

select * from DrugInventory;
-- 饲料进货表




-- 进出池记录表
drop table if exists InOutPoolRecords;
CREATE TABLE IF NOT EXISTS InOutPoolRecords (
    RecordID VARCHAR(20) PRIMARY KEY,      -- 记录ID
    PondID VARCHAR(20),                    -- 虾塘ID，关联虾塘管理表的虾塘ID
    InOutTime DATETIME,                    -- 进出池时间
    inouttype VARCHAR(20) NOT NULL,        -- 进出池类型，如进池、出池
    roleName VARCHAR(50) NOT NULL,         -- 操作人姓名，非空
    ShrimpCount INT,                       -- 虾数量
    ShrimpType VARCHAR(50),                -- 虾的种类
    Remarks TEXT                         -- 备
);
select * from InOutPoolRecords;
-- 插入进出池记录表的数据
INSERT INTO InOutPoolRecords (RecordID, PondID, InOutTime, InOutType, roleName, ShrimpCount, ShrimpType, Remarks)
VALUES
('InOut20240112A1', 'pond01', '2024-03-01 08:00:00', 'A', '张三', 1000, '太湖二号', '初次放虾'),
('InOut20240112B1', 'pond01', '2024-03-05 10:30:00', 'B', '李四', 800, '太湖三号', '销售出库'),
('InOut20240112A2', 'pond02', '2024-03-10 15:45:00', 'A', '王五', 1200, '太湖一号', '补充种苗');

INSERT INTO InOutPoolRecords (inouttime, inouttype, pondid, recordid, remarks, rolename, shrimpcount, shrimptype)
VALUES ('2024-02-25 01:38:29', 'A', 'pond01', 'InOut20240225A3', '', '养殖员小周', 3, 'seed002');

-- 投喂记录表
drop table if exists feedingrecords;
CREATE TABLE IF NOT EXISTS feedingrecords (
    feedingid VARCHAR(20) PRIMARY KEY,
    pondid  VARCHAR(20),
     feedname VARCHAR(30),
    feedingtime DATETIME,
    feedername VARCHAR(50) NOT NULL,
    feedingamount FLOAT,
    feedingmethod VARCHAR(50),
    remarks TEXT,
	imgsrc varchar(50),
     size int,
    specification VARCHAR(20),
    feedingunit  VARCHAR(20)
);
select *from feedingrecords;
-- 插入投喂记录表的数据
INSERT INTO feedingrecords (feedingid, pondid, feedingtime, feedername, feedingamount, feedingmethod, feedname, remarks) VALUES
('feeding20240112A1', 'pond01', '2024-01-11 10:30:00', '张三', '140', 'A', '青岛海森特', '这是一条投喂备注'),
('feeding20240112A2', 'pond02', '2024-01-12 14:45:00', '李四', '101', 'A', '海朋牌虾配合饲料', '这是另一条投喂备注'),
('feeding20240112B1', 'pond03', '2024-01-13 09:15:00', '王五', '20', 'B', '斑节对虾配合饲料', '这是第三条投喂备注'),
('feeding20240112A3', 'pond04', '2024-01-14 08:30:00', '江苏水产', '130', 'A', '其他饲料A', '正常投喂'),
('feeding20240112A4', 'pond05', '2024-01-15 11:00:00', '水产养殖有限公司', '95', 'A', '其他饲料A', '使用优质饲料'),
('feeding20240112B2', 'pond06', '2024-01-16 13:45:00', '青岛海森特', '25', 'B', '其他饲料B', '按时喂养'),
('feeding20240112B3', 'pond07', '2024-01-17 10:30:00', '上海水产', '120', 'B', '其他饲料B', '投喂量适中'),
('feeding20240112A5', 'pond08', '2024-01-18 14:00:00', '福建水产', '85', 'A', '其他饲料A', '喂养记录良好'),
('feeding20240112B4', 'pond09', '2024-01-19 09:45:00', '浙江水产', '30', 'B', '其他饲料B', '喂食效果好'),
('feeding20240112A6', 'pond10', '2024-01-20 12:15:00', '广东水产', '110', 'A', '其他饲料A', '使用专业设备'),
('feeding20240112B5', 'pond11', '2024-01-21 08:00:00', '北京水产', '75', 'B', '其他饲料B', '定时投喂'),
('feeding20240112A7', 'pond12', '2024-01-22 11:30:00', '江苏水产', '35', 'A', '其他饲料A', '投喂记录完整'),
('feeding20240112B6', 'pond13', '2024-01-23 09:00:00', '浙江水产', '100', 'B', '其他饲料B', '观察虾情良好'),
('feeding20240112A8', 'pond14', '2024-01-24 13:30:00', '广东水产', '80', 'A', '其他饲料A', '虾群生长状况良好'),
('feeding20240112B7', 'pond15', '2024-01-25 10:15:00', '北京水产', '40', 'B', '其他饲料B', '饲料种类丰富'),
('feeding20240112A9', 'pond16', '2024-01-26 12:45:00', '福建水产', '90', 'A', '其他饲料A', '虾体健康'),
('feeding20240112B8', 'pond17', '2024-01-27 08:30:00', '浙江水产', '65', 'B', '其他饲料B', '虾情稳定'),
('feeding20240112A10', 'pond18', '2024-01-28 11:00:00', '上海水产', '50', 'A', '其他饲料A', '投喂频率合适'),
('feeding20240112B9', 'pond19', '2024-01-29 09:15:00', '北京水产', '95', 'B', '其他饲料B', '投喂技术过硬'),
('feeding20240112A11', 'pond20', '2024-01-30 13:45:00', '福建水产', '70', 'A', '其他饲料A', '养殖环境良好'),
('feeding20240112B10', 'pond21', '2024-01-31 10:30:00', '浙江水产', '45', 'B', '其他饲料B', '投喂时间准确');


-- 用药记录表
select * from medicationrecords;
drop table if exists medicationrecords;
CREATE TABLE IF NOT EXISTS medicationrecords (
    -- 用药记录ID，主键，自增
    medicationid VARCHAR(20) PRIMARY KEY,
    -- 虾塘ID，外键，关联虾塘管理表的虾塘ID
    pondid  VARCHAR(20),
    -- 用药时间
    medicationtime DATETIME,
    -- 用药人姓名，非空
    rolename VARCHAR(50) NOT NULL,
    -- 药品名称，非空
    medicationname VARCHAR(100) NOT NULL,
    -- 用药量
    medicationamount float,
    -- 用药方式
    medicationmethod VARCHAR(50),
    -- 备注
    remarks TEXT,
    imgsrc varchar(50),
      size float,
	dosage varchar(50)
);


-- 插入用药记录表的数据
select * from medicationrecords;
INSERT INTO medicationrecords (medicationid, pondid, medicationtime, rolename, medicationname, medicationamount, medicationmethod, remarks)
VALUES
    ('medication2024011214', 'pond04', '2024-01-14 07:00:00', '虾塘主', '爽水安', 150, '投饵法', '对虾塘水质进行调理，提高溶解氧水平'),
    ('medication2024011215', 'pond05', '2024-01-15 08:30:00', '养虾师傅', '增氧解毒快', 160, '溶解法', '用于提高水中氧气含量，促进虾体健康'),
    ('medication2024011216', 'pond06', '2024-01-16 10:15:00', '水质专家', '霉清', 170, '浸泡法', '消除水中的霉菌，防止虾体感染'),
    ('medication2024011217', 'pond07', '2024-01-17 12:45:00', '虾塘管理员', '虫癣清', 180, '滴加法', '用于清除虾体表面的寄生虫和真菌'),
    ('medication2024011218', 'pond08', '2024-01-18 15:00:00', '养殖技术员', '活力虾', 190, '混合饵料', '增强虾群的活力，提高产出'),
    ('medication2024011219', 'pond09', '2024-01-19 16:30:00', '虾塘监测员', '抗病虾', 200, '水质浸泡', '提高虾群的抗病能力，降低疾病风险'),
    ('medication2024011220', 'pond10', '2024-01-20 18:00:00', '水产养殖工程师', '强化养殖剂', 210, '均匀喷洒', '用于加强虾塘水质管理，促进虾体生长'),
    ('medication2024011221', 'pond11', '2024-01-21 20:45:00', '水生生态学家', '虫药散', 220, '均匀撒播', '用于预防和治疗虾塘中的寄生虫病'),
    ('medication2024011222', 'pond12', '2024-01-22 22:15:00', '养殖研究员', '饲料加强剂', 230, '溶解于水中', '增强饲料的营养价值，提高虾体免疫力'),
    ('medication2024011223', 'pond13', '2024-01-23 23:30:00', '虾塘养殖顾问', '疾病防控药', 240, '混入饲料中', '预防和控制虾塘中的常见疾病'),
    ('medication2024011224', 'pond02', '2024-01-24 07:00:00', '虾塘兽医', '养虾抗菌素', 250, '投饵法', '用于治疗虾体感染疾病，提高存活率'),
    ('medication2024011225', 'pond05', '2024-01-25 08:30:00', '水产学者', '生态养护剂', 260, '水中溶解', '用于维持虾塘生态平衡，促进虾体健康'),
    ('medication2024011226', 'pond06', '2024-01-26 10:15:00', '虾塘养殖经理', '维生素补充剂', 270, '溶解于水中', '补充虾体所需维生素，提高免疫力'),
    ('medication2024011227', 'pond07', '2024-01-27 12:45:00', '水产生物学家', '虾粮改良剂', 280, '均匀撒播', '改良虾塘水质，提高饲料利用率'),
    ('medication2024011228', 'pond08', '2024-01-28 15:00:00', '虾塘环境工程师', '水体净化剂', 290, '滴加法', '净化虾塘水质，降低污染物含量'),
    ('medication2024011229', 'pond09', '2024-01-29 16:30:00', '水产养殖顾问', '生态调理剂', 300, '混入水中', '调节虾塘水体PH值和溶解氧含量'),
    ('medication2024011230', 'pond01', '2024-01-30 18:00:00', '水产养殖专家', '虾体强壮剂', 310, '溶解于水中', '提高虾体的生长速度和抗病能力'),
    ('medication2024011231', 'pond01', '2024-01-31 20:45:00', '虾塘水质监测员', '免疫增强剂', 320, '溶解于水中', '增强虾体的免疫功能，降低感染风险'),
    ('medication2024011232', 'pond02', '2024-02-01 22:15:00', '虾塘生态专家', '水生生态药', 330, '水中溶解', '用于调节虾塘生态系统，促进虾体健康'),
    ('medication2024011233', 'pond03', '2024-02-02 23:30:00', '水产生物学研究员', '水质优化剂', 340, '均匀喷洒', '优化虾塘水质，提高养殖效率');




-- 换水操作表
drop table if exists WaterChangeRecords;
CREATE TABLE IF NOT EXISTS WaterChangeRecords (
    RecordID  VARCHAR(20) PRIMARY KEY,     -- 记录ID
    PondID  VARCHAR(20),                                  -- 虾塘ID，关联虾塘管理表的虾塘ID
    ChangeTime DATETIME,                         -- 换水时间
    ChangeMethod VARCHAR(255),                   -- 换水方式
    rolename VARCHAR(50) NOT NULL,
    AddedWaterVolume FLOAT,                      -- 补充水量，单位：升
    DrainWaterVolume FLOAT,                      -- 排水量，单位：升
    Remarks TEXT,                              -- 备注
	imgsrc varchar(50)
);
select * from WaterChangeRecords;


-- 插入换水操作表的数据
INSERT INTO WaterChangeRecords (RecordID, PondID, ChangeTime, ChangeMethod, rolename, AddedWaterVolume, DrainWaterVolume, Remarks,imgsrc)
VALUES
('Change20240112B1', '虾塘A', '2024-04-01 08:00:00', 'B', '周二十三', 100, 80, '自来水供应', NULL),
('Change20240112B2', '虾塘E', '2024-04-05 10:30:00', 'B', '吴二十四', 120, 100, '补充水源', NULL),
('Change20240112B3', '虾塘E', '2024-04-10 13:00:00', 'B', '郑二十五', 150, 130, '加入活性氧', NULL),
('Change20240112B4', '虾塘A', '2024-04-15 15:30:00', 'B', '王二十六', 80, 60, '使用水处理剂', NULL),
('Change20240112B5', '虾塘A', '2024-04-20 18:00:00', 'B', '张二十七', 110, 90, '自然降雨补充', NULL),
('Change20240112A4', '虾塘E', '2024-03-05 10:30:00', 'A', '赵六', 80, 60, '调整水质', NULL),
('Change20240112A5', '虾塘A', '2024-04-15 11:45:00', 'A', '钱七', 120, 100, '清理底泥', NULL),
('Change20240112A6', '虾塘A', '2024-03-06 14:00:00', 'A', '孙八', 100, 80, '补充水源', NULL),
('Change20240112A7', '虾塘A', '2024-03-07 16:30:00', 'A', '周九', 150, 120, '正常换水', NULL),
('Change20240112A8', '虾塘A', '2024-04-18 08:15:00', 'A', '吴十', 90, 70, '排除污染', NULL),
('Change20240112A9', '虾塘A', '2024-03-08 10:45:00', 'A', '郑十一', 110, 90, '增加溶解氧', NULL),
('Change20240112A10', '虾塘A', '2024-03-09 13:00:00', 'A', '王十二', 130, 100, '清理底泥', NULL),
('Change20240112A11', '虾塘E', '2024-04-20 15:30:00', 'A', '赵十三', 70, 50, '补充水源', NULL),
('Change20240112A12', '虾塘E', '2024-03-10 17:45:00', 'A', '钱十四', 120, 100, '排除异味', NULL),
('Change20240112A13', '虾塘E', '2024-03-11 20:00:00', 'A', '孙十五', 100, 80, '调整水质', NULL),
('Change20240112A14', '虾塘E', '2024-03-12 22:30:00', 'A', '周十六', 140, 120, '正常换水', NULL),
('Change20240112A15', '虾塘E', '2024-03-13 08:45:00', 'A', '吴十七', 160, 140, '清理底泥和杂质', NULL),
('Change20240112A16', '虾塘E', '2024-03-14 11:00:00', 'A', '郑十八', 90, 70, '补充水源', NULL),
('Change20240112A17', '虾塘E', '2024-03-15 13:15:00', 'A', '王十九', 110, 90, '调整水质', NULL),
('Change20240112A18', '虾塘E', '2024-03-16 15:45:00', 'A', '张二十', 120, 100, '清理底泥', NULL),
('Change20240112A19', '虾塘E', '2024-03-17 18:00:00', 'A', '李二十一', 130, 110, '增加溶解氧', NULL),
('Change20240112A20', '虾塘E', '2024-03-18 20:30:00', 'A', '孙二十二', 150, 130, '正常换水', NULL);
UPDATE WaterChangeRecords 
SET 
    ChangeMethod = REPLACE(ChangeMethod, 'B', '进水'),
    ChangeMethod = REPLACE(ChangeMethod, 'A', '排水');

-- 收获操作表
drop table if exists Harvest;
CREATE TABLE IF NOT EXISTS Harvest (
    RecordID VARCHAR(20) PRIMARY KEY,     -- 记录ID
    PondID VARCHAR(20),                    -- 虾塘ID，关联虾塘管理表的虾塘ID
    HarvestTime DATETIME,                  -- 收获时间
    roleName VARCHAR(50) NOT NULL,    -- 收获人姓名，非空
    HarvestMethod VARCHAR(255),            -- 收获方式
	Seedlingname VARCHAR(255),
    SmallShrimps FLOAT,                    -- 小虾数量
    LargeShrimps FLOAT,                    -- 大虾数量
    TotalWeight FLOAT,                     -- 总重量，单位：克
    Remarks TEXT,
    imgsrc varchar(50)-- 备注
);
select * from Harvest;
-- 插入收获操作表的数据
INSERT INTO Harvest (RecordID, PondID, HarvestTime, roleName, HarvestMethod, SmallShrimps, LargeShrimps, TotalWeight, Remarks)
VALUES
('harvest20240112A1', 'pond01', '2024-02-28 10:00:00', '张三', '手工收获', 200, 100, 500, '正常收获'),
('harvest20240112B1', 'pond02', '2024-02-28 14:30:00', '李四', '机械收获', 150, 80, 300, '使用自动收获机'),
('harvest20240112A2', 'pond03', '2024-03-01 11:45:00', '王五', '手工收获', 180, 120, 400, '小虾较多，手动筛选'),
('harvest20240112A3', 'pond04', '2024-03-05 10:00:00', '赵六', 'A', 220, 130, 480, '手工筛选'),
('harvest20240112B2', 'pond05', '2024-03-10 12:30:00', '钱七', 'B', 190, 150, 420, '使用机械收获工具'),
('harvest20240112A4', 'pond06', '2024-03-15 15:45:00', '孙八', 'A', 180, 110, 390, '手工挑选优质虾'),
('harvest20240112B3', 'pond07', '2024-03-20 18:00:00', '周九', 'B', 160, 100, 340, '机械分拣和收集'),
('harvest20240112A5', 'pond08', '2024-03-25 20:15:00', '吴十', 'A', 200, 120, 450, '手工收获，保留大虾'),
('harvest20240112B4', 'pond09', '2024-04-01 08:30:00', '郑十一', 'B', 170, 90, 320, '使用收获机进行快速收集'),
('harvest20240112A6', 'pond10', '2024-04-05 10:45:00', '王十二', 'A', 190, 110, 400, '人工分拣，分批收获'),
('harvest20240112B5', 'pond11', '2024-04-10 12:00:00', '赵十三', 'B', 150, 100, 270, '自动机械装袋收集'),
('harvest20240112A7', 'pond12', '2024-04-15 14:15:00', '钱十四', 'A', 210, 120, 460, '手工收获，分级加工'),
('harvest20240112B6', 'pond13', '2024-04-20 16:30:00', '孙十五', 'B', 180, 130, 380, '自动机械筛选，高效收集'),
('harvest20240112A8', 'pond14', '2024-04-25 18:45:00', '周十六', 'A', 220, 140, 480, '手工分拣，去除杂质'),
('harvest20240112B7', 'pond15', '2024-04-30 20:00:00', '吴十七', 'B', 200, 150, 400, '自动收获机一次性收集'),
('harvest20240112A9', 'pond16', '2024-05-05 22:15:00', '郑十八', 'A', 180, 130, 380, '人工挑选优质虾'),
('harvest20240112B8', 'pond17', '2024-05-10 09:30:00', '王十九', 'B', 170, 110, 340, '机械装袋收集'),
('harvest20240112A10', 'pond18', '2024-05-15 11:45:00', '张二十', 'A', 190, 120, 420, '人工分拣，分类称重');
-- 报警数统计
-- 删除已存在的表
DROP TABLE IF EXISTS alarmcounts;

-- 创建表
CREATE TABLE alarmcounts (
    id varchar(20) PRIMARY KEY,
    alarmtype VARCHAR(50) UNIQUE NOT NULL,
    alarmcount INT,
    highcount FLOAT,
    lowcount FLOAT
);
select * from alarmcounts;
-- 插入数据
INSERT INTO alarmcounts (id,alarmtype, alarmcount,highcount,lowcount) VALUES
('A1', '药品不足', 0,0,0),
('A2', '饲料不足', 0,0,0),
('A3', '药品过期', 0,0,0),
('A4', '饲料过期', 0,0,0),
('depth', '水位报警', 1,60,50),
('phlevel', 'pH值报警', 0,8.5,7.2),
('turbidity', '浊度报警', 0,30,20),
('A8', '病虫害报警', 0,0,0),
('A9', '温度报警', 0,35,10),
('dissolvedoxygen', '溶解氧报警',0,25,5);
select * from alarmcounts;
DROP PROCEDURE IF EXISTS incrementAlarmCount;

DELIMITER //

CREATE PROCEDURE incrementAlarmCount(IN alarmid VARCHAR(10))
BEGIN
    UPDATE alarmcounts
    SET alarmcount = alarmcount + 1
    WHERE id = alarmid;
END//

DELIMITER ;
call incrementAlarmCount('A1');
-- 饲料进货表
drop table if exists FeedPur;
CREATE TABLE FeedPur (
    purchaseBatchId VARCHAR(55) PRIMARY KEY,
    purchaseDate DATE NOT NULL,
    agent VARCHAR(55) NOT NULL,
    totalPrice DECIMAL(10,2) COMMENT ''
);
INSERT INTO FeedPur (purchaseBatchId, purchaseDate, agent) VALUES
('2024021501', '2024-02-15', 'AgentA'),
('2024021502', '2024-02-15', 'AgentB'),
('2024021601', '2024-02-16', 'AgentC'),
('2024021602', '2024-02-16', 'AgentA'),
('2024021701', '2024-02-17', 'AgentB'),
('2024021801', '2024-02-18', 'AgentA'),
('2024021802', '2024-02-18', 'AgentB'),
('2024021803', '2024-02-18', 'AgentC'),
('2024021804', '2024-02-18', 'AgentA'),
('2024021503', '2024-02-15', 'AgentB'),
('2024021504', '2024-02-15', 'AgentA'),
('2024021505', '2024-02-15', 'AgentB'),
('2024021603', '2024-02-16', 'AgentC'),
('2024021604', '2024-02-16', 'AgentA'),
('2024021901', '2024-02-19', 'AgentB'),
('2024021902', '2024-02-19', 'AgentA'),
('2024021903', '2024-02-19', 'AgentB'),
('2024022001', '2024-02-20', 'AgentC'),
('2024022002', '2024-02-20', 'AgentA'),
('2024061701', '2024-06-17', 'AgentB'),
('2024061801', '2024-06-18', 'AgentA'),
('2024061802', '2024-06-18', 'AgentB'),
('2024061901', '2024-06-19', 'AgentC'),
('2024121001', '2024-12-10', 'AgentA'),
('2024121002', '2024-12-10', 'AgentB'),
('2024121003', '2024-12-10', 'AgentB'),
('2024121004', '2024-12-10', 'AgentB'),
('2024121005', '2024-12-10', 'AgentB'),
('2024121006', '2024-12-10', 'AgentB'),
('2024121007', '2024-12-10', 'AgentB'),
('2024121008', '2024-12-10', 'AgentB'),
('2024050101', '2024-05-01', 'AgentA'),
('2024050201', '2024-05-02', 'AgentB'),
('2024050301', '2024-05-03', 'AgentC'),
('2024050401', '2024-05-04', 'AgentA'),
('2024050501', '2024-05-05', 'AgentB'),
('2024050601', '2024-05-06', 'AgentC'),
('2024050701', '2024-05-07', 'AgentA'),
('2024050801', '2024-05-08', 'AgentB'),
('2024050901', '2024-05-09', 'AgentC'),
('2024051001', '2024-05-10', 'AgentA'),
('2024051101', '2024-05-11', 'AgentB'),
('2024051201', '2024-05-12', 'AgentC'),
('2024051301', '2024-05-13', 'AgentA'),
('2024051401', '2024-05-14', 'AgentB'),
('2024051501', '2024-05-15', 'AgentC'),
('2024051601', '2024-05-16', 'AgentA'),
('2024051701', '2024-05-17', 'AgentB'),
('2024051801', '2024-05-18', 'AgentC'),
('2024051901', '2024-05-19', 'AgentA'),
('2024052001', '2024-05-20', 'AgentB'),
('2024060101', '2024-06-01', 'AgentC'),
('2024060201', '2024-06-02', 'AgentA'),
('2024060301', '2024-06-03', 'AgentB'),
('2024060401', '2024-06-04', 'AgentC'),
('2024060501', '2024-06-05', 'AgentA'),
('2024060601', '2024-06-06', 'AgentB'),
('2024060701', '2024-06-07', 'AgentC'),
('2024060801', '2024-06-08', 'AgentA'),
('2024060901', '2024-06-09', 'AgentB'),
('2024061001', '2024-06-10', 'AgentC');

select * from FeedPur;
  -- 饲料进货明细表
drop table if exists FeedPuritems;
CREATE TABLE FeedPuritems (
	id INT PRIMARY KEY AUTO_INCREMENT,
	purchaseBatchId VARCHAR(55) COMMENT '批次',
    FeedingID VARCHAR(10) COMMENT '饲料唯一标识',
    FeedingName VARCHAR(255) COMMENT '饲料名称',
    PurchaseDate DATE COMMENT '进货日期',
    ExpiryDate DATE COMMENT '饲料过期日期',
    Quantity INT COMMENT '进货数量',
    unitPrice DECIMAL(10,2) COMMENT '进货单价',
    TotalPrice DECIMAL(12,2) COMMENT '进货总额',
    Supplier VARCHAR(100) COMMENT '供应商'
);
INSERT INTO FeedPuritems 
    (purchaseBatchId, FeedingID, FeedingName, PurchaseDate, ExpiryDate, Quantity, unitPrice, TotalPrice, Supplier)
VALUES
 ('2024021501', 'feeding001', '斑节对虾饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 100, 5.50, 550.00, '供应商A'),
('2024021501', 'feeding011', '南美白对虾配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 100, 5.50, 550.00, '供应商A'),
('2024021501', 'feeding007', '对虾配合饲料','2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 100, 5.50, 550.00, '供应商A'),
('2024021501',  'feeding016', '海川牌对虾配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 100, 5.50, 550.00, '供应商A'),
('2024021501', 'feeding003', '南美白对虾专用配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 100, 5.50, 550.00, '供应商A'),
('2024021502', 'feeding002', '草虾配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 120, 4.80, 576.00, '供应商B'),
('2024021601', 'feeding003', '南美白对虾专用配合饲料', '2024-02-16', DATE_ADD('2024-02-16', INTERVAL 6 MONTH), 80, 3.20, 256.00, '供应商C'),
('2024021602', 'feeding004', '海龙斑节饲料', '2024-02-16', DATE_ADD('2024-02-16', INTERVAL 6 MONTH), 150, 6.20, 930.00, '供应商D'),
('2024021701', 'feeding007', '对虾配合饲料', '2024-02-17', DATE_ADD('2024-02-17', INTERVAL 6 MONTH), 90, 4.50, 405.00, '供应商E'),
('2024021801', 'feeding006', '海朋牌虾配合饲料', '2024-02-18', DATE_ADD('2024-02-18', INTERVAL 6 MONTH), 110, 5.00, 550.00, '供应商F'),
('2024021802', 'feeding007', '对虾配合饲料', '2024-02-18', DATE_ADD('2024-02-18', INTERVAL 6 MONTH), 100, 4.20, 420.00, '供应商G'),
('2024021803', 'feeding008', '对虾配合料南美白对虾配合饲料', '2024-02-18', DATE_ADD('2024-02-18', INTERVAL 6 MONTH), 130, 6.00, 780.00, '供应商H'),
('2024021804', 'feeding009', '青岛海森特', '2024-02-18', DATE_ADD('2024-02-18', INTERVAL 6 MONTH), 140, 7.00, 980.00, '供应商I'),
('2024021503', 'feeding010', '103LP池塘养鱼浮性配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 160, 8.00, 1280.00, '供应商J'),
('2024021504', 'feeding011', '南美白对虾配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 170, 8.50, 1445.00, '供应商K'),
('2024021505', 'feeding007', '对虾配合饲料', '2024-02-15', DATE_ADD('2024-02-15', INTERVAL 6 MONTH), 180, 9.00, 1620.00, '供应商L'),
('2024021603', 'feeding011', '南美白对虾配合饲料', '2024-02-16', DATE_ADD('2024-02-16', INTERVAL 6 MONTH), 190, 9.50, 1805.00, '供应商M'),
('2024021604', 'feeding014', '斑节对虾配合饲料', '2024-02-16', DATE_ADD('2024-02-16', INTERVAL 6 MONTH), 200, 10.00, 2000.00, '供应商N'),
('2024021901', 'feeding007', '对虾配合饲料', '2024-02-19', DATE_ADD('2024-02-19', INTERVAL 6 MONTH), 210, 10.50, 2205.00, '供应商O'),
('2024021902', 'feeding016', '海川牌对虾配合饲料', '2024-02-19', DATE_ADD('2024-02-19', INTERVAL 6 MONTH), 220, 11.00, 2420.00, '供应商P'),
('2024021903', 'feeding003', '南美白对虾专用配合饲料', '2024-02-19', DATE_ADD('2024-02-19', INTERVAL 6 MONTH), 230, 11.50, 2645.00, '供应商Q'),
('2024022001', 'feeding011', '南美白对虾配合饲料', '2024-02-20', DATE_ADD('2024-02-20', INTERVAL 6 MONTH), 240, 12.00, 2880.00, '供应商R'),
('2024022002', 'feeding014', '斑节对虾配合饲料', '2024-02-20', DATE_ADD('2024-02-20', INTERVAL 6 MONTH), 250, 12.50, 3125.00, '供应商S'),
('2024061701', 'feeding007', '对虾配合饲料', '2024-06-17', DATE_ADD('2024-06-17', INTERVAL 6 MONTH), 260, 13.00, 3380.00, '供应商T'),
('2024061801', 'feeding011', '南美白对虾配合饲料', '2024-06-18', DATE_ADD('2024-06-18', INTERVAL 6 MONTH), 270, 13.50, 3645.00, '供应商U'),
('2024061802', 'feeding014', '斑节对虾配合饲料', '2024-06-18', DATE_ADD('2024-06-18', INTERVAL 6 MONTH), 280, 14.00, 3920.00, '供应商V'),
('2024061901', 'feeding007', '对虾配合饲料', '2024-06-19', DATE_ADD('2024-06-19', INTERVAL 6 MONTH), 290, 14.50, 4215.00, '供应商W'),
('2024121001', 'feeding011', '南美白对虾配合饲料', '2024-12-10', DATE_ADD('2024-12-10', INTERVAL 6 MONTH), 300, 15.00, 4530.00, '供应商X'),
('2024121002', 'feeding014', '斑节对虾配合饲料', '2024-12-10', DATE_ADD('2024-12-10', INTERVAL 6 MONTH), 310, 15.50, 4875.00, '供应商Y'),
('2024121003', 'feeding017', '水产养殖复合微生物生物菌剂', '2024-05-01', DATE_ADD('2024-05-01', INTERVAL 6 MONTH), 320, 16.00, 5240.00, '供应商Z'),
('2024121004', 'feeding018', '水益肥', '2024-12-10', DATE_ADD('2024-12-10', INTERVAL 6 MONTH), 300, 15.00, 4530.00, '供应商X'),
('2024121005', 'feeding019', '农家有机肥', '2024-12-10', DATE_ADD('2024-12-10', INTERVAL 6 MONTH), 310, 15.50, 4875.00, '供应商Y'),
('2024121006', 'feeding020', '钾肥', '2024-05-01', DATE_ADD('2024-05-01', INTERVAL 6 MONTH), 320, 16.00, 5240.00, '供应商Z'),
('2024121007', 'feeding021', '氮磷钾复合肥', '2024-12-10', DATE_ADD('2024-12-10', INTERVAL 6 MONTH), 300, 15.00, 4530.00, '供应商X'),
('2024121008', 'feeding022', '氮肥', '2024-12-10', DATE_ADD('2024-12-10', INTERVAL 6 MONTH), 310, 15.50, 4875.00, '供应商Y');

select * from FeedPuritems;
-- 饲料库存表
drop table if exists feedStock;
	CREATE TABLE feedStock (
		FeedingID VARCHAR(10) PRIMARY KEY COMMENT '饲料唯一标识',
		FeedingName VARCHAR(255) COMMENT '饲料名称',
		TotalQuantity INT COMMENT '总库存数量',
		UsedQuantity INT COMMENT '已使用数量',
		StockQuantity INT COMMENT '库存数量',
		TotalTotalprice DECIMAL(18,10) COMMENT '总库存总额',
		AverageUnitPrice DECIMAL(18,10) COMMENT '平均库存单价',
		MinStockLevel INT COMMENT '最低警戒库存',
		Useage VARCHAR(255) COMMENT '用途',
		LastPurchaseDate DATE COMMENT '最近过期日期',
		LastPurchaseBatchId VARCHAR(55) COMMENT '最近进货批次',
		Supplier VARCHAR(55) COMMENT '供应商'
	);

select * from feedStockreally;
select * from feedStock;
drop table if exists feedStockreally;
	CREATE TABLE feedStockreally (
		FeedingID VARCHAR(10) PRIMARY KEY COMMENT '饲料唯一标识',
		FeedingName VARCHAR(255) COMMENT '饲料名称',
		TotalQuantity INT COMMENT '总库存数量',
		UsedQuantity INT COMMENT '已使用数量',
		StockQuantity INT COMMENT '库存数量',
		TotalTotalprice DECIMAL(18,10) COMMENT '总库存总额',
		AverageUnitPrice DECIMAL(18,10) COMMENT '平均库存单价',
		MinStockLevel INT COMMENT '最低警戒库存',
		Useage VARCHAR(255) COMMENT '用途',
		LastPurchaseDate DATE COMMENT '最近过期日期',
		LastPurchaseBatchId VARCHAR(55) COMMENT '最近进货批次',
		Supplier VARCHAR(55) COMMENT '供应商'
	);
INSERT INTO feedStock (FeedingID, FeedingName, TotalQuantity, UsedQuantity, TotalTotalprice, AverageUnitPrice, MinStockLevel, Useage, LastPurchaseDate, LastPurchaseBatchId, Supplier)
SELECT FeedingID, FeedingName, TotalQuantity, UsedQuantity, TotalTotalprice, AverageUnitPrice, MinStockLevel, Useage, LastPurchaseDate, LastPurchaseBatchId, Supplier
FROM feedStockreally;
    

DROP PROCEDURE IF EXISTS UpdatefeedStock1;
DELIMITER //
CREATE PROCEDURE UpdatefeedStock1()
BEGIN
	SET SQL_SAFE_UPDATES = false;
    -- 计算库存数量并更新
    UPDATE feedStock
    SET StockQuantity = CASE
                            WHEN TotalQuantity - UsedQuantity < 0 THEN 0
                            ELSE TotalQuantity - UsedQuantity
                        END
    WHERE FeedingID IS NOT NULL;
    -- 如果需要执行其他操作，可以在此处添加
END //
DELIMITER ;
CALL UpdatefeedStock1();



DROP PROCEDURE IF EXISTS UpdatefeedStock;
DELIMITER //

CREATE PROCEDURE UpdatefeedStock()
BEGIN
    SET SQL_SAFE_UPDATES = false;

    -- 更新数据
    UPDATE feedStock fs
    INNER JOIN (
        SELECT 
            FeedingID,
            FeedingName,
            SUM(Quantity) AS TotalQuantity,
            SUM(Totalprice) AS TotalTotalprice,
            ROUND(AVG(UnitPrice), 2) AS AverageUnitPrice,
            MIN(ExpiryDate) AS LastPurchaseDate,
            MAX(purchaseBatchId) AS LastPurchaseBatchId,
            MAX(Supplier) AS Supplier
        FROM FeedPuritems
        GROUP BY FeedingID
    ) fp ON fs.FeedingID = fp.FeedingID
    SET 
        fs.FeedingName = fp.FeedingName,
        fs.TotalQuantity = fp.TotalQuantity,
        fs.TotalTotalprice = fp.TotalTotalprice,
        fs.AverageUnitPrice = fp.AverageUnitPrice,
        fs.LastPurchaseDate = fp.LastPurchaseDate,
        fs.LastPurchaseBatchId = fp.LastPurchaseBatchId,
        fs.Supplier = fp.Supplier;

END //

DELIMITER ;

  INSERT INTO feedStock (FeedingID, FeedingName, UsedQuantity,StockQuantity,TotalQuantity, TotalTotalprice, AverageUnitPrice, LastPurchaseDate, LastPurchaseBatchId, Supplier,MinStockLevel)
    SELECT 
        FeedingID,
        FeedingName,
         0 as UsedQuantity,
         SUM(Quantity) as StockQuantity,
        SUM(Quantity) AS TotalQuantity,
        SUM(Totalprice) AS TotalTotalprice,
        ROUND(AVG(UnitPrice), 2) AS AverageUnitPrice,
        MIN(ExpiryDate) AS LastPurchaseDate,
        MAX(purchaseBatchId) AS LastPurchaseBatchId,
        MAX(Supplier) AS Supplier,
            20 as MinStockLevel
    FROM FeedPuritems
    GROUP BY FeedingID;
    

call UpdatefeedStock();
select * from feedStock;

DROP PROCEDURE IF EXISTS UpdatefeedStock1;

DELIMITER //
CREATE PROCEDURE UpdatefeedStock1()
BEGIN
    -- 计算库存数量并更新
    UPDATE feedStock
    SET 
        StockQuantity = CASE
                            WHEN TotalQuantity - UsedQuantity < 0 THEN 0
                            ELSE TotalQuantity - UsedQuantity
                        END,
        TotalTotalprice = CASE
                             WHEN TotalQuantity - UsedQuantity < 0 THEN 0
                             ELSE (TotalQuantity - UsedQuantity) * AverageUnitPrice
                         END
    WHERE FeedingID IS NOT NULL;
    
    -- 如果需要执行其他操作，可以在此处添加
END //

DELIMITER ;

CALL UpdatefeedStock1();






    
  -- 预警表
drop table if exists WarningTable;
CREATE TABLE WarningTable (
  WarningName VARCHAR(255) PRIMARY KEY COMMENT '报警名称',
    WarningTime VARCHAR(255) COMMENT '报警时间',
    WarningType VARCHAR(255) COMMENT '报警类型',
    StockQuantity float COMMENT '库存数量',
    AlertLevel float COMMENT '警戒值',
    Suggestion text,
     farmid VARCHAR(15) ,
    companyname VARCHAR(100),
	Email VARCHAR(30) COMMENT '电子邮件'
);
INSERT INTO WarningTable (WarningType, WarningName, StockQuantity, AlertLevel)
VALUES ('库存不足', '药品名称', 50, 50);
select * from WarningTable;
INSERT INTO WarningTable (WarningName, WarningTime, WarningType,Suggestion, farmid, companyname, Email) 
VALUES ('软壳病', '2024-05-19 08:00:00', '病虫害', '建议投放效敏生态菌', 'farm001', '浙江金华', '2529808965@qq.com');

-- 培训信息表
drop table if exists TrainingInformation;
CREATE TABLE TrainingInformation (
    TrainingID VARCHAR(55)  PRIMARY KEY,
    TrainingTime DATETIME,
    TrainingContent TEXT ,
    Participants VARCHAR(55),
    Speaker VARCHAR(55) 
);
-- 插入培训信息记录
INSERT INTO TrainingInformation (TrainingID, TrainingTime, TrainingContent, Participants, Speaker) VALUES
    ('train20210516', '2024-04-05 08:30:00', '青虾生长发育及饲料配制', '', '专家赵六'),
    ('train20200516', '2024-04-15 11:00:00', '青虾水产疫病防治', '', '资深技术员刘七'),
    ('train20190516', '2024-05-02 13:45:00', '青虾水质监测与调控', '', '高级工程师张八'),
    ('train20180516', '2024-05-20 10:30:00', '青虾养殖设备维护与管理', '', '技术总监李九'),
    ('train20170516', '2024-06-08 09:15:00', '青虾饲料营养与喂养技术', '', '养殖专家王十'),
    ('train20160516', '2024-06-25 14:00:00', '青虾养殖池塘设计与建设', '', '水产工程师赵十一'),
    ('train20150516', '2024-07-12 11:30:00', '青虾养殖场环境保护与治理', '', '环保专家刘十二'),
    ('train20140516', '2024-07-30 08:00:00', '青虾疫病防控与药物应用', '', '水产药理学家张十三'),
    ('train20130516', '2024-08-16 12:45:00', '青虾生态养殖与环保技术', '', '生态学家李十四'),
    ('train20120516', '2024-09-02 09:30:00', '青虾市场营销与品牌建设', '', '营销专家王十五'),
    ('train20110516', '2024-09-20 14:15:00', '青虾价格波动及市场预测', '', '经济学者赵十六'),
    ('train20100516', '2024-10-05 10:45:00', '青虾养殖损失与风险管理', '', '风险管理师刘十七'),
    ('train20090516', '2024-10-22 08:15:00', '青虾养殖品质控制与质量检测', '', '品质专家张十八'),
    ('train20080516', '2024-11-08 13:00:00', '青虾养殖投资与成本控制', '', '财务顾问李十九'),
    ('train20070516', '2024-11-25 11:30:00', '青虾养殖法律法规与政策解读', '', '法律顾问王二十'),
    ('train20060516', '2024-12-12 09:00:00', '青虾养殖技术研究与创新', '', '研发总监赵二十一'),
    ('train20050516', '2024-12-30 14:30:00', '青虾养殖风景区规划与建设', '', '规划设计师刘二十二'),
    ('train20040516', '2025-01-16 10:00:00', '青虾养殖产业发展趋势与前景', '', '行业分析师张二十三'),
    ('train20030516', '2025-02-02 13:45:00', '青虾养殖国际合作与交流', '', '国际合作专员李二十四'),
    ('train20020516', '2025-02-19 09:30:00', '青虾养殖科技创新与应用', '', '科技创新专家王二十五');

  -- 质检表
  select * from shrimpquality;
  drop table if exists shrimpquality;
CREATE TABLE shrimpquality (
  
    purchasebatchid VARCHAR(55) PRIMARY KEY,  -- 采购批次编号
    purchasedate DATE,  -- 采购日期
    suppliername VARCHAR(255),  -- 供应商名称
    shrimpspecies VARCHAR(255),  -- 青虾品种
    origin VARCHAR(255),  -- 产地
    weight DECIMAL(10, 2),  -- 重量
    inspectiondate DATE,  -- 检测日期
    appearancecheck VARCHAR(255),  -- 外观检查
    colorcheck VARCHAR(255), -- 色泽检查
    texturecheck VARCHAR(255), -- 体表检查
    musclecheck VARCHAR(255), -- 肌肉检查
    odorcheck VARCHAR(255),  -- 气味检查
    chemicalcheck VARCHAR(255), -- 化学检测
    ispass BOOLEAN,  -- 是否合格
    -- 备注信息
    remarks TEXT  -- 备注
);
-- 插入模拟数据
INSERT INTO shrimpquality (purchasebatchid, purchasedate, suppliername, shrimpspecies, origin, weight, inspectiondate, appearancecheck, colorcheck, texturecheck, musclecheck, odorcheck, chemicalcheck, ispass, remarks) VALUES
    ('farm00420201228', '2024-03-25', '供应商A', '白虾', '中国', 10.5, '2024-03-26', '外观正常，无损伤', '色泽鲜艳', '表面光滑', '肌肉丰满', '无异味', 'pH值正常，水分含量合格', TRUE, '质量良好'),
    ('farm00120240420', '2024-03-26', '供应商B', '虎虾', '越南', 8.2, '2024-03-27', '外观正常', '色泽均匀', '无明显污染', '肌肉结实', '无异常气味', '微生物指标符合标准', TRUE, '合格'),
    ('farm00220210704', '2024-04-01', '江苏苏州', '太湖一号', '江苏', '10.20', '2024-04-08', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('farm00220210906', '2024-04-07', '供应商C', '太湖三号', '浙江', '8.80', '2024-04-09', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('farm00220211108', '2024-04-13', '江苏南京', '太湖二号', '江苏', '9.50', '2024-04-16', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('farm00220240421', '2024-04-19', '供应商D', '太湖一号', '浙江', '11.00', '2024-04-22', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('farm00320240421', '2024-04-25', '江苏无锡', '太湖三号', '江苏', '9.80', '2024-04-28', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('farm00420211007', '2024-05-01', '供应商E', '太湖一号', '浙江', '10.80', '2024-05-04', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('farm00420211209', '2024-05-07', '江苏常州', '太湖二号', '江苏', '9.20', '2024-05-10', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('farm00420240421', '2024-05-13', '供应商F', '太湖三号', '浙江', '8.60', '2024-05-16', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('PB011', '2024-05-19', '江苏扬州', '太湖一号', '江苏', '10.30', '2024-05-22', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('PB012', '2024-05-25', '供应商G', '太湖二号', '浙江', '9.90', '2024-05-28', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('PB013', '2024-06-01', '江苏镇江', '太湖三号', '江苏', '9.70', '2024-06-04', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('PB014', '2024-06-07', '供应商H', '太湖一号', '浙江', '10.50', '2024-06-10', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('PB015', '2024-06-13', '江苏苏州', '太湖二号', '江苏', '9.40', '2024-06-16', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('PB016', '2024-06-19', '供应商I', '太湖三号', '浙江', '8.70', '2024-06-22', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('PB017', '2024-06-25', '江苏南京', '太湖一号', '江苏', '10.20', '2024-06-28', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('PB018', '2024-07-01', '供应商J', '太湖二号', '浙江', '9.80', '2024-07-04', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格'),
('PB019', '2024-07-07', '江苏无锡', '太湖三号', '江苏', '9.90', '2024-07-10', '正常', '正常', '正常', '正常', '正常', '正常', '1', '质量良好'),
('PB020', '2024-07-13', '供应商K', '太湖一号', '浙江', '10.70', '2024-07-16', '正常', '正常', '正常', '正常', '正常', '正常', '1', '合格');



-- 订单表
drop table if exists purchaseorders;
CREATE TABLE purchaseorders (
    -- 订单信息
    orderid VARCHAR(55) PRIMARY KEY , -- 订单编号
    orderdate DATE, -- 下单日期
    suppliername VARCHAR(255), -- 供应商名称
    totalamount DECIMAL(10, 2), -- 订单总金额
    -- 青虾信息
    shrimpspecies VARCHAR(255), -- 青虾品种
    shrimpquantity INT, -- 青虾数量
    unitprice DECIMAL(10, 2), -- 单价
    totalprice DECIMAL(10, 2),
    -- 订单状态
    orderstatus VARCHAR(50) -- 订单状态（如已下单、已发货、已完成等）
);
select * from purchaseorders;
INSERT INTO purchaseorders (orderid, orderdate, suppliername, totalamount, shrimpspecies, shrimpquantity, unitprice, totalprice, orderstatus) 
VALUES 
('farm00120231225', '2023-12-25', 'farm001', 500.00, '太湖一号', 100, 5.00, 500.00, '已下单'),
('farm00220240126', '2024-01-26', 'farm002', 800.00, '太湖一号', 200, 4.00, 800.00, '已下单'),
('farm00320240227', '2024-02-27', 'farm003', 1200.00, '太湖一号', 300, 6.00, 1200.00, '已下单'),
('farm00420201228', '2020-12-28', 'farm004', 600.00, '太湖一号', 150, 4.00, 600.00, '已下单'),
('farm00520201228', '2020-12-28', 'farm005', 600.00, '太湖一号', 150, 4.00, 600.00, '已下单'),
('farm00620201228', '2020-12-28', 'farm006', 600.00, '太湖一号', 150, 4.00, 600.00, '已下单'),
('farm00520210129', '2021-01-29', 'farm005', 900.00, '太湖一号', 180, 5.00, 900.00, '已下单'),
('farm00620210228', '2021-02-28', 'farm006', 1500.00, '太湖一号', 250, 6.00, 1500.00, '已下单'),
('farm00120210331', '2021-03-31', 'farm001', 400.00, '太湖一号', 80, 5.00, 400.00, '已下单'),
('farm00820210401', '2021-04-01', 'farm008', 700.00, '太湖一号', 140, 5.00, 700.00, '已下单'),
('farm00920210502', '2021-05-02', 'farm009', 300.00, '太湖一号', 100, 3.00, 300.00, '已下单'),
('farm01020210603', '2021-06-03', 'farm010', 1100.00, '太湖一号', 220, 5.00, 1100.00, '已下单'),
('farm00220210704', '2021-07-04', 'farm002', 600.00, '太湖一号', 120, 5.00, 600.00, '已下单'),
('farm00120210805', '2021-08-05', 'farm001', 800.00, '太湖一号', 160, 5.00, 800.00, '已下单'),
('farm00220210906', '2021-09-06', 'farm002', 900.00, '太湖一号', 180, 5.00, 900.00, '已下单'),
('farm00420211007', '2021-10-07', 'farm004', 1200.00, '太湖一号', 240, 5.00, 1200.00, '已下单'),
('farm00220211108', '2021-11-08', 'farm002', 500.00, '太湖一号', 100, 5.00, 500.00, '已下单'),
('farm00420211209', '2021-12-09', 'farm004', 1000.00, '太湖一号', 200, 5.00, 1000.00, '已下单'),
('farm00120220110', '2022-01-10', 'farm001', 1100.00, '太湖一号', 220, 5.00, 1100.00, '已下单'),
('farm00120220211', '2022-02-11', 'farm001', 1500.00, '太湖一号', 300, 5.00, 1500.00, '已下单'),
('farm00320220312', '2022-03-12', 'farm003', 600.00, '太湖一号', 120, 5.00, 600.00, '已下单'),
('farm00220220413', '2022-04-13', 'farm002', 800.00, '太湖一号', 160, 5.00, 800.00, '已下单'),
('farm00520220514', '2022-05-14', 'farm005', 900.00, '太湖一号', 180, 5.00, 900.00, '已下单'),
('farm00520220615', '2022-06-15', 'farm005', 1200.00, '太湖一号', 240, 5.00, 1200.00, '已下单'),
('farm00320220716', '2022-07-16', 'farm003', 500.00, '太湖一号', 100, 5.00, 500.00, '已下单'),
('farm00120220817', '2022-08-17', 'farm001', 1000.00, '太湖一号', 200, 5.00, 1000.00, '已下单'),
('farm00120220918', '2022-09-18', 'farm001', 1100.00, '太湖一号', 220, 5.00, 1100.00, '已下单'),
('farm00220221019', '2022-10-19', 'farm002', 1500.00, '太湖一号', 300, 5.00, 1500.00, '已下单'),
('farm00520221120', '2022-11-20', 'farm005', 600.00, '太湖一号', 120, 5.00, 600.00, '已下单'),
('farm00420221221', '2022-12-21', 'farm004', 800.00, '太湖一号', 160, 5.00, 800.00, '已下单'),
('farm00520230522', '2023-05-22', 'farm005', 900.00, '太湖一号', 180, 5.00, 900.00, '已下单'),
('farm00320230623', '2023-06-23', 'farm003', 1200.00, '太湖一号', 240, 5.00, 1200.00, '已下单'),
('farm00620230724', '2023-07-24', 'farm006', 1400.00, '太湖一号', 280, 5.00, 1400.00, '已下单'),
('farm00220230825', '2023-08-25', 'farm002', 1600.00, '太湖一号', 320, 5.00, 1600.00, '已下单'),
('farm00720230926', '2023-09-26', 'farm007', 1800.00, '太湖一号', 360, 5.00, 1800.00, '已下单'),
('farm00820231027', '2023-10-27', 'farm008', 2000.00, '太湖一号', 400, 5.00, 2000.00, '已下单'),
('farm00920231128', '2023-11-28', 'farm009', 2200.00, '太湖一号', 440, 5.00, 2200.00, '已下单'),
('farm01020231229', '2023-12-29', 'farm010', 2400.00, '太湖一号', 480, 5.00, 2400.00, '已下单'),
('farm01020240130', '2024-01-30', 'farm010', 2600.00, '太湖一号', 520, 5.00, 2600.00, '已下单'),
('farm01020240201', '2024-02-01', 'farm010', 2800.00, '太湖一号', 560, 5.00, 2800.00, '已下单'),
('farm01020240302', '2024-03-02', 'farm010', 3000.00, '太湖一号', 600, 5.00, 3000.00, '已下单'),
('farm01020240403', '2024-04-03', 'farm010', 3200.00, '太湖一号', 640, 5.00, 3200.00, '已下单'),
('farm00120240504', '2024-05-04', 'farm001', 3400.00, '太湖一号', 680, 5.00, 3400.00, '已下单'),
('farm00220240605', '2024-06-05', 'farm002', 3600.00, '太湖一号', 720, 5.00, 3600.00, '已下单'),
('farm00320240706', '2024-07-06', 'farm003', 3800.00, '太湖一号', 760, 5.00, 3800.00, '已下单'),
('farm00420240807', '2024-08-07', 'farm004', 4000.00, '太湖一号', 800, 5.00, 4000.00, '已下单'),
('farm00520240908', '2024-09-08', 'farm005', 4200.00, '太湖一号', 840, 5.00, 4200.00, '已下单'),
('farm00620241009', '2024-10-09', 'farm006', 4400.00, '太湖一号', 880, 5.00, 4400.00, '已下单'),
('farm00720241110', '2024-11-10', 'farm007', 4600.00, '太湖一号', 920, 5.00, 4600.00, '已下单'),
('farm00820241211', '2024-12-11', 'farm008', 4800.00, '太湖一号', 960, 5.00, 4800.00, '已下单'),
('farm00920250112', '2025-01-12', 'farm009', 5000.00, '太湖一号', 1000, 5.00, 5000.00, '已下单'),
('farm01020250213', '2025-02-13', 'farm010', 5200.00, '太湖一号', 1040, 5.00, 5200.00, '已下单'),
('farm00120250314', '2025-03-14', 'farm001', 5400.00, '太湖一号', 1080, 5.00, 5400.00, '已下单'),
('farm00220250415', '2025-04-15', 'farm002', 5600.00, '太湖一号', 1120, 5.00, 5600.00, '已下单'),
('farm00320250516', '2025-05-16', 'farm003', 5800.00, '太湖一号', 1160, 5.00, 5800.00, '已下单'),
('farm00420250617', '2025-06-17', 'farm004', 6000.00, '太湖一号', 1200, 5.00, 6000.00, '已下单'),
('farm00520250718', '2025-07-18', 'farm005', 6200.00, '太湖一号', 1240, 5.00, 6200.00, '已下单'),
('farm00620250819', '2025-08-19', 'farm006', 6400.00, '太湖一号', 1280, 5.00, 6400.00, '已下单'),
('farm00720250920', '2025-09-20', 'farm007', 6600.00, '太湖一号', 1320, 5.00, 6600.00, '已下单'),
('farm00820251021', '2025-10-21', 'farm008', 6800.00, '太湖一号', 1360, 5.00, 6800.00, '已下单'),
('farm00920251122', '2025-11-22', 'farm009', 7000.00, '太湖一号', 1400, 5.00, 7000.00, '已下单'),
('farm01020251223', '2025-12-23', 'farm010', 7200.00, '太湖一号', 1440, 5.00, 7200.00, '已下单');


-- 签约管理
select * from signingmanagement;
drop table if exists signingmanagement;
CREATE TABLE signingmanagement (
    signingid VARCHAR(255) PRIMARY KEY, -- 签约编号
    farmername VARCHAR(255), -- 养殖户姓名
    farmerid VARCHAR(255), -- 养殖户ID
    signingdate DATE, -- 签订日期
    contractstartdate DATE, -- 合同起始日期
    contractenddate DATE, -- 合同结束日期
    shrimpspecies VARCHAR(255), -- 虾的品种
    deliveryquantity INT, -- 交付数量
    deliveryperiod VARCHAR(50), -- 交付周期
    purchaseprice DECIMAL(10, 2), -- 收购价
    totalamount DECIMAL(10, 2), -- 总价款
    paymentmethod VARCHAR(50), -- 付款方式
    contractphoto VARCHAR(255), -- 合同照片路径
    dosage  VARCHAR(50)
);
INSERT INTO signingmanagement (signingid, farmername, farmerid, signingdate, contractstartdate, contractenddate, shrimpspecies, deliveryquantity, deliveryperiod, purchaseprice, totalamount, paymentmethod, contractphoto) VALUES
('SM001', '张三', 1, '2024-03-15', '2024-04-01', '2025-04-01', '太湖一号', 1000, '每天', 10.5, 10500, '微信', '/path/to/contract/photo1.jpg'),
('SM002', '李四', 2, '2024-03-20', '2024-05-01', '2025-05-01', '太湖三号', 800, '每季度', 12.8, 10240, '支付宝', '/path/to/contract/photo2.jpg'),
('SM003', '王五', 3, '2024-03-25', '2024-06-01', '2025-06-01', '太湖三号', 1200, '每月', 9.9, 11880, '银行转账', '/path/to/contract/photo3.jpg'),
('SM004', '赵六', 4, '2024-04-01', '2024-07-01', '2025-07-01', '太湖二号', 1500, '每周', 11.2, 16800, '微信', '/path/to/contract/photo4.jpg'),
('SM005', '钱七', 5, '2024-04-05', '2024-08-01', '2025-08-01', '太湖一号', 900, '每周', 13.5, 12150, '支付宝', '/path/to/contract/photo5.jpg'),
('SM006', '孙八', 6, '2024-04-10', '2024-09-01', '2025-09-01', '太湖二号', 1100, '每天', 10.0, 11000, '银行转账', '/path/to/contract/photo6.jpg'),
('SM007', '周九', 7, '2024-04-15', '2024-10-01', '2025-10-01', '太湖三号', 1000, '每月', 12.0, 12000, '微信', '/path/to/contract/photo7.jpg'),
('SM008', '吴十', 8, '2024-04-20', '2024-11-01', '2025-11-01', '太湖一号', 800, '每周', 11.8, 9440, '支付宝', '/path/to/contract/photo8.jpg'),
('SM009', '郑十一', 9, '2024-04-25', '2024-12-01', '2025-12-01', '太湖三号', 1200, '每季度', 9.5, 11400, '银行转账', '/path/to/contract/photo9.jpg'),
('SM010', '王十二', 10, '2024-05-01', '2025-01-01', '2026-01-01', '太湖二号', 1000, '每月', 10.5, 10500, '微信', '/path/to/contract/photo10.jpg'),
('SM011', '李十三', 11, '2024-05-05', '2025-02-01', '2026-02-01', '太湖一号', 800, '每周', 12.8, 10240, '支付宝', '/path/to/contract/photo11.jpg'),
('SM012', '张十四', 12, '2024-05-10', '2025-03-01', '2026-03-01', '太湖三号', 1200, '每季度', 9.9, 11880, '银行转账', '/path/to/contract/photo12.jpg'),
('SM013', '王十五', 13, '2024-05-15', '2025-04-01', '2026-04-01', '太湖二号', 1500, '每天', 11.2, 16800, '微信', '/path/to/contract/photo13.jpg'),
('SM014', '赵十六', 14, '2024-05-20', '2025-05-01', '2026-05-01', '太湖一号', 900, '每周', 13.5, 12150, '支付宝', '/path/to/contract/photo14.jpg'),
('SM015', '钱十七', 15, '2024-05-25', '2025-06-01', '2026-06-01', '太湖三号', 1100, '每天', 10.0, 11000, '银行转账', '/path/to/contract/photo15.jpg');

DROP PROCEDURE IF EXISTS calculateShrimpQuantity;
DELIMITER //

CREATE PROCEDURE calculateShrimpQuantity()
BEGIN
    -- 查询每个供应商的青虾数量并返回结果
    SELECT companyname, SUM(shrimpquantity) AS totalshrimpquantity
    FROM purchaseorders a join fishfarm b where a.suppliername=b.farmid
    GROUP BY suppliername;
END //

DELIMITER ;


call calculateShrimpQuantity();

select * from PestDiseaseRecord;
drop table if exists PestDiseaseRecord;
CREATE TABLE PestDiseaseRecord (
    RecordID VARCHAR(100) PRIMARY KEY, -- Unique identifier for the record
    PondID VARCHAR(100), -- Associated pond ID
    RecordTime TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, -- Timestamp of the record
    PestDiseaseType VARCHAR(100) NOT NULL, -- Type of pest or disease, e.g., White Spot Disease, Yellow Head Disease, etc.
    ImpactScope VARCHAR(255), -- Description of the scope of the pest or disease impact
    TreatmentMeasures TEXT, -- Measures taken to address the pest or disease
    Remarks TEXT, -- Additional remarks
	pH DECIMAL(5,2), -- Water pH level
    Temperature DECIMAL(5,2), -- Water temperature in Celsius
    LiquidLevel DECIMAL(5,2), -- Liquid level in the pond
    Turbidity DECIMAL(5,2), -- Water turbidity
    DissolvedOxygen DECIMAL(5,2), -- Dissolved oxygen level
    drugname VARCHAR(100)
);
INSERT INTO PestDiseaseRecord (RecordID, PondID, PestDiseaseType, ImpactScope, TreatmentMeasures, Remarks, pH, Temperature, LiquidLevel, Turbidity, DissolvedOxygen) VALUES
('20240411001','虾塘A', '白斑病', '整个养殖区', '清除患病虾并进行消毒处理', '需定期检查虾塘健康状况', 7.2, 28.5, 1.2, 8.5, 6.8),
('20240411002', '虾塘A', '黄龙病', '左侧虾池', '调整水质，增强虾群抵抗力', '注意观察虾群生长情况', 7.0, 29.0, 1.0, 7.9, 7.2),
('20240411003', '虾塘A','白点病', '右侧虾池', '使用药物进行治疗', '观察治疗效果，防止病情扩散', 7.5, 27.8, 1.1, 9.0, 6.5),
('20240411004','虾塘A','软甲病', '前方虾塘', '增加氧气供应，改善水质', '定期清理虾塘底泥', 7.8, 26.5, 1.3, 8.2, 7.0);

select * from IncidentPlan;
drop table if exists IncidentPlan;
CREATE TABLE IncidentPlan (
    PlanID VARCHAR(255) PRIMARY KEY, -- 预案唯一标识，自动递增
    PlanName VARCHAR(255) NOT NULL, -- 预案名称，不能为空
	drugid VARCHAR(255),
    drugname VARCHAR(255),
    dosage VARCHAR(255),
    EmergencySupplies TEXT, -- 应急物资清单
    otheractions VARCHAR(255),
   Description TEXT -- 预案描述
);
INSERT INTO IncidentPlan (PlanID, PlanName, drugid, drugname, EmergencySupplies, otheractions, Description)
VALUES 
('plan001', '白斑病防治', 'drug001', '肥水师傅', '肥水师傅、其他必要药品', '定期监测虾塘水质、保持水质清洁', '针对虾类常见疾病白斑病的预防与治疗方案。'),
('plan002', '白肠病防治', 'drug002', '增氧解毒快', '增氧解毒快、其他必要药品', '定期清理虾塘底泥、合理投喂饲料', '针对虾类常见疾病白肠病的预防与治疗方案。'),
('plan003', '白病防治', 'drug003', '噬菌蛭弧菌微生态制剂', '噬菌蛭弧菌微生态制剂、其他必要药品', '保持养殖水域通风良好、提供充足氧气', '针对虾类常见疾病白病的预防与治疗方案。'),
('plan004', '定期清洁虾塘水质', NULL, NULL, NULL, '定期清理虾塘底泥、加强水质监测', '定期清洁虾塘水质，预防虾类疾病的发生。'),
('plan005', '定期投喂饲料', NULL, NULL, NULL, '合理投喂饲料，增强虾体免疫力', '定期投喂饲料，维持虾体健康。'),
('plan006', '黄斑病防治', 'drug004', '生物水底双改', '生物水底双改、其他必要药品', '定期换水、控制水温', '针对虾类常见疾病黄斑病的预防与治疗方案。'),
('plan007', '白斑病定期预防', NULL, NULL, NULL, '定期检查虾塘水质、加强环境卫生管理', '定期预防措施，减少白斑病的发生。'),
('plan008', '白肠病定期预防', NULL, NULL, NULL, '定期检查饲料质量、控制投喂量', '定期预防措施，减少白肠病的发生。'),
('plan009', '软壳病防治', 'drug005', '效敏生态菌', '效敏生态菌、其他必要药品', '保持水温稳定、提供充足营养', '针对虾类常见疾病软壳病的预防与治疗方案。'),
('plan010', '黄龙病防治', 'drug007', '绿水利生素', '绿水利生素、其他必要药品', '定期清理虾塘底泥、提高养殖密度', '针对虾类常见疾病黄龙病的预防与治疗方案。'),
('plan011', '软壳病定期预防', NULL, NULL, NULL, '保持水质清洁、适当添加碳酸钙', '定期预防措施，减少软壳病的发生。'),
('plan012', '黄龙病定期预防', NULL, NULL, NULL, '控制养殖密度、加强饲料管理', '定期预防措施，减少黄龙病的发生。');

