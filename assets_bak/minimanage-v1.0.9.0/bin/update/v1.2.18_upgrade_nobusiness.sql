USE infoservice_mini;

INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('一般信息变更', '21-4', 'VIEW,EDIT,NEW,DELETE', 1);
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('银行卡变更', '21-19', 'VIEW,EDIT,NEW,DELETE', 1);
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('业务协议管理', '21-22', 'VIEW,EDIT,NEW,DELETE', 1);
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('交易权限申请', '21-8', 'VIEW,EDIT,NEW,DELETE', 1);
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('掌厅参数管理', '25-2', 'VIEW,EDIT,NEW,DELETE', 1);
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('交易权限参数管理', '25-2-2', 'VIEW,EDIT,NEW,DELETE', 1);
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('合同模板', '25-9', 'VIEW,EDIT,NEW,DELETE', 1);

INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('bank_card_change_apply', 1);
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('info_change_apply', 1);
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('trade_authority_apply',1);

CREATE TABLE `user_basic_info_record`
(
    `id`              bigint       NOT NULL AUTO_INCREMENT COMMENT ' 自增主键 ',
    `account_no`      varchar(50)  NOT NULL DEFAULT '' COMMENT ' 客户资金账号 ',
    `phone_number`    varchar(50)  NOT NULL DEFAULT '' COMMENT '',
    `addr_address`    varchar(100) NOT NULL DEFAULT '' COMMENT '地址',
    `email`           varchar(100) NOT NULL DEFAULT '' COMMENT '',
    `profession_name` varchar(100) NOT NULL DEFAULT '' COMMENT '职业',
    `degree_name`     varchar(100) NOT NULL DEFAULT '' COMMENT '学历',
    `output_seq_no`   bigint       NOT NULL DEFAULT 0 COMMENT '提交xone时传入的seqno',
    `seq_no`          bigint       NOT NULL DEFAULT 0 COMMENT 'xone返回的seqNo',
    `business_id`     tinyint      NOT NULL DEFAULT 0 COMMENT '业务ID',
    `apply_id`        varchar(50)  NOT NULL DEFAULT 0 COMMENT '申请ID',
    `apply_date`      datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `operate_date`    datetime     NOT NULL,
    `status`          tinyint      NOT NULL DEFAULT 1 COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
    `result`          tinyint      NOT NULL DEFAULT 3 COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
    `review_comment`  varchar(100) NOT NULL DEFAULT 0 COMMENT '审核意见',
    `user_id`         varchar(64)  NOT NULL DEFAULT '' COMMENT 'unionid',
    PRIMARY KEY (`id`),
    KEY `idx_user_basic_info_record_1` (`seq_no`),
    KEY `idx_user_basic_info_record_2` (`account_no`),
    KEY `idx_user_basic_info_record_3` (`apply_id`),
    KEY `idx_user_basic_info_record_4` (`user_id`)
);

CREATE TABLE `bank_card_change_apply` (
  `id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `business_id` INT(10) NOT NULL DEFAULT '19',
  `apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号',
  `user_id` VARCHAR(50) NOT NULL COMMENT '微信小程序ID号',
  `name` VARCHAR(50) NOT NULL COMMENT '申请人',
  `account` VARCHAR(50) NOT NULL COMMENT '资金账号',
  `id_number` VARCHAR(18) NULL DEFAULT NULL COMMENT '身份证号',
  `tel` VARCHAR(50) NULL DEFAULT NULL COMMENT '联系电话',
  `bank_card_change_info` VARCHAR(1800) NULL DEFAULT NULL COMMENT '银行卡变更信息',
  `apply_date` DATETIME NULL DEFAULT NULL COMMENT '申请日期',
  `status` INT(10) NULL DEFAULT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
  `result` INT(10) NULL DEFAULT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
  `remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注',
  `operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员',
  `operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
  `face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址',
  `seq_no` BIGINT NULL DEFAULT NULL COMMENT '请求柜台返回编号',
  `autograph_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '签名地址',
  `review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见',
  `transation_id` VARCHAR(500) NULL DEFAULT NULL COMMENT '重复提交判断ID',
  `enabled` TINYINT(4) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
)
COMMENT='银行卡变更申请表 19'
COLLATE='utf8_general_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
AUTO_INCREMENT=1;

