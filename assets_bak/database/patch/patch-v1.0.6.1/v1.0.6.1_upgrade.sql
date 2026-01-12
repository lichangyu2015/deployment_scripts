USE infoservice_mini;

CREATE TABLE `mobile_business_param_setting`
(
    `id`            bigint      NOT NULL AUTO_INCREMENT COMMENT ' 自增主键 ',
    `business_type` tinyint     NOT NULL DEFAULT 0 COMMENT ' 掌厅业务类型，见entity内定义 ',
    `hook_type`     tinyint     NOT NULL DEFAULT 0 COMMENT ' hook类型，见entity内定义 ',
    `hook_param`    LONGTEXT COMMENT 'hook的参数JSON',
    `trigger_phase` tinyint     NOT NULL DEFAULT 1 COMMENT ' 1是前置，2是后置 ',
    `is_active`     tinyint     NOT NULL DEFAULT 1 COMMENT ' 1是不启用，2是启用 ',
    `created_at`    datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `detail`        text COMMENT ' 参数说明 ',
    `sort`          int         NOT NULL DEFAULT 0 COMMENT '同business_type内排序',
    `operator`      varchar(10) NOT NULL DEFAULT '' COMMENT '操作用户id',
    PRIMARY KEY (`id`),
    KEY `idx_mobile_business_param_setting_1` (`business_type`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4;
DELETE
FROM `mobile_business_param_setting`;
INSERT INTO `mobile_business_param_setting` (`business_type`, `hook_type`, `hook_param`, `is_active`, `sort`)
VALUES (9, 2, '{}', 1, 10),
       (9, 3, '{}', 1, 10),
       (20, 2, '{}', 1, 10),
       (7, 4, '{}', 1, 10),
       (7, 5, '{}', 2, 20),
       (5, 2, '{}', 1, 10),
       (5, 3, '{}', 1, 20),
       (3, 1, '{}', 1, 20);

DELETE
FROM `function_authorities`
WHERE `definition` = '掌厅业务设置'
  and `level` = '21-22';
INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`)
VALUES ('掌厅业务设置', '21-22', 'EDIT', 0);

ALTER TABLE researcher
    ADD COLUMN user_id varchar(40);

ALTER TABLE trade_authority_apply ADD COLUMN sign_type INT DEFAULT 4;

ALTER TABLE sys_paras
    MODIFY COLUMN para_value VARCHAR(500);

INSERT INTO sys_paras (para_id, para_key, para_name, para_value, enabled) 
    VALUES(101, "auth_apply_sign_notify", "交易权限申请签约短信通知", 
          "资金账号${accountId},尊敬的用户您好，您近期发起的编号为${applyId}的交易权限申请已为您准备好线上合约，请您尽快访问以下链接完成签署工作。 微信小程序签署链接：${signLink}", 
          1)

update function_authorities set authorities = 'VIEW,EDIT,NEW,DELETE,PUBLISH' where level = '31' and definition ='专题课程';

ALTER TABLE appointment_account_open ADD COLUMN department_id VARCHAR(100);
ALTER TABLE appointment_account_open ADD COLUMN department_name VARCHAR(100);
ALTER TABLE appointment_account_open ADD COLUMN referrer_id VARCHAR(100);