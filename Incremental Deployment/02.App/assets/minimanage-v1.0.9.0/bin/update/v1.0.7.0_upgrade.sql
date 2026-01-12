USE infoservice_mini;

DROP TABLE margin_adjust_apply;
CREATE TABLE `margin_adjust_apply` (
`id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
`business_id` INT(10) NOT NULL DEFAULT '23',
`apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号',
`user_id` VARCHAR(50) NOT NULL COMMENT '微信小程序ID号',
`name` VARCHAR(50) NOT NULL COMMENT '申请人',
`account` VARCHAR(50) NOT NULL COMMENT '资金账号',
`id_number` VARCHAR(18) NULL DEFAULT NULL COMMENT '身份证号',
`tel` VARCHAR(50) NULL DEFAULT NULL COMMENT '联系电话',
`apply_date` DATETIME NULL DEFAULT NULL COMMENT '申请日期',
`status` INT(10) NULL DEFAULT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
`result` INT(10) NULL DEFAULT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
`remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注',
`operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员',
`operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
`face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址',
`id_front_path` varchar(500) DEFAULT NULL COMMENT '身份证正面地址',
`id_back_path` varchar(500) DEFAULT NULL COMMENT '身份证背面地址',
`seq_no` BIGINT NULL DEFAULT NULL COMMENT '请求柜台返回编号',
`autograph_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '签名地址',
`review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见',
`attachments` varchar(500) DEFAULT NULL COMMENT '附件',
`exclude_variety` VARCHAR(5000) NULL DEFAULT NULL COMMENT '排除品种',
`model` VARCHAR(2) NOT NULL DEFAULT '0' COMMENT '调整请求类型',
`template_id` VARCHAR(50) NOT NULL DEFAULT '0' COMMENT '柜台保证金模板ID',
`margin` TINYINT(4) NULL DEFAULT '0' COMMENT '保证金档位',
`risk_capability` VARCHAR(50) NULL DEFAULT '0' COMMENT '风控能力',
`variety_type` VARCHAR(50) NULL DEFAULT '0' COMMENT '品种类型',
`sync_data` TINYINT(4) NOT NULL DEFAULT '0' COMMENT '是否已同步请求',
`risk_disclosure_id` VARCHAR(50) NULL DEFAULT NULL COMMENT '风险揭示ID',
`enabled` TINYINT(4) NULL DEFAULT NULL,
PRIMARY KEY (`id`) USING BTREE
)
COMMENT='交易保证金调整申请表 23'
COLLATE='utf8_general_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
AUTO_INCREMENT=1;

