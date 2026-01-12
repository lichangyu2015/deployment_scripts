USE infoservice_mini;

CREATE TABLE `vcr_record`
(
    `id`                  bigint      NOT NULL AUTO_INCREMENT COMMENT ' 自增主键 ',
    `account_no`          varchar(50) NOT NULL DEFAULT '' COMMENT ' 客户资金账号 ',
    `action_type`         tinyint     NOT NULL DEFAULT 0 COMMENT ' 操作类型：呼入、取消、接听、拒绝 ',
    `created_at`          datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `trade_auth_apply_id` varchar(50) NOT NULL DEFAULT '' COMMENT ' 交易申请编号 ',
    `detail`              text COMMENT ' 操作详情 ',
    PRIMARY KEY (`id`),
    KEY `idx_vcr_record_1` (`account_no`),
    KEY `idx_vcr_record_2` (`trade_auth_apply_id`)
);

INSERT INTO `function_authorities` (`definition`, `level`, `authorities`, `disabled`) VALUES ('视频双录', '21-22', 'VIEW,EDIT,NEW,DELETE', 0);
