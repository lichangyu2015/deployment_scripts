USE infoservice_mini;

ALTER TABLE course ADD COLUMN questionnaire_template_id VARCHAR(50);

DROP TABLE IF EXISTS `questionnaire_template`;
CREATE TABLE IF NOT EXISTS `questionnaire_template` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `apply_id` varchar(50) NOT NULL COMMENT '模板ID',
  `title` varchar(50) NOT NULL COMMENT '标题',
  `correct_word` varchar(200) DEFAULT NULL COMMENT '答题正确话术',
  `wrong_word` varchar(200) DEFAULT NULL COMMENT '答题正确话术',
  `question_list_info` text DEFAULT NULL COMMENT '问卷内容',
  `creator` varchar(50) DEFAULT NULL COMMENT '创建人',
  `operator` varchar(50) DEFAULT NULL COMMENT '操作员',
  `operate_date` datetime DEFAULT NULL COMMENT '操作日期',
  `status` int(10) DEFAULT 0 COMMENT '状态',
  `enabled` tinyint(4) NOT NULL DEFAULT 1 COMMENT '非物理删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='问卷模板';

DROP TABLE IF EXISTS `questionnaire_apply`;
CREATE TABLE IF NOT EXISTS `questionnaire_apply` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `apply_id` varchar(50) NOT NULL COMMENT '申请编号',
  `business_name` varchar(50)  DEFAULT NULL COMMENT '申请业务名称',
  `business_id` varchar(50)  DEFAULT NULL COMMENT '申请业务申请ID',
  `questionnaire_template_id` varchar(50)  NOT NULL COMMENT '问卷模板ID',
  `questionnaire_title` varchar(50) NOT NULL COMMENT '问卷标题',
  `questionnaire_info` text DEFAULT NULL COMMENT '问卷内容',
  `questionnaire_answer` text DEFAULT NULL COMMENT '所选答案',
  `name` varchar(50) DEFAULT NULL COMMENT '申请人',
  `account` varchar(50) DEFAULT NULL COMMENT '资金账号',
  `operate_date` datetime DEFAULT NULL COMMENT '申请日期',
  `status` int(10) DEFAULT 0 COMMENT '状态',
  `enabled` tinyint(4) NOT NULL DEFAULT 1 COMMENT '非物理删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='问卷请求';

DELETE FROM `function_authorities` WHERE `definition` = '问卷管理' and `level` = '33';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('问卷管理', '33', 'VIEW', 0);
DELETE FROM `function_authorities` WHERE `definition` = '问卷模板' and `level` = '33-1';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('问卷模板', '33-1', 'VIEW,EDIT,DELETE,NEW', 0);
DELETE FROM `function_authorities` WHERE `definition` = '问卷调查' and `level` = '33-2';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('问卷调查', '33-2', 'VIEW,DELETE', 0);

DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'questionnaire_apply';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('questionnaire_apply', 1);
DELETE FROM `infoservice_sequence` WHERE `sequence_name` = 'questionnaire_template';
INSERT INTO `infoservice_sequence` (`sequence_name`, `value`) VALUES ('questionnaire_template', 1);


INSERT INTO infoservice_mini.function_authorities (definition, level, authorities, disabled)
VALUES ('公众号管理', '80', 'VIEW,EDIT', DEFAULT);

INSERT INTO infoservice_mini.function_authorities (definition, level, authorities, disabled)
VALUES ('账号绑定', '80-1', 'VIEW,EDIT', DEFAULT);

INSERT INTO infoservice_mini.function_authorities (definition, level, authorities, disabled)
VALUES ('模板管理', '80-2', 'VIEW', DEFAULT);

INSERT INTO infoservice_mini.function_authorities (definition, level, authorities, disabled)
VALUES ('消息管理', '80-3', 'VIEW', DEFAULT);

INSERT INTO infoservice_mini.function_authorities (definition, level, authorities, disabled)
VALUES ('统计分析', '80-4', 'VIEW', DEFAULT);

INSERT INTO infoservice_mini.function_authorities (definition, level, authorities, disabled)
VALUES ('业务办理统计', '21-50', 'VIEW', DEFAULT);

ALTER TABLE margin_adjust_apply ADD COLUMN margin_pdf varchar(500);

update function_authorities set definition='交易权限开通申请' where definition = '交易权限申请';
update function_authorities set definition='交易权限有效证明' where definition = '特殊品种证明';
update function_authorities set definition='银行卡信息变更' where definition = '银行卡变更';
update function_authorities set definition='银期签约解约' where definition = '结算账户变更';