DELETE FROM `business_refs` WHERE `business_id` = 5;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (5, 'user_basic_info_record');
DELETE FROM `business_refs` WHERE `business_id` = 7;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (7, 'trade_authority_apply');
DELETE FROM `business_refs` WHERE `business_id` = 19;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (19, 'bank_card_change_apply');

DROP TABLE IF EXISTS `trade_authority_apply` ;
CREATE TABLE `trade_authority_apply` (
	`id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
	`business_id` INT(10) NOT NULL DEFAULT '7',
	`apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号' COLLATE 'utf8_general_ci',
	`user_id` VARCHAR(50) NOT NULL COMMENT '用户行情账号' COLLATE 'utf8_general_ci',
	`name` VARCHAR(50) NOT NULL COMMENT '申请人' COLLATE 'utf8_general_ci',
	`account` VARCHAR(50) NOT NULL COMMENT '资金账号' COLLATE 'utf8_general_ci',
	`variety_type` VARCHAR(200) NOT NULL COMMENT '交易品种类型' COLLATE 'utf8_general_ci',
	`id_number` VARCHAR(18) NOT NULL COMMENT '身份证号' COLLATE 'utf8_general_ci',
	`id_validity_period` VARCHAR(50) NULL DEFAULT NULL COMMENT '身份证有效期' COLLATE 'utf8_general_ci',
	`id_address` VARCHAR(200) NULL DEFAULT NULL COMMENT '身份证地址' COLLATE 'utf8_general_ci',
	`id_organization` VARCHAR(50) NULL DEFAULT NULL COMMENT '身份证签发机关' COLLATE 'utf8_general_ci',
	`contact_address` VARCHAR(800) NULL DEFAULT NULL COMMENT '联系地址' COLLATE 'utf8_general_ci',
	`tel` VARCHAR(50) NOT NULL COMMENT '联系电话' COLLATE 'utf8_general_ci',
	`apply_date` DATETIME NOT NULL COMMENT '申请日期',
	`status` INT(10) NOT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
	`result` INT(10) NOT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
	`sign_template_id` VARCHAR(500) NULL DEFAULT '' COLLATE 'utf8_general_ci',
	`signed_flag` INT(11) NOT NULL DEFAULT '0',
	`sign_date` DATETIME NULL DEFAULT NULL,
	`sign_receipt` VARCHAR(500) NULL DEFAULT '0' COLLATE 'utf8_general_ci',
	`remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注' COLLATE 'utf8_general_ci',
	`operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员' COLLATE 'utf8_general_ci',
	`operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
	`face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址' COLLATE 'utf8_general_ci',
	`id_front_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证正面地址' COLLATE 'utf8_general_ci',
	`id_back_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证背面地址' COLLATE 'utf8_general_ci',
	`member_id` VARCHAR(20) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`video_path` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`all_pdf_path` VARCHAR(1000) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`sign_path` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见' COLLATE 'utf8_general_ci',
	`agreement_ids` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`report_front_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '成绩单正面' COLLATE 'utf8_general_ci',
	`report_back_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '成绩单反面' COLLATE 'utf8_general_ci',
	`all_variety_type` VARCHAR(200) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`attachments` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`sign_template_ids` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`counter_receipt_id` VARCHAR(50) NULL DEFAULT NULL COMMENT '柜台受理回执ID' COLLATE 'utf8_general_ci',
	`counter_date` DATETIME NULL DEFAULT NULL COMMENT '柜台返回时间（成功或拒绝）',
	`sign_operator_id` VARCHAR(200) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`sign_jump_url` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`sign_flow_id` VARCHAR(100) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`sign_document_id` VARCHAR(100) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`seq_no` BIGINT(20) NULL DEFAULT NULL,
	`x1_seq_no` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`finished_seq_no` VARCHAR(500) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`dual_vcr_enable` INT(11) NOT NULL DEFAULT '0',
	`dual_vcr_outcome` VARCHAR(500) NULL DEFAULT NULL COMMENT '视频双路' COLLATE 'utf8_general_ci',
	`dual_vcr_date` DATETIME NULL DEFAULT NULL COMMENT '双录保存时间',
	PRIMARY KEY (`id`) USING BTREE
)
COLLATE='utf8_general_ci'
ENGINE=InnoDB
AUTO_INCREMENT=12;