DROP TABLE IF EXISTS `certificate_apply`;
CREATE TABLE IF NOT EXISTS `certificate_apply` (
    `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
    `business_id` int(10) NOT NULL DEFAULT '22' COMMENT '业务标识ID,查账业务：22',
    `apply_id` varchar(50) NOT NULL COMMENT '申请编号，标识QB',
    `account_no` varchar(50) NOT NULL COMMENT '资金账号',
    `name` varchar(50) NOT NULL COMMENT '申请人',
    `user_id` varchar(50) NOT NULL COMMENT 'userid',
    `card_number` varchar(50) NOT NULL COMMENT '身份证号',
    `tel` varchar(20) DEFAULT NULL COMMENT '联系电话',
    `email` varchar(100) DEFAULT NULL COMMENT '电子邮件',
    `postcode` varchar(20) DEFAULT NULL,
    `deli_addr` varchar(400) DEFAULT NULL COMMENT '邮寄地址',
    `deli_receiver` varchar(50) DEFAULT NULL COMMENT '收件人姓名',
    `deli_tel` varchar(20) DEFAULT NULL COMMENT '收件人电话',
    `apply_date` datetime NOT NULL COMMENT '申请日期',
    `status` int(10) unsigned zerofill NOT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
    `result` int(10) NOT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
    `remarks` varchar(800) DEFAULT NULL COMMENT '备注',
    `operator` varchar(50) DEFAULT NULL COMMENT '操作员',
    `operate_date` datetime DEFAULT NULL COMMENT '操作日期',
    `review_comment` varchar(500) DEFAULT NULL COMMENT '审核意见',
    `enabled` tinyint(1) DEFAULT '1',
    `send_way` varchar(200) DEFAULT NULL COMMENT 'post邮寄，email电子邮件，多个逗号分隔',
    `face_path` varchar(500) DEFAULT NULL COMMENT '人脸照片地址url',
    `verify_result` varchar(500) DEFAULT NULL,
    `attachment` varchar(500) DEFAULT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='特殊品种证明申请表';

DROP TABLE IF EXISTS `sim_account_apply`;
CREATE TABLE `sim_account_apply` (
     `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
     `business_id` int(10) NOT NULL DEFAULT '1' COMMENT '业务标识ID',
     `apply_id` varchar(50) NOT NULL COMMENT '申请编号',
     `user_id` varchar(50) NOT NULL COMMENT '用户行情账号',
     `name` varchar(50) NOT NULL COMMENT '申请人',
     `sex` varchar(2) NOT NULL COMMENT '性别',
     `id_number` varchar(18) NOT NULL COMMENT '身份证号',
     `id_validity_period` varchar(50) NOT NULL COMMENT '身份证有效期',
     `id_address` varchar(200) NOT NULL COMMENT '身份证地址',
     `id_organization` varchar(50) NOT NULL COMMENT '身份证签发机关',
     `contact_address` varchar(800) NOT NULL,
     `tel` varchar(50) NOT NULL COMMENT '联系电话',
     `apply_date` datetime NOT NULL COMMENT '申请日期',
     `status` int(10) unsigned NOT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
     `result` int(10) NOT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
     `remarks` varchar(800) DEFAULT NULL COMMENT '备注',
     `operator` varchar(50) DEFAULT NULL COMMENT '操作员',
     `operate_date` datetime NOT NULL COMMENT '操作日期',
     `face_path` varchar(500) NOT NULL COMMENT '人脸照片地址',
     `id_front_path` varchar(500) NOT NULL COMMENT '身份证正面地址',
     `id_back_path` varchar(500) NOT NULL COMMENT '身份证背面地址',
     `bank_account` varchar(50) NOT NULL COMMENT '银行账号',
     `bank` varchar(50) NOT NULL COMMENT '开户银行',
     `postcode` varchar(50) NOT NULL COMMENT '邮政编码',
     `member_id` varchar(20) DEFAULT NULL COMMENT '会员标识ID',
     `check_result` varchar(20) NOT NULL COMMENT '公安核验结果',
     `check_number` varchar(50) NOT NULL COMMENT '公安核验流水',
     `check_time` varchar(50) NOT NULL COMMENT '公安核验时间',
     `mobile_check` int(10) NOT NULL COMMENT '手机号是否校验 1:是 2:否',
     `idcard_check` int(10) NOT NULL COMMENT '身份证是否校验 1:是 2:否',
     `autograph_path` varchar(500) NOT NULL COMMENT '签名地址',
     `review_comment` varchar(500) DEFAULT NULL COMMENT '审核意见',
     `transation_id` varchar(500) DEFAULT NULL,
     `open_id` varchar(100) DEFAULT NULL,
     `union_id` varchar(100) DEFAULT NULL,
     `email` varchar(100) DEFAULT NULL,
     PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8;


DROP TABLE closure_account_apply;
CREATE TABLE `closure_account_apply` (
     `id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
     `business_id` INT(10) NOT NULL DEFAULT '8',
     `apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号',
     `user_id` VARCHAR(50) NOT NULL COMMENT '微信小程序ID号',
     `name` VARCHAR(50) NOT NULL COMMENT '申请人',
     `account` VARCHAR(50) NOT NULL COMMENT '资金账号',
     `id_number` VARCHAR(18) NULL DEFAULT NULL COMMENT '身份证号',
     `tel` VARCHAR(50) NULL DEFAULT NULL COMMENT '联系电话',
     `apply_date` DATETIME NULL DEFAULT NULL COMMENT '申请日期',
     `status` INT(10) NULL DEFAULT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
     `result` INT(10) NULL DEFAULT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
     `remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注',
     `operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员',
     `operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
     `face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址',
     `id_front_path` varchar(500) DEFAULT NULL COMMENT '身份证正面地址',
     `id_back_path` varchar(500) DEFAULT NULL COMMENT '身份证背面地址',
     `seq_no` BIGINT NULL DEFAULT NULL COMMENT '请求柜台返回编号',
     `autograph_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '签名地址',
     `review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见',
     `attachments` varchar(500) DEFAULT NULL COMMENT '附件',
     `sync_data` TINYINT(4) NOT NULL DEFAULT '0' COMMENT '是否已同步请求',
     `enabled` TINYINT(4) NULL DEFAULT NULL,
     PRIMARY KEY (`id`) USING BTREE
)
    COMMENT='销户申请表 8'
COLLATE='utf8_general_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
AUTO_INCREMENT=1
;

DELETE FROM `function_authorities` WHERE `definition` = '仿真开户' and `level` = '21-2';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('仿真开户', '21-2', 'VIEW,EDIT', 0);
DELETE FROM `function_authorities` WHERE `definition` = '销户申请' and `level` = '21-9';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('销户申请', '21-9', 'VIEW,EDIT', 0);
DELETE FROM `function_authorities` WHERE `definition` = '特殊品种证明' and `level` = '21-22';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('特殊品种证明', '21-22', 'VIEW,EDIT', 0);
DELETE FROM `function_authorities` WHERE `definition` = '交易保证金' and `level` = '21-24';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('交易保证金', '21-24', 'VIEW,EDIT,DELETE', 0);
DELETE FROM `function_authorities` WHERE `definition` = '掌厅业务设置' and `level` = '21-22';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('掌厅业务设置', '21-23', 'EDIT', 0);

DELETE FROM `business_refs` WHERE `business_id` = 1;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (1, 'sim_account_apply');
DELETE FROM `business_refs` WHERE `business_id` = 8;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (8, 'closure_account_apply');
DELETE FROM `business_refs` WHERE `business_id` = 22;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (22, 'certificate_apply');
DELETE FROM `business_refs` WHERE `business_id` = 23;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (23, 'margin_adjust_apply');

DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'closure_account_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('closure_account_apply', 1);
DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'sim_account_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('sim_account_apply', 1);
DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'certificate_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('certificate_apply', 1);
DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'margin_adjust_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('margin_adjust_apply', 1);

INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (1, 2, '{}', 1, 20);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (1, 3, '{}', 1, 20);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (8, 2, '{}', 1, 20);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (8, 3, '{}', 1, 20);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (22, 2, '{}', 1, 20);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (22, 3, '{}', 1, 20);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (23, 1, '{}', 1,10);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (23, 2, '{}', 1,10);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (23, 3, '{}',1,10);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (23, 7, '{}',1,10);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (23, 100, '{}',1,10);
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`) VALUES (23, 101, '{}',1,10);

ALTER TABLE infoservice_mini.account_manage ADD COLUMN group_level VARCHAR(50);
ALTER TABLE infoservice_mini.account_manage ADD COLUMN group_code VARCHAR(100);
ALTER TABLE infoservice_mini.account_manage ADD COLUMN to_user VARCHAR(200);