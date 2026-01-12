use xone_boss;
select 'drop table' as '';
drop table if exists xone_boss.sample cascade ;
drop table if exists xone_boss.message_tw_open_account cascade ;
drop table if exists xone_boss.message_tw_open_message cascade ;
drop table if exists xone_boss.message_tw_open_message_dgt cascade ;
drop table if exists xone_boss.message_tw_message_define cascade ;
drop table if exists xone_boss.message_tw_open_account_log cascade ;
drop table if exists xone_boss.message_tw_verify_code cascade ;

drop table if exists xone_boss.message_menu cascade;
drop table if exists xone_boss.message_t_global cascade;
drop table if exists xone_boss.message_t_menu_action cascade;
drop table if exists xone_boss.message_t_operator cascade;
drop table if exists xone_boss.message_t_operator_auth cascade;
drop table if exists xone_boss.message_t_operator_grantee_auth cascade;
drop table if exists xone_boss.message_t_operator_role cascade;
drop table if exists xone_boss.message_t_operator_transmit_auth cascade;
drop table if exists xone_boss.message_t_role cascade;
drop table if exists xone_boss.message_t_role_auth cascade;
drop table if exists xone_boss.message_t_role_garantee_auth cascade;
drop table if exists xone_boss.message_t_system_log cascade;
drop table if exists xone_boss.message_t_url_auth_config cascade;

select 'create table sample' as '';
create table if not exists xone_boss.sample
(
  id   varchar(200) comment 'id',
  name varchar(200) comment 'name'
)comment '样例表';


select 'create table message_tw_open_account' as '';
create table if not exists xone_boss.message_tw_open_account
(
  `account_no`                     varchar(20) NOT NULL COMMENT '资金账号',
  `account_name`                   varchar(300) NOT NULL COMMENT '客户名称',
  `open_id`                        varchar(50) NOT NULL COMMENT '微信服务号标志',
  `app_name`                       varchar(200) COMMENT '应用名称',
  `union_id`                       varchar(200) COMMENT '用户union_id',
  `role_name`                      varchar(200) COMMENT '角色名称',
  `card_type`                      varchar(20) COMMENT '证件类型',
  `card_num`                       varchar(50) COMMENT '证件号码',
  `reg_date`                       varchar(8) NOT NULL COMMENT '注册日期：YYYYMMDD',
  `reg_time`                       varchar(18) NOT NULL COMMENT '注册时间: HH:MM:SS',
  `memo`                           varchar(300) COMMENT '备注',
  `source_type`                    varchar(10) COMMENT '应用来源',
  `org_code`                       varchar(10) COMMENT '组织机构号',
  `org_code_name`                  varchar(80) COMMENT '组织机构名称',
  `bind_status`                    varchar(80) COMMENT '绑定状态',
  `phone_number` varchar(128) NOT NULL DEFAULT '' COMMENT '手机号',
  PRIMARY KEY (account_no,open_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='微信服务号注册信息表';

select 'message_tw_open_message' as '';
create table if not exists xone_boss.message_tw_open_message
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

select 'create table message_tw_message_define' as '';
create table if not exists xone_boss.message_tw_message_define
(
  `inner_template_id`             varchar(50) NOT NULL COMMENT '内部模版号',
  `template_id`                    varchar(50) NOT NULL COMMENT '微信服务模版号',
  `template_name`                  varchar(100) NOT NULL COMMENT '消息内部模版名',
  `field_number`                   int(2) NOT NULL COMMENT '行号',
  `field_id`                       varchar(30) NOT NULL COMMENT '消息列号',
  `field_name`                     varchar(40) NOT NULL COMMENT '消息列名',
  `field_data_type`                varchar(30) NOT NULL COMMENT '消息数据类型',
  `field_key`                      varchar(30) COMMENT '模版内部标识',
  `field_status`                   int(2)  DEFAULT 1 COMMENT '模版启用状态:0启用,1未启用',
  `update_op_date`                 varchar(8) COMMENT '设置日期',
  `update_op_time`                 varchar(18) COMMENT '设置时间',
  `app_name`                       varchar(200) COMMENT '应用名称',
  `memo`                           varchar(300)  COMMENT '备注',
  PRIMARY KEY (inner_template_id,field_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='微信服务号模版定义表';



select 'create table message_tw_open_account_log' as '';
create table if not exists xone_boss.message_tw_open_account_log
(
  `reg_log_id`                     int AUTO_INCREMENT COMMENT '32位的UUID',
  `account_no`                     varchar(20) NOT NULL COMMENT '资金账号',
  `open_id`                        varchar(50) NOT NULL COMMENT '微信公众号标志',
  `content`                        varchar(2000) COMMENT '绑定内容',
  `reg_date`                       varchar(8) NOT NULL COMMENT '注册日期：YYYYMMDD',
  `reg_time`                       varchar(18) NOT NULL COMMENT '注册时间:HH:MM:SS',
  `reg_status`                     varchar(3) NOT NULL COMMENT '注册状态:0成功 1失败',
  `error_code`                     varchar(10) COMMENT '失败代码',
  `error_reason`                   varchar(1000)  COMMENT '失败原因',
  PRIMARY KEY (reg_log_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='微信服务号注册日志表';


select 'create table message_tw_verify_code' as '';
create table if not exists xone_boss.message_tw_verify_code
(
  `mobile_number`                  varchar(15) NOT NULL COMMENT '手机号码',
  `verify_code`                    varchar(6) NOT NULL COMMENT '最新验证码',
  `create_timestamp`               varchar(30) NOT NULL COMMENT '创建时间:YYYYMMDD HH:MM:SS',
  PRIMARY KEY (mobile_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='微信服务号手机验证码表';

select 'create table message_identify_video_record' as '';
create table if not exists xone_boss.message_identify_video_record
(
  `id` int AUTO_INCREMENT COMMENT 'id',
  `account_no` varchar(40) COMMENT '资金账号',
  `union_id` varchar(100) COMMENT '用户union_id',
  `open_id` varchar(100) COMMENT '微信服务号标志',
  `video_file` varchar(1024) COMMENT '存储文件',
  `insert_time` varchar(30) COMMENT '创建时间:YYYY-MM-DD HH:MM:SS',
PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='人脸识别结果表';

select 'create table message_menu' as '';
create table if not exists xone_boss.message_menu
(
  column_id   int(11) not null,
  definition  varchar(50),
  menu_level  varchar(50),
  short_name  varchar(50),
  authorities varchar(100),
  alias       varchar(50),
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单表';


select 'create table message_t_global' as '';
create table if not exists xone_boss.message_t_global
(
  id      int not null,
  name    varchar(200),
  value   varchar(200),
  version int default 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

select 'create table message_t_menu_action' as '';
create table if not exists xone_boss.message_t_menu_action
(
  id               int not null,
  menu_id          int(11) not null,
  create_timestamp datetime default current_timestamp,
  action_name      varchar(120),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_operator' as '';
create table if not exists xone_boss.message_t_operator
(
   operator_id           varchar(32) not null,
  operator_name         varchar(128) not null,
  operator_type         int(8),
  department_id         varchar(16),
  status                int(8),
  password              varchar(128),
  mobile                varchar(32),
  email                 varchar(64),
  device_authority_flag int(8),
  data_authority_flag   int(8),
  trade_authority_flag  int(8),
  note                  varchar(256),
  update_timestamp      varchar(50),
  last_login_timestamp  varchar(50),
  now_login_timestamp   varchar(50),
  login_count           int(20),
  error_login_count     int(3),
  session_i_d           int,
  PRIMARY KEY (`operator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_operator_auth' as '';
create table if not exists xone_boss.message_t_operator_auth
(
  id               int not null,
  operator_id      varchar(32) not null,
  action_id        int(11) not null,
  create_timestamp datetime default current_timestamp,
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_operator_grantee_auth' as '';
create table if not exists xone_boss.message_t_operator_grantee_auth
(
  id               int not null,
  operator_id      varchar(32) not null,
  action_id        int(11) not null,
  create_timestamp datetime default current_timestamp,
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_operator_role' as '';
create table if not exists xone_boss.message_t_operator_role
(
  id               int not null,
  operator_id      varchar(32) not null,
  role_id          int(11) not null,
  is_follow_role   int(1) not null,
  create_timestamp datetime default current_timestamp,
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_operator_transmit_auth' as '';
create table if not exists xone_boss.message_t_operator_transmit_auth
(
  id               int not null,
  operator_id      varchar(32) not null,
  action_id        int(11) not null,
  create_timestamp datetime default current_timestamp,
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_role' as '';
create table if not exists xone_boss.message_t_role
(
  id               int not null,
  role_name        varchar(128) not null,
  creator_id       varchar(32) not null,
  creator_name     varchar(32) not null,
  create_timestamp varchar(50),
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_role_auth' as '';
create table if not exists xone_boss.message_t_role_auth
(
   id               int not null,
  role_id          varchar(32) not null,
  action_id        int(11) not null,
  create_timestamp datetime default current_timestamp,
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_role_garantee_auth' as '';
create table if not exists xone_boss.message_t_role_garantee_auth
(
  id               int not null,
  role_id          varchar(32) not null,
  action_id        int(11) not null,
  create_timestamp datetime default current_timestamp,
  primary key (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


select 'create table message_t_system_log' as '';
create table if not exists xone_boss.message_t_system_log
(
  serial_id       int AUTO_INCREMENT,
  account_id      varchar(200),
  module_name     varchar(200),
  function_name   varchar(200),
  operator_type   varchar(200),
  operator_record varchar(4000),
  operator        varchar(200),
  operator_date   varchar(200),
  operator_time   varchar(200),
  log_type        int,
  trade_date      varchar(8),
  update_time     varchar(32) COMMENT '更新时间',
  confirm_time    varchar(32) COMMENT '确认时间',
  primary key (serial_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统日志表';

select 'create table message_t_url_auth_config' as '';
create table if not exists xone_boss.message_t_url_auth_config
(
  api_url     varchar(200) not null,
  api_method  varchar(200) not null,
  menu_id     int,
  action_name varchar(200),
  primary key (api_url,api_method)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

commit;
