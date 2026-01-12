use xone_boss;
drop table if exists xone_boss.message_tw_open_message_dgt cascade ;
select 'message_tw_open_message_dgt' as '';
create table if not exists xone_boss.message_tw_open_message_dgt
(
  `message_id`                    varchar(40) NOT NULL COMMENT '32位的UUID', 
  `account_no`                     varchar(20) NOT NULL COMMENT '资金账号', 
  `open_id`                        varchar(50) NOT NULL COMMENT '微信服务号标志', 
  `message_source`                 varchar(20) COMMENT '消息来源，子系统简写，比如风控，综合管理，CRM等', 
  `message_sender`                 varchar(50) NOT NULL COMMENT '消息发起人',
  `template_id`                    varchar(50) NOT NULL COMMENT '微信服务模版号', 
  `inner_template_id`              varchar(50) NOT NULL COMMENT '内部模版号', 
  `template_name`                  varchar(100) NOT NULL COMMENT '模板名称',
  `message_content`                varchar(4000) NOT NULL  COMMENT '消息内容json格式', 
  `message_attatch`               varchar(1000) COMMENT '消息附件', 
  `message_status`                 varchar(3) DEFAULT 0 NOT NULL COMMENT '发送状态,0未发送，1发送中,2发送成功，3发送失败', 
  `message_date`                   varchar(8) NOT NULL COMMENT '日期：YYYYMMDD', 
  `create_timestamp`               varchar(30) COMMENT '创建时间:YYYY-MM-DD HH:MM:SS', 
  `send_timestamp`                 varchar(30) COMMENT '发送时间:YYYY-MM-DD HH:MM:SS', 
  `reback_timestamp`               varchar(30) COMMENT '响应时间:YYYY-MM-DD HH:MM:SS', 
  `resend_times`                   int(4) DEFAULT 0 COMMENT '重发次数', 
  `error_code`                     varchar(10) COMMENT '失败代码：1网络超时，', 
  `error_reason`                   varchar(400) COMMENT '失败原因：公众号返回的失败原因',
  `app_name`                       varchar(200) COMMENT '应用名称',
  PRIMARY KEY (message_id,account_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='微信服务号消息存储表';

ALTER TABLE `message_tw_open_account` ADD COLUMN `phone_number` VARCHAR(128) NOT NULL DEFAULT '';