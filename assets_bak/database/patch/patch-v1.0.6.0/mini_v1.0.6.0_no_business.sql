USE infoservice_mini;


DELETE FROM `function_authorities` WHERE `level` = '21-11';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('休眠账户激活', '21-11', 'VIEW,EDIT,NEW,DELETE', 1);
DELETE FROM `function_authorities` WHERE `level` = '21-21';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('释放保底资金', '21-21', 'VIEW,EDIT,NEW,DELETE', 1);
DELETE FROM `function_authorities` WHERE `level` = '21-7';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('结算账户变更', '21-7', 'VIEW,EDIT,NEW,DELETE', 1);

DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'account_activation_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('account_activation_apply', 1);
DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'account_change_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('account_change_apply', 1);
DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'release_guarantee_fund_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('release_guarantee_fund_apply', 1);


DELETE FROM `business_refs` WHERE `business_id` = 10;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (10, 'account_activation_apply');
DELETE FROM `business_refs` WHERE `business_id` = 6;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (6, 'account_change_apply');
DELETE FROM `business_refs` WHERE `business_id` = 21;
INSERT INTO `business_refs` (`business_id`, `business_table`) VALUES (21, 'release_guarantee_fund_apply');


DROP TABLE IF EXISTS `account_activation_apply` ;
CREATE TABLE `account_activation_apply` (
	`id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
	`business_id` INT(10) NOT NULL DEFAULT '6',
	`apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号',
	`user_id` VARCHAR(50) NOT NULL COMMENT '用户行情账号',
	`name` VARCHAR(50) NOT NULL COMMENT '申请人',
	`account` VARCHAR(50) NOT NULL COMMENT '资金账号',
	`id_number` VARCHAR(18) NULL DEFAULT NULL COMMENT '身份证号',
	`apply_date` DATETIME NULL DEFAULT NULL COMMENT '申请日期',
	`tel` VARCHAR(50) NULL DEFAULT NULL COMMENT '联系电话',
	`status` INT(10) NOT NULL COMMENT '处理状态 1:待处理【待审批】 2:处理中【审批中】 3:已处理【通过】 4:已关闭【未通过】',
	`result` INT(10) NOT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
	`remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注',
	`operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员',
	`approver` VARCHAR(50) NULL DEFAULT NULL COMMENT '审批人',
	`operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
	`face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址',
	`id_front_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证正面地址',
	`id_back_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证背面地址',
	`member_id` VARCHAR(20) NULL DEFAULT NULL,
	`autograph_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '签名地址',
	`review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见',
	`seq_no` BIGINT(20) NULL DEFAULT NULL,
	`x1_seq_no` VARCHAR(50) NULL DEFAULT NULL COMMENT '发送到柜台后，由柜台返回的业务受理seqno，通知时也是这个码值',
	`finished_seq_no` VARCHAR(50) NULL DEFAULT NULL COMMENT '记录柜台返回通知的outseqno',
	`counter_date` DATETIME NULL DEFAULT NULL COMMENT '柜台审核通知返回时间',
	`enabled` TINYINT(4) NULL DEFAULT '1' COMMENT '1 有效，2禁用',
	PRIMARY KEY (`id`) USING BTREE
)
COMMENT='休眠账户激活'
COLLATE='utf8_general_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
AUTO_INCREMENT=11
;




DROP TABLE IF EXISTS `account_change_apply` ;
CREATE TABLE `account_change_apply` (
	`id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
	`business_id` INT(10) NOT NULL DEFAULT '6',
	`apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号',
	`user_id` VARCHAR(50) NOT NULL COMMENT '用户行情账号',
	`name` VARCHAR(50) NOT NULL COMMENT '申请人',
	`account` VARCHAR(50) NOT NULL COMMENT '资金账号',
	`id_number` VARCHAR(18) NULL DEFAULT NULL COMMENT '身份证号',
	`tel` VARCHAR(50) NULL DEFAULT NULL COMMENT '联系电话',
	`apply_date` DATETIME NULL DEFAULT NULL COMMENT '申请日期',
	`status` INT(10) NOT NULL COMMENT '处理状态 1:待处理【待审批】 2:处理中【审批中】 3:已处理【通过】 4:已关闭【未通过】',
	`result` INT(10) NOT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
	`remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注',
	`operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员',
	`operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
	`approver` VARCHAR(50) NULL DEFAULT NULL COMMENT '审批人',
	`face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址',
	`id_front_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证正面地址',
	`id_back_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证背面地址',
	`bankcard_path` VARCHAR(500) NULL DEFAULT NULL,
	`member_id` VARCHAR(20) NULL DEFAULT NULL,
	`autograph_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '签名地址',
	`review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见',
	`bank_id` VARCHAR(50) NULL DEFAULT NULL,
	`branch_name` VARCHAR(50) NULL DEFAULT NULL,
	`bank_account` VARCHAR(50) NULL DEFAULT NULL,
	`bank_currency_id` VARCHAR(50) NULL DEFAULT NULL,
	`action_type` VARCHAR(50) NULL DEFAULT NULL,
	`bank_card_change_info` VARCHAR(1800) NULL DEFAULT NULL COMMENT 'JSON数组',
	`pwd` VARCHAR(50) NULL DEFAULT NULL COMMENT 'SM4密文，非必须',
	`seq_no` BIGINT(20) NULL DEFAULT NULL,
	`x1_seq_no` VARCHAR(50) NULL DEFAULT NULL,
	`finished_seq_no` VARCHAR(50) NULL DEFAULT NULL,
	`counter_date` DATETIME NULL DEFAULT NULL,
	`enabled` TINYINT(3) UNSIGNED NULL DEFAULT '1',
	PRIMARY KEY (`id`)
)
COLLATE='utf8_general_ci'
ENGINE=InnoDB
AUTO_INCREMENT=24
;



DROP TABLE IF EXISTS `release_guarantee_fund_apply` ;
CREATE TABLE `release_guarantee_fund_apply` (
	`id` INT(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
	`business_id` INT(10) NOT NULL DEFAULT '6',
	`apply_id` VARCHAR(50) NOT NULL COMMENT '申请编号',
	`user_id` VARCHAR(50) NOT NULL COMMENT '用户行情账号',
	`name` VARCHAR(50) NOT NULL COMMENT '申请人',
	`account` VARCHAR(50) NOT NULL COMMENT '资金账号',
	`sex` VARCHAR(2) NULL DEFAULT NULL COMMENT '性别',
	`id_number` VARCHAR(18) NULL DEFAULT NULL COMMENT '身份证号',
	`id_validity_period` VARCHAR(50) NULL DEFAULT NULL COMMENT '身份证有效期',
	`id_address` VARCHAR(200) NULL DEFAULT NULL COMMENT '身份证地址',
	`id_organization` VARCHAR(50) NULL DEFAULT NULL COMMENT '身份证签发机关',
	`contact_address` VARCHAR(800) NULL DEFAULT NULL COMMENT '联系地址',
	`tel` VARCHAR(50) NULL DEFAULT NULL COMMENT '联系电话',
	`mobile` VARCHAR(50) NULL DEFAULT NULL COMMENT '移动电话',
	`apply_date` DATETIME NOT NULL COMMENT '申请日期',
	`status` INT(10) NOT NULL COMMENT '处理状态 1:待处理 2:处理中 3:已处理 4:已关闭',
	`result` INT(10) NOT NULL COMMENT '审核结果 1:关闭 2:通过 3:默认未审核',
	`remarks` VARCHAR(800) NULL DEFAULT NULL COMMENT '备注',
	`operator` VARCHAR(50) NULL DEFAULT NULL COMMENT '操作员',
	`approver` VARCHAR(50) NULL DEFAULT NULL COMMENT '审批员',
	`operate_date` DATETIME NULL DEFAULT NULL COMMENT '操作日期',
	`face_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '人脸照片地址',
	`id_front_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证正面地址',
	`id_back_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '身份证背面地址',
	`member_id` VARCHAR(20) NULL DEFAULT NULL,
	`autograph_path` VARCHAR(500) NULL DEFAULT NULL COMMENT '签名地址',
	`application_reason` VARCHAR(500) NULL DEFAULT NULL COMMENT '申请原因',
	`review_comment` VARCHAR(500) NULL DEFAULT NULL COMMENT '审核意见',
	`seq_no` BIGINT(20) NULL DEFAULT NULL,
	`x1_seq_no` VARCHAR(500) NULL DEFAULT NULL,
	`finished_seq_no` VARCHAR(500) NULL DEFAULT NULL,
	`counter_date` DATETIME NULL DEFAULT NULL,
	`gurantee_fund` VARCHAR(500) NULL DEFAULT NULL,
	`currency` VARCHAR(500) NULL DEFAULT NULL,
	`attachments` VARCHAR(500) NULL DEFAULT NULL,
	PRIMARY KEY (`id`) USING BTREE
)
COLLATE='utf8_general_ci'
ENGINE=InnoDB
ROW_FORMAT=DYNAMIC
AUTO_INCREMENT=4
;

CREATE TABLE `wechat_user_info`
(
   	 `external_userid` 	  varchar(64) NOT NULL DEFAULT '' COMMENT ' 微信客户外部userid ',
	`account_no`          varchar(50) NOT NULL DEFAULT '' COMMENT ' 外部客户对应资金账号 ',
    PRIMARY KEY (`external_userid`)
);