DROP TABLE IF EXISTS `business_agreement` ;
CREATE TABLE `business_agreement` (
	`id` INT(10) NOT NULL AUTO_INCREMENT,
	`type` INT(10) NOT NULL DEFAULT '0' COMMENT '类型。缺省0',
	`business_ids` VARCHAR(100) NULL DEFAULT NULL COMMENT '业务ID参见：business_refs的ID' COLLATE 'utf8_general_ci',
	`required` INT(11) NOT NULL DEFAULT '0' COMMENT '是否必选项 =1',
	`definition` VARCHAR(50) NOT NULL COMMENT '英文简称，即key值' COLLATE 'utf8_general_ci',
	`title` VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`origin` VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`body` MEDIUMTEXT NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`body_english` MEDIUMTEXT NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`publish_date` DATETIME NULL DEFAULT NULL,
	`version` INT(10) NOT NULL,
	`esign_template_id` VARCHAR(100) NULL DEFAULT NULL COMMENT '电子签模板ID' COLLATE 'utf8_general_ci',
	PRIMARY KEY (`id`) USING BTREE
)
COMMENT='业务协议表，派生自sysinfo_config ，针对掌厅交易权限申请中绑定的业务协议签署。\r\n继承自原CXT软件条款，独立出来避免混淆'
COLLATE='utf8_general_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
AUTO_INCREMENT=11;



DROP TABLE IF EXISTS `tradeauth_agreement_ref` ;
CREATE TABLE `tradeauth_agreement_ref` (
	`id` INT(11) NOT NULL AUTO_INCREMENT,
	`variety_type_id` INT(11) NULL DEFAULT NULL,
	`agreement_id` INT(11) NULL DEFAULT NULL,
	PRIMARY KEY (`id`) USING BTREE
)
COLLATE='utf8mb4_general_ci'
ENGINE=InnoDB
AUTO_INCREMENT=29;


DROP TABLE IF EXISTS `variety_type` ;
CREATE TABLE `variety_type` (
	`variety_id` INT(10) NOT NULL AUTO_INCREMENT,
	`variety_name` VARCHAR(50) NOT NULL COLLATE 'utf8_general_ci',
	`exchange_id` INT(11) NULL DEFAULT NULL,
	`is_option` INT(10) NOT NULL,
	`agreement_id` VARCHAR(100) NULL DEFAULT NULL COLLATE 'utf8_general_ci',
	`enabled` TINYINT(1) NULL DEFAULT '1',
	`is_tradecode` INT(10) NULL DEFAULT '0',
	`busi_type` INT(10) NULL DEFAULT '0',
	PRIMARY KEY (`variety_id`) USING BTREE
)
COLLATE='utf8_general_ci'
ENGINE=InnoDB
AUTO_INCREMENT=20;


INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (1, '交易编码', 1, 0, '', 1, 1, 0);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (2, '交易编码', 2, 0, '', 1, 1, 0);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (3, '交易编码', 3, 0, '', 1, 1, 0);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (4, '交易编码', 4, 0, '', 1, 1, 0);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (5, '交易编码', 6, 0, '', 1, 1, 0);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (6, '交易编码', 52, 0, '', 1, 1, 0);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (7, '特定品种期货', 1, 0, '', 1, 0, 2);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (8, '商品期权', 1, 1, '', 1, 0, 3);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (9, '特定品种期货', 3, 0, '', 1, 0, 2);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (10, '商品期权', 3, 1, '', 1, 0, 3);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (11, '特定品种期货', 2, 0, '', 0, 0, 2);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (12, '商品期权', 2, 1, '', 1, 0, 3);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (13, '特定品种期货', 52, 0, '', 1, 0, 2);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (14, '商品期权', 52, 1, '', 1, 0, 3);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (15, '非原油品种', 6, 0, '', 1, 0, 5);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (16, '原油品种', 6, 0, '', 1, 0, 4);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (17, '能源中心期权交易权限', 6, 1, '', 0, 0, 3);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (18, '金融期货及期权', 4, 0, '', 0, 0, 6);
INSERT INTO `variety_type` (`variety_id`, `variety_name`, `exchange_id`, `is_option`, `agreement_id`, `enabled`, `is_tradecode`, `busi_type`) VALUES (19, '金融期权交易权限', 4, 1, '', 0, 0, 6);





DROP TABLE IF EXISTS `video_custom_service_ref` ;
create table video_custom_service_ref
(
    service_day varchar(10) not null comment '服务日期',
    user_id     varchar(20) not null comment '客服编号',
    org_id      varchar(20) null comment '组织机构',
    primary key (service_day, user_id)
) comment '视频双录客服关联对照表';


