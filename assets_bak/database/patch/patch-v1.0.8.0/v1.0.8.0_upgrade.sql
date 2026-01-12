USE infoservice_mini;

DROP TABLE IF EXISTS `fadada_sign_edit_component`;
CREATE TABLE IF NOT EXISTS `fadada_sign_edit_component` (
`id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
`template_id` varchar(200) NOT NULL COMMENT '模板id',
`component_id` varchar(200) NOT NULL COMMENT '控件id',
`field_id` varchar(200) NOT NULL COMMENT '字段id',
`field_name` varchar(200) NULL DEFAULT NULL COMMENT '字段名称',
PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='法大大签署文件控件和字段对应表';

ALTER TABLE infoservice_mini.trade_authority_apply ADD COLUMN fadada_sign_task_id VARCHAR(200);
ALTER TABLE infoservice_mini.trade_authority_apply ADD COLUMN fadada_sign_status VARCHAR(200);

INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (7, 8, '{}', 1, 30);

drop table if exists `public_dict`;
create table `public_dict` (
                               `sort` varchar(10) not NULL,
                               `sort_type` varchar(20) ,
                               `code_name` varchar(50) ,
                               `ename` varchar(50),
                               `ds_sort_type` varchar(50),
                               `ds_code_name` varchar(50),
                               `unite_sort_type` varchar(50),
                               `cloud_sort_type` varchar(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156110000', '北京市', 'CN_UNITE_PROVINCE_156110000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156120000', '天津市', 'CN_UNITE_PROVINCE_156120000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156130000', '河北省', 'CN_UNITE_PROVINCE_156130000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156140000', '山西省', 'CN_UNITE_PROVINCE_156140000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156150000', '内蒙古自治区', 'CN_UNITE_PROVINCE_156150000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156210000', '辽宁省', 'CN_UNITE_PROVINCE_156210000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156220000', '吉林省', 'CN_UNITE_PROVINCE_156220000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156230000', '黑龙江省', 'CN_UNITE_PROVINCE_156230000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156310000', '上海市', 'CN_UNITE_PROVINCE_156310000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156320000', '江苏省', 'CN_UNITE_PROVINCE_156320000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156330000', '浙江省', 'CN_UNITE_PROVINCE_156330000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156340000', '安徽省', 'CN_UNITE_PROVINCE_156340000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156350000', '福建省', 'CN_UNITE_PROVINCE_156350000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156360000', '江西省', 'CN_UNITE_PROVINCE_156360000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156370000', '山东省', 'CN_UNITE_PROVINCE_156370000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156410000', '河南省', 'CN_UNITE_PROVINCE_156410000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156420000', '湖北省', 'CN_UNITE_PROVINCE_156420000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156430000', '湖南省', 'CN_UNITE_PROVINCE_156430000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156440000', '广东省', 'CN_UNITE_PROVINCE_156440000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156450000', '广西壮族自治区', 'CN_UNITE_PROVINCE_156450000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156460000', '海南省', 'CN_UNITE_PROVINCE_156460000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156500000', '重庆市', 'CN_UNITE_PROVINCE_156500000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156510000', '四川省', 'CN_UNITE_PROVINCE_156510000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156520000', '贵州省', 'CN_UNITE_PROVINCE_156520000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156530000', '云南省', 'CN_UNITE_PROVINCE_156530000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156540000', '西藏自治区', 'CN_UNITE_PROVINCE_156540000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156610000', '陕西省', 'CN_UNITE_PROVINCE_156610000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156620000', '甘肃省', 'CN_UNITE_PROVINCE_156620000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156630000', '青海省', 'CN_UNITE_PROVINCE_156630000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156640000', '宁夏回族自治区', 'CN_UNITE_PROVINCE_156640000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156650000', '新疆维吾尔自治区', 'CN_UNITE_PROVINCE_156650000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156710000', '台湾省', 'CN_UNITE_PROVINCE_156710000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156810000', '香港特别行政区', 'CN_UNITE_PROVINCE_156810000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('807', '156820000', '澳门特别行政区', 'CN_UNITE_PROVINCE_156820000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156650100', '乌鲁木齐市', 'CN_UNITE_CITY_156650100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156650200', '克拉玛依市', 'CN_UNITE_CITY_156650200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156650400', '吐鲁番市', 'CN_UNITE_CITY_156650400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156650500', '哈密市', 'CN_UNITE_CITY_156650500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156652100', '吐鲁番地区（旧）', 'CN_UNITE_CITY_156652100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156652200', '哈密地区（旧）', 'CN_UNITE_CITY_156652200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156652300', '昌吉回族自治州', 'CN_UNITE_CITY_156652300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156652700', '博尔塔拉蒙古自治州', 'CN_UNITE_CITY_156652700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156652800', '巴音郭楞蒙古自治州', 'CN_UNITE_CITY_156652800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156652900', '阿克苏地区', 'CN_UNITE_CITY_156652900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156653000', '克孜勒苏柯尔克孜自治州', 'CN_UNITE_CITY_156653000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156653100', '喀什地区', 'CN_UNITE_CITY_156653100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156653200', '和田地区', 'CN_UNITE_CITY_156653200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156654000', '伊犁哈萨克自治州', 'CN_UNITE_CITY_156654000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156654200', '塔城地区', 'CN_UNITE_CITY_156654200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156654300', '阿勒泰地区', 'CN_UNITE_CITY_156654300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659001', '石河子市', 'CN_UNITE_CITY_156659001', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659002', '阿拉尔市', 'CN_UNITE_CITY_156659002', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659003', '图木舒克市', 'CN_UNITE_CITY_156659003', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659004', '五家渠市', 'CN_UNITE_CITY_156659004', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659005', '北屯市', 'CN_UNITE_CITY_156659005', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659006', '铁门关市', 'CN_UNITE_CITY_156659006', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659007', '双河市', 'CN_UNITE_CITY_156659007', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659008', '可克达拉市', 'CN_UNITE_CITY_156659008', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659009', '昆玉市', 'CN_UNITE_CITY_156659009', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659010', '胡杨河市', 'CN_UNITE_CITY_156659010', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156659011', '新星市', 'CN_UNITE_CITY_156659011', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110101', '东城区', 'CN_UNITE_CITY_156110101', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110102', '西城区', 'CN_UNITE_CITY_156110102', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110103', '崇文区（旧）', 'CN_UNITE_CITY_156110103', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110104', '宣武区（旧）', 'CN_UNITE_CITY_156110104', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110105', '朝阳区', 'CN_UNITE_CITY_156110105', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110106', '丰台区', 'CN_UNITE_CITY_156110106', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110107', '石景山区', 'CN_UNITE_CITY_156110107', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110108', '海淀区', 'CN_UNITE_CITY_156110108', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110109', '门头沟区', 'CN_UNITE_CITY_156110109', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110111', '房山区', 'CN_UNITE_CITY_156110111', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110112', '通州区', 'CN_UNITE_CITY_156110112', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110113', '顺义区', 'CN_UNITE_CITY_156110113', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110114', '昌平区', 'CN_UNITE_CITY_156110114', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110115', '大兴区', 'CN_UNITE_CITY_156110115', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110116', '怀柔区', 'CN_UNITE_CITY_156110116', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110117', '平谷区', 'CN_UNITE_CITY_156110117', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110118', '密云区', 'CN_UNITE_CITY_156110118', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110119', '延庆区', 'CN_UNITE_CITY_156110119', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110228', '密云县（旧）', 'CN_UNITE_CITY_156110228', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156110229', '延庆县（旧）', 'CN_UNITE_CITY_156110229', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120101', '和平区', 'CN_UNITE_CITY_156120101', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120102', '河东区', 'CN_UNITE_CITY_156120102', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120103', '河西区', 'CN_UNITE_CITY_156120103', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120104', '南开区', 'CN_UNITE_CITY_156120104', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120105', '河北区', 'CN_UNITE_CITY_156120105', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120106', '红桥区', 'CN_UNITE_CITY_156120106', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120107', '塘沽区（旧）', 'CN_UNITE_CITY_156120107', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120108', '汉沽区（旧）', 'CN_UNITE_CITY_156120108', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120109', '大港区（旧）', 'CN_UNITE_CITY_156120109', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120110', '东丽区', 'CN_UNITE_CITY_156120110', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120111', '西青区', 'CN_UNITE_CITY_156120111', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120112', '津南区', 'CN_UNITE_CITY_156120112', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120113', '北辰区', 'CN_UNITE_CITY_156120113', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120114', '武清区', 'CN_UNITE_CITY_156120114', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120115', '宝坻区', 'CN_UNITE_CITY_156120115', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120116', '滨海新区', 'CN_UNITE_CITY_156120116', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120117', '宁河区', 'CN_UNITE_CITY_156120117', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120118', '静海区', 'CN_UNITE_CITY_156120118', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120119', '蓟州区', 'CN_UNITE_CITY_156120119', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120221', '宁河县（旧）', 'CN_UNITE_CITY_156120221', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120223', '静海县（旧）', 'CN_UNITE_CITY_156120223', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156120225', '蓟　县（旧）', 'CN_UNITE_CITY_156120225', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130100', '石家庄市', 'CN_UNITE_CITY_156130100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130200', '唐山市', 'CN_UNITE_CITY_156130200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130300', '秦皇岛市', 'CN_UNITE_CITY_156130300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130400', '邯郸市', 'CN_UNITE_CITY_156130400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130500', '邢台市', 'CN_UNITE_CITY_156130500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130600', '保定市', 'CN_UNITE_CITY_156130600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130700', '张家口市', 'CN_UNITE_CITY_156130700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130800', '承德市', 'CN_UNITE_CITY_156130800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156130900', '沧州市', 'CN_UNITE_CITY_156130900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156131000', '廊坊市', 'CN_UNITE_CITY_156131000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156131100', '衡水市', 'CN_UNITE_CITY_156131100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140100', '太原市', 'CN_UNITE_CITY_156140100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140200', '大同市', 'CN_UNITE_CITY_156140200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140300', '阳泉市', 'CN_UNITE_CITY_156140300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140400', '长治市', 'CN_UNITE_CITY_156140400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140500', '晋城市', 'CN_UNITE_CITY_156140500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140600', '朔州市', 'CN_UNITE_CITY_156140600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140700', '晋中市', 'CN_UNITE_CITY_156140700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140800', '运城市', 'CN_UNITE_CITY_156140800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156140900', '忻州市', 'CN_UNITE_CITY_156140900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156141000', '临汾市', 'CN_UNITE_CITY_156141000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156141100', '吕梁市', 'CN_UNITE_CITY_156141100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150100', '呼和浩特市', 'CN_UNITE_CITY_156150100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150200', '包头市', 'CN_UNITE_CITY_156150200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150300', '乌海市', 'CN_UNITE_CITY_156150300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150400', '赤峰市', 'CN_UNITE_CITY_156150400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150500', '通辽市', 'CN_UNITE_CITY_156150500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150600', '鄂尔多斯市', 'CN_UNITE_CITY_156150600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150700', '呼伦贝尔市', 'CN_UNITE_CITY_156150700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150800', '巴彦淖尔市', 'CN_UNITE_CITY_156150800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156150900', '乌兰察布市', 'CN_UNITE_CITY_156150900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156152200', '兴安盟', 'CN_UNITE_CITY_156152200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156152500', '锡林郭勒盟', 'CN_UNITE_CITY_156152500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156152900', '阿拉善盟', 'CN_UNITE_CITY_156152900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210100', '沈阳市', 'CN_UNITE_CITY_156210100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210200', '大连市', 'CN_UNITE_CITY_156210200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210300', '鞍山市', 'CN_UNITE_CITY_156210300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210400', '抚顺市', 'CN_UNITE_CITY_156210400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210500', '本溪市', 'CN_UNITE_CITY_156210500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210600', '丹东市', 'CN_UNITE_CITY_156210600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210700', '锦州市', 'CN_UNITE_CITY_156210700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210800', '营口市', 'CN_UNITE_CITY_156210800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156210900', '阜新市', 'CN_UNITE_CITY_156210900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156211000', '辽阳市', 'CN_UNITE_CITY_156211000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156211100', '盘锦市', 'CN_UNITE_CITY_156211100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156211200', '铁岭市', 'CN_UNITE_CITY_156211200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156211300', '朝阳市', 'CN_UNITE_CITY_156211300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156211400', '葫芦岛市', 'CN_UNITE_CITY_156211400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220100', '长春市', 'CN_UNITE_CITY_156220100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220200', '吉林市', 'CN_UNITE_CITY_156220200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220300', '四平市', 'CN_UNITE_CITY_156220300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220400', '辽源市', 'CN_UNITE_CITY_156220400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220500', '通化市', 'CN_UNITE_CITY_156220500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220600', '白山市', 'CN_UNITE_CITY_156220600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220700', '松原市', 'CN_UNITE_CITY_156220700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156220800', '白城市', 'CN_UNITE_CITY_156220800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156222400', '延边朝鲜族自治州', 'CN_UNITE_CITY_156222400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230100', '哈尔滨市', 'CN_UNITE_CITY_156230100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230200', '齐齐哈尔市', 'CN_UNITE_CITY_156230200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230300', '鸡西市', 'CN_UNITE_CITY_156230300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230400', '鹤岗市', 'CN_UNITE_CITY_156230400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230500', '双鸭山市', 'CN_UNITE_CITY_156230500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230600', '大庆市', 'CN_UNITE_CITY_156230600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230700', '伊春市', 'CN_UNITE_CITY_156230700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230800', '佳木斯市', 'CN_UNITE_CITY_156230800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156230900', '七台河市', 'CN_UNITE_CITY_156230900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156231000', '牡丹江市', 'CN_UNITE_CITY_156231000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156231100', '黑河市', 'CN_UNITE_CITY_156231100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156231200', '绥化市', 'CN_UNITE_CITY_156231200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156232700', '大兴安岭地区', 'CN_UNITE_CITY_156232700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310101', '黄浦区', 'CN_UNITE_CITY_156310101', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310103', '卢湾区（旧）', 'CN_UNITE_CITY_156310103', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310104', '徐汇区', 'CN_UNITE_CITY_156310104', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310105', '长宁区', 'CN_UNITE_CITY_156310105', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310106', '静安区', 'CN_UNITE_CITY_156310106', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310107', '普陀区', 'CN_UNITE_CITY_156310107', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310108', '闸北区（旧）', 'CN_UNITE_CITY_156310108', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310109', '虹口区', 'CN_UNITE_CITY_156310109', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310110', '杨浦区', 'CN_UNITE_CITY_156310110', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310112', '闵行区', 'CN_UNITE_CITY_156310112', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310113', '宝山区', 'CN_UNITE_CITY_156310113', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310114', '嘉定区', 'CN_UNITE_CITY_156310114', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310115', '浦东新区', 'CN_UNITE_CITY_156310115', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310116', '金山区', 'CN_UNITE_CITY_156310116', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310117', '松江区', 'CN_UNITE_CITY_156310117', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310118', '青浦区', 'CN_UNITE_CITY_156310118', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310119', '南汇区（旧）', 'CN_UNITE_CITY_156310119', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310120', '奉贤区', 'CN_UNITE_CITY_156310120', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310151', '崇明区', 'CN_UNITE_CITY_156310151', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156310230', '崇明县（旧）', 'CN_UNITE_CITY_156310230', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320100', '南京市', 'CN_UNITE_CITY_156320100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320200', '无锡市', 'CN_UNITE_CITY_156320200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320300', '徐州市', 'CN_UNITE_CITY_156320300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320400', '常州市', 'CN_UNITE_CITY_156320400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320500', '苏州市', 'CN_UNITE_CITY_156320500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320600', '南通市', 'CN_UNITE_CITY_156320600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320700', '连云港市', 'CN_UNITE_CITY_156320700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320800', '淮安市', 'CN_UNITE_CITY_156320800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156320900', '盐城市', 'CN_UNITE_CITY_156320900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156321000', '扬州市', 'CN_UNITE_CITY_156321000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156321100', '镇江市', 'CN_UNITE_CITY_156321100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156321200', '泰州市', 'CN_UNITE_CITY_156321200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156321300', '宿迁市', 'CN_UNITE_CITY_156321300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330100', '杭州市', 'CN_UNITE_CITY_156330100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330200', '宁波市', 'CN_UNITE_CITY_156330200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330300', '温州市', 'CN_UNITE_CITY_156330300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330400', '嘉兴市', 'CN_UNITE_CITY_156330400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330500', '湖州市', 'CN_UNITE_CITY_156330500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330600', '绍兴市', 'CN_UNITE_CITY_156330600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330700', '金华市', 'CN_UNITE_CITY_156330700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330800', '衢州市', 'CN_UNITE_CITY_156330800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156330900', '舟山市', 'CN_UNITE_CITY_156330900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156331000', '台州市', 'CN_UNITE_CITY_156331000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156331100', '丽水市', 'CN_UNITE_CITY_156331100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340100', '合肥市', 'CN_UNITE_CITY_156340100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340200', '芜湖市', 'CN_UNITE_CITY_156340200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340300', '蚌埠市', 'CN_UNITE_CITY_156340300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340400', '淮南市', 'CN_UNITE_CITY_156340400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340500', '马鞍山市', 'CN_UNITE_CITY_156340500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340600', '淮北市', 'CN_UNITE_CITY_156340600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340700', '铜陵市', 'CN_UNITE_CITY_156340700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156340800', '安庆市', 'CN_UNITE_CITY_156340800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341000', '黄山市', 'CN_UNITE_CITY_156341000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341100', '滁州市', 'CN_UNITE_CITY_156341100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341200', '阜阳市', 'CN_UNITE_CITY_156341200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341300', '宿州市', 'CN_UNITE_CITY_156341300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341400', '巢湖市（旧）', 'CN_UNITE_CITY_156341400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341500', '六安市', 'CN_UNITE_CITY_156341500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341600', '亳州市', 'CN_UNITE_CITY_156341600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341700', '池州市', 'CN_UNITE_CITY_156341700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156341800', '宣城市', 'CN_UNITE_CITY_156341800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350100', '福州市', 'CN_UNITE_CITY_156350100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350200', '厦门市', 'CN_UNITE_CITY_156350200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350300', '莆田市', 'CN_UNITE_CITY_156350300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350400', '三明市', 'CN_UNITE_CITY_156350400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350500', '泉州市', 'CN_UNITE_CITY_156350500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350600', '漳州市', 'CN_UNITE_CITY_156350600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350700', '南平市', 'CN_UNITE_CITY_156350700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350800', '龙岩市', 'CN_UNITE_CITY_156350800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156350900', '宁德市', 'CN_UNITE_CITY_156350900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360100', '南昌市', 'CN_UNITE_CITY_156360100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360200', '景德镇市', 'CN_UNITE_CITY_156360200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360300', '萍乡市', 'CN_UNITE_CITY_156360300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360400', '九江市', 'CN_UNITE_CITY_156360400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360500', '新余市', 'CN_UNITE_CITY_156360500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360600', '鹰潭市', 'CN_UNITE_CITY_156360600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360700', '赣州市', 'CN_UNITE_CITY_156360700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360800', '吉安市', 'CN_UNITE_CITY_156360800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156360900', '宜春市', 'CN_UNITE_CITY_156360900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156361000', '抚州市', 'CN_UNITE_CITY_156361000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156361100', '上饶市', 'CN_UNITE_CITY_156361100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370100', '济南市', 'CN_UNITE_CITY_156370100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370200', '青岛市', 'CN_UNITE_CITY_156370200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370300', '淄博市', 'CN_UNITE_CITY_156370300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370400', '枣庄市', 'CN_UNITE_CITY_156370400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370500', '东营市', 'CN_UNITE_CITY_156370500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370600', '烟台市', 'CN_UNITE_CITY_156370600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370700', '潍坊市', 'CN_UNITE_CITY_156370700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370800', '济宁市', 'CN_UNITE_CITY_156370800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156370900', '泰安市', 'CN_UNITE_CITY_156370900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371000', '威海市', 'CN_UNITE_CITY_156371000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371100', '日照市', 'CN_UNITE_CITY_156371100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371200', '莱芜市（旧）', 'CN_UNITE_CITY_156371200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371300', '临沂市', 'CN_UNITE_CITY_156371300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371400', '德州市', 'CN_UNITE_CITY_156371400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371500', '聊城市', 'CN_UNITE_CITY_156371500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371600', '滨州市', 'CN_UNITE_CITY_156371600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156371700', '菏泽市', 'CN_UNITE_CITY_156371700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410100', '郑州市', 'CN_UNITE_CITY_156410100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410200', '开封市', 'CN_UNITE_CITY_156410200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410300', '洛阳市', 'CN_UNITE_CITY_156410300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410400', '平顶山市', 'CN_UNITE_CITY_156410400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410500', '安阳市', 'CN_UNITE_CITY_156410500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410600', '鹤壁市', 'CN_UNITE_CITY_156410600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410700', '新乡市', 'CN_UNITE_CITY_156410700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410800', '焦作市', 'CN_UNITE_CITY_156410800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156410900', '濮阳市', 'CN_UNITE_CITY_156410900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411000', '许昌市', 'CN_UNITE_CITY_156411000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411100', '漯河市', 'CN_UNITE_CITY_156411100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411200', '三门峡市', 'CN_UNITE_CITY_156411200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411300', '南阳市', 'CN_UNITE_CITY_156411300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411400', '商丘市', 'CN_UNITE_CITY_156411400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411500', '信阳市', 'CN_UNITE_CITY_156411500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411600', '周口市', 'CN_UNITE_CITY_156411600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156411700', '驻马店市', 'CN_UNITE_CITY_156411700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156419001', '济源市', 'CN_UNITE_CITY_156419001', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420100', '武汉市', 'CN_UNITE_CITY_156420100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420200', '黄石市', 'CN_UNITE_CITY_156420200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420300', '十堰市', 'CN_UNITE_CITY_156420300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420500', '宜昌市', 'CN_UNITE_CITY_156420500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420600', '襄阳市', 'CN_UNITE_CITY_156420600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420700', '鄂州市', 'CN_UNITE_CITY_156420700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420800', '荆门市', 'CN_UNITE_CITY_156420800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156420900', '孝感市', 'CN_UNITE_CITY_156420900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156421000', '荆州市', 'CN_UNITE_CITY_156421000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156421100', '黄冈市', 'CN_UNITE_CITY_156421100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156421200', '咸宁市', 'CN_UNITE_CITY_156421200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156421300', '随州市', 'CN_UNITE_CITY_156421300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156422800', '恩施土家族苗族自治州', 'CN_UNITE_CITY_156422800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156429004', '仙桃市', 'CN_UNITE_CITY_156429004', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156429005', '潜江市', 'CN_UNITE_CITY_156429005', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156429006', '天门市', 'CN_UNITE_CITY_156429006', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156429021', '神农架林区', 'CN_UNITE_CITY_156429021', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430100', '长沙市', 'CN_UNITE_CITY_156430100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430200', '株洲市', 'CN_UNITE_CITY_156430200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430300', '湘潭市', 'CN_UNITE_CITY_156430300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430400', '衡阳市', 'CN_UNITE_CITY_156430400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430500', '邵阳市', 'CN_UNITE_CITY_156430500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430600', '岳阳市', 'CN_UNITE_CITY_156430600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430700', '常德市', 'CN_UNITE_CITY_156430700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430800', '张家界市', 'CN_UNITE_CITY_156430800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156430900', '益阳市', 'CN_UNITE_CITY_156430900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156431000', '郴州市', 'CN_UNITE_CITY_156431000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156431100', '永州市', 'CN_UNITE_CITY_156431100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156431200', '怀化市', 'CN_UNITE_CITY_156431200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156431300', '娄底市', 'CN_UNITE_CITY_156431300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156433100', '湘西土家族苗族自治州', 'CN_UNITE_CITY_156433100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440100', '广州市', 'CN_UNITE_CITY_156440100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440200', '韶关市', 'CN_UNITE_CITY_156440200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440300', '深圳市', 'CN_UNITE_CITY_156440300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440400', '珠海市', 'CN_UNITE_CITY_156440400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440500', '汕头市', 'CN_UNITE_CITY_156440500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440600', '佛山市', 'CN_UNITE_CITY_156440600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440700', '江门市', 'CN_UNITE_CITY_156440700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440800', '湛江市', 'CN_UNITE_CITY_156440800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156440900', '茂名市', 'CN_UNITE_CITY_156440900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441200', '肇庆市', 'CN_UNITE_CITY_156441200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441300', '惠州市', 'CN_UNITE_CITY_156441300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441400', '梅州市', 'CN_UNITE_CITY_156441400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441500', '汕尾市', 'CN_UNITE_CITY_156441500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441600', '河源市', 'CN_UNITE_CITY_156441600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441700', '阳江市', 'CN_UNITE_CITY_156441700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441800', '清远市', 'CN_UNITE_CITY_156441800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156441900', '东莞市', 'CN_UNITE_CITY_156441900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156442000', '中山市', 'CN_UNITE_CITY_156442000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156445100', '潮州市', 'CN_UNITE_CITY_156445100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156445200', '揭阳市', 'CN_UNITE_CITY_156445200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156445300', '云浮市', 'CN_UNITE_CITY_156445300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450100', '南宁市', 'CN_UNITE_CITY_156450100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450200', '柳州市', 'CN_UNITE_CITY_156450200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450300', '桂林市', 'CN_UNITE_CITY_156450300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450400', '梧州市', 'CN_UNITE_CITY_156450400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450500', '北海市', 'CN_UNITE_CITY_156450500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450600', '防城港市', 'CN_UNITE_CITY_156450600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450700', '钦州市', 'CN_UNITE_CITY_156450700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450800', '贵港市', 'CN_UNITE_CITY_156450800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156450900', '玉林市', 'CN_UNITE_CITY_156450900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156451000', '百色市', 'CN_UNITE_CITY_156451000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156451100', '贺州市', 'CN_UNITE_CITY_156451100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156451200', '河池市', 'CN_UNITE_CITY_156451200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156451300', '来宾市', 'CN_UNITE_CITY_156451300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156451400', '崇左市', 'CN_UNITE_CITY_156451400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156460100', '海口市', 'CN_UNITE_CITY_156460100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156460200', '三亚市', 'CN_UNITE_CITY_156460200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156460300', '三沙市', 'CN_UNITE_CITY_156460300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469001', '五指山市', 'CN_UNITE_CITY_156469001', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469002', '琼海市', 'CN_UNITE_CITY_156469002', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469003', '儋州市', 'CN_UNITE_CITY_156469003', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469005', '文昌市', 'CN_UNITE_CITY_156469005', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469006', '万宁市', 'CN_UNITE_CITY_156469006', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469007', '东方市', 'CN_UNITE_CITY_156469007', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469025', '定安县', 'CN_UNITE_CITY_156469025', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469026', '屯昌县', 'CN_UNITE_CITY_156469026', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469027', '澄迈县', 'CN_UNITE_CITY_156469027', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469028', '临高县', 'CN_UNITE_CITY_156469028', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469030', '白沙黎族自治县', 'CN_UNITE_CITY_156469030', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469031', '昌江黎族自治县', 'CN_UNITE_CITY_156469031', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469033', '乐东黎族自治县', 'CN_UNITE_CITY_156469033', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469034', '陵水黎族自治县', 'CN_UNITE_CITY_156469034', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469035', '保亭黎族苗族自治县', 'CN_UNITE_CITY_156469035', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469036', '琼中黎族苗族自治县', 'CN_UNITE_CITY_156469036', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469037', '西沙群岛（旧）', 'CN_UNITE_CITY_156469037', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469038', '南沙群岛（旧）', 'CN_UNITE_CITY_156469038', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156469039', '中沙群岛的岛礁及其海域（旧）', 'CN_UNITE_CITY_156469039', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500101', '万州区', 'CN_UNITE_CITY_156500101', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500102', '涪陵区', 'CN_UNITE_CITY_156500102', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500103', '渝中区', 'CN_UNITE_CITY_156500103', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500104', '大渡口区', 'CN_UNITE_CITY_156500104', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500105', '江北区', 'CN_UNITE_CITY_156500105', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500106', '沙坪坝区', 'CN_UNITE_CITY_156500106', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500107', '九龙坡区', 'CN_UNITE_CITY_156500107', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500108', '南岸区', 'CN_UNITE_CITY_156500108', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500109', '北碚区', 'CN_UNITE_CITY_156500109', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500110', '綦江区', 'CN_UNITE_CITY_156500110', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500111', '大足区', 'CN_UNITE_CITY_156500111', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500112', '渝北区', 'CN_UNITE_CITY_156500112', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500113', '巴南区', 'CN_UNITE_CITY_156500113', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500114', '黔江区', 'CN_UNITE_CITY_156500114', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500115', '长寿区', 'CN_UNITE_CITY_156500115', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500116', '江津区', 'CN_UNITE_CITY_156500116', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500117', '合川区', 'CN_UNITE_CITY_156500117', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500118', '永川区', 'CN_UNITE_CITY_156500118', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500119', '南川区', 'CN_UNITE_CITY_156500119', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500120', '璧山区', 'CN_UNITE_CITY_156500120', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500151', '铜梁区', 'CN_UNITE_CITY_156500151', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500152', '潼南区', 'CN_UNITE_CITY_156500152', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500153', '荣昌区', 'CN_UNITE_CITY_156500153', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500154', '开州区', 'CN_UNITE_CITY_156500154', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500155', '梁平区', 'CN_UNITE_CITY_156500155', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500156', '武隆区', 'CN_UNITE_CITY_156500156', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500222', '綦江县（旧）', 'CN_UNITE_CITY_156500222', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500223', '潼南县（旧）', 'CN_UNITE_CITY_156500223', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500224', '铜梁县（旧）', 'CN_UNITE_CITY_156500224', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500225', '大足县（旧）', 'CN_UNITE_CITY_156500225', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500226', '荣昌县（旧）', 'CN_UNITE_CITY_156500226', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500227', '璧山县（旧）', 'CN_UNITE_CITY_156500227', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500228', '梁平县（旧）', 'CN_UNITE_CITY_156500228', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500229', '城口县', 'CN_UNITE_CITY_156500229', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500230', '丰都县', 'CN_UNITE_CITY_156500230', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500231', '垫江县', 'CN_UNITE_CITY_156500231', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500232', '武隆县（旧）', 'CN_UNITE_CITY_156500232', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500233', '忠　县', 'CN_UNITE_CITY_156500233', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500234', '开　县（旧）', 'CN_UNITE_CITY_156500234', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500235', '云阳县', 'CN_UNITE_CITY_156500235', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500236', '奉节县', 'CN_UNITE_CITY_156500236', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500237', '巫山县', 'CN_UNITE_CITY_156500237', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500238', '巫溪县', 'CN_UNITE_CITY_156500238', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500240', '石柱土家族自治县', 'CN_UNITE_CITY_156500240', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500241', '秀山土家族苗族自治县', 'CN_UNITE_CITY_156500241', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500242', '酉阳土家族苗族自治县', 'CN_UNITE_CITY_156500242', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500243', '彭水苗族土家族自治县', 'CN_UNITE_CITY_156500243', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500381', '江津市（旧）', 'CN_UNITE_CITY_156500381', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500382', '合川市（旧）', 'CN_UNITE_CITY_156500382', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500383', '永川市（旧）', 'CN_UNITE_CITY_156500383', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156500384', '南川市（旧）', 'CN_UNITE_CITY_156500384', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510100', '成都市', 'CN_UNITE_CITY_156510100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510300', '自贡市', 'CN_UNITE_CITY_156510300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510400', '攀枝花市', 'CN_UNITE_CITY_156510400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510500', '泸州市', 'CN_UNITE_CITY_156510500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510600', '德阳市', 'CN_UNITE_CITY_156510600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510700', '绵阳市', 'CN_UNITE_CITY_156510700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510800', '广元市', 'CN_UNITE_CITY_156510800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156510900', '遂宁市', 'CN_UNITE_CITY_156510900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511000', '内江市', 'CN_UNITE_CITY_156511000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511100', '乐山市', 'CN_UNITE_CITY_156511100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511300', '南充市', 'CN_UNITE_CITY_156511300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511400', '眉山市', 'CN_UNITE_CITY_156511400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511500', '宜宾市', 'CN_UNITE_CITY_156511500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511600', '广安市', 'CN_UNITE_CITY_156511600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511700', '达州市', 'CN_UNITE_CITY_156511700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511800', '雅安市', 'CN_UNITE_CITY_156511800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156511900', '巴中市', 'CN_UNITE_CITY_156511900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156512000', '资阳市', 'CN_UNITE_CITY_156512000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156513200', '阿坝藏族羌族自治州', 'CN_UNITE_CITY_156513200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156513300', '甘孜藏族自治州', 'CN_UNITE_CITY_156513300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156513400', '凉山彝族自治州', 'CN_UNITE_CITY_156513400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156520100', '贵阳市', 'CN_UNITE_CITY_156520100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156520200', '六盘水市', 'CN_UNITE_CITY_156520200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156520300', '遵义市', 'CN_UNITE_CITY_156520300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156520400', '安顺市', 'CN_UNITE_CITY_156520400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156520500', '毕节市', 'CN_UNITE_CITY_156520500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156520600', '铜仁市', 'CN_UNITE_CITY_156520600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156522200', '铜仁地区（旧）', 'CN_UNITE_CITY_156522200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156522300', '黔西南布依族苗族自治州', 'CN_UNITE_CITY_156522300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156522400', '毕节地区（旧）', 'CN_UNITE_CITY_156522400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156522600', '黔东南苗族侗族自治州', 'CN_UNITE_CITY_156522600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156522700', '黔南布依族苗族自治州', 'CN_UNITE_CITY_156522700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530100', '昆明市', 'CN_UNITE_CITY_156530100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530300', '曲靖市', 'CN_UNITE_CITY_156530300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530400', '玉溪市', 'CN_UNITE_CITY_156530400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530500', '保山市', 'CN_UNITE_CITY_156530500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530600', '昭通市', 'CN_UNITE_CITY_156530600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530700', '丽江市', 'CN_UNITE_CITY_156530700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530800', '普洱市', 'CN_UNITE_CITY_156530800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156530900', '临沧市', 'CN_UNITE_CITY_156530900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156532300', '楚雄彝族自治州', 'CN_UNITE_CITY_156532300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156532500', '红河哈尼族彝族自治州', 'CN_UNITE_CITY_156532500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156532600', '文山壮族苗族自治州', 'CN_UNITE_CITY_156532600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156532800', '西双版纳傣族自治州', 'CN_UNITE_CITY_156532800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156532900', '大理白族自治州', 'CN_UNITE_CITY_156532900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156533100', '德宏傣族景颇族自治州', 'CN_UNITE_CITY_156533100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156533300', '怒江傈僳族自治州', 'CN_UNITE_CITY_156533300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156533400', '迪庆藏族自治州', 'CN_UNITE_CITY_156533400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156540100', '拉萨市', 'CN_UNITE_CITY_156540100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156540200', '日喀则市', 'CN_UNITE_CITY_156540200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156540300', '昌都市', 'CN_UNITE_CITY_156540300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156540400', '林芝市', 'CN_UNITE_CITY_156540400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156540500', '山南市', 'CN_UNITE_CITY_156540500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156540600', '那曲市', 'CN_UNITE_CITY_156540600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156542100', '昌都地区（旧）', 'CN_UNITE_CITY_156542100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156542200', '山南地区（旧）', 'CN_UNITE_CITY_156542200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156542300', '日喀则地区（旧）', 'CN_UNITE_CITY_156542300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156542400', '那曲地区（旧）', 'CN_UNITE_CITY_156542400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156542500', '阿里地区', 'CN_UNITE_CITY_156542500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156542600', '林芝地区（旧）', 'CN_UNITE_CITY_156542600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610100', '西安市', 'CN_UNITE_CITY_156610100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610200', '铜川市', 'CN_UNITE_CITY_156610200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610300', '宝鸡市', 'CN_UNITE_CITY_156610300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610400', '咸阳市', 'CN_UNITE_CITY_156610400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610500', '渭南市', 'CN_UNITE_CITY_156610500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610600', '延安市', 'CN_UNITE_CITY_156610600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610700', '汉中市', 'CN_UNITE_CITY_156610700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610800', '榆林市', 'CN_UNITE_CITY_156610800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156610900', '安康市', 'CN_UNITE_CITY_156610900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156611000', '商洛市', 'CN_UNITE_CITY_156611000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620100', '兰州市', 'CN_UNITE_CITY_156620100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620200', '嘉峪关市', 'CN_UNITE_CITY_156620200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620300', '金昌市', 'CN_UNITE_CITY_156620300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620400', '白银市', 'CN_UNITE_CITY_156620400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620500', '天水市', 'CN_UNITE_CITY_156620500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620600', '武威市', 'CN_UNITE_CITY_156620600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620700', '张掖市', 'CN_UNITE_CITY_156620700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620800', '平凉市', 'CN_UNITE_CITY_156620800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156620900', '酒泉市', 'CN_UNITE_CITY_156620900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156621000', '庆阳市', 'CN_UNITE_CITY_156621000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156621100', '定西市', 'CN_UNITE_CITY_156621100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156621200', '陇南市', 'CN_UNITE_CITY_156621200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156622900', '临夏回族自治州', 'CN_UNITE_CITY_156622900', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156623000', '甘南藏族自治州', 'CN_UNITE_CITY_156623000', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156630100', '西宁市', 'CN_UNITE_CITY_156630100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156630200', '海东市', 'CN_UNITE_CITY_156630200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632100', '海东地区（旧）', 'CN_UNITE_CITY_156632100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632200', '海北藏族自治州', 'CN_UNITE_CITY_156632200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632300', '黄南藏族自治州', 'CN_UNITE_CITY_156632300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632500', '海南藏族自治州', 'CN_UNITE_CITY_156632500', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632600', '果洛藏族自治州', 'CN_UNITE_CITY_156632600', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632700', '玉树藏族自治州', 'CN_UNITE_CITY_156632700', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156632800', '海西蒙古族藏族自治州', 'CN_UNITE_CITY_156632800', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156640100', '银川市', 'CN_UNITE_CITY_156640100', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156640200', '石嘴山市', 'CN_UNITE_CITY_156640200', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156640300', '吴忠市', 'CN_UNITE_CITY_156640300', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156640400', '固原市', 'CN_UNITE_CITY_156640400', null, null, null, null);

insert into public_dict (SORT, SORT_TYPE, CODE_NAME, ENAME, DS_SORT_TYPE, DS_CODE_NAME, UNITE_SORT_TYPE, CLOUD_SORT_TYPE)
values ('808', '156640500', '中卫市', 'CN_UNITE_CITY_156640500', null, null, null, null);


INSERT INTO `tencent_sign_config` (template_id,operator_user_id,flow_name,approvers,form_fields) VALUES
    ('yDtrrUUckp94qj07UE4avEmxYCTYKFBn','yDtByUUckpxw06zkUySyK8ZSr4n0pLYr','测试交易资讯服务','[{\"ApproverName\":\"华源期货（北京）有限公司测试\",\"ApproverType\":3},{\"ApproverMobile\":\"\",\"ApproverName\":\"\",\"ApproverType\":1,\"NotifyType\":\"SMS\",\"ComponentLimitType\":[\"OCR_ESIGN\"]}]','[\n	{\n		\"ComponentValue\": \"${custName}\",\n		\"ComponentId\": \"ComponentId_0\"\n	},\n	{\n		\"ComponentValue\": \"${custType}\",\n		\"ComponentId\": \"ComponentId_1\"\n	},\n	{\n		\"ComponentValue\": \"${address}\",\n		\"ComponentId\": \"ComponentId_2\"\n	},\n	{\n		\"ComponentValue\": \"${mobile}\",\n		\"ComponentId\": \"ComponentId_3\"\n	},\n	{\n		\"ComponentValue\": \"${currentPriceChn}\",\n		\"ComponentId\": \"ComponentId_6\"\n	},\n	{\n		\"ComponentValue\": \"${currentPrice}\",\n		\"ComponentId\": \"ComponentId_7\"\n	},\n	{\n		\"ComponentValue\": \"#{huming}\",\n		\"ComponentId\": \"ComponentId_8\"\n	},\n	{\n		\"ComponentValue\": \"#{zhanghao}\",\n		\"ComponentId\": \"ComponentId_9\"\n	},\n	{\n		\"ComponentValue\": \"#{kaihuhang}\",\n		\"ComponentId\": \"ComponentId_10\"\n	},\n	{\n		\"ComponentValue\": \"${startDate}\",\n		\"ComponentId\": \"ComponentId_5\"\n	},\n	{\n		\"ComponentValue\": \"${endDate}\",\n		\"ComponentId\": \"ComponentId_11\"\n	},\n	{\n		\"ComponentValue\": \"${courseName}\",\n		\"ComponentId\": \"ComponentId_16\"\n	},\n	{\n		\"ComponentValue\": \"${duration}\",\n		\"ComponentId\": \"ComponentId_17\"\n	}\n]');

update xone_boss.message_tw_message_define set inner_template_id = CONCAT('risk',inner_template_id) where inner_template_id in ('1','2','3','4','5','6','7');