
delete from xone_boss.message_tw_message_define;

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('1', 'XPPVUBalaIVZTN_7M2dAFUqCplSR1H93AuEVE60DN0A', '期货客户资金风险通知', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('1', 'XPPVUBalaIVZTN_7M2dAFUqCplSR1H93AuEVE60DN0A', '期货客户资金风险通知', 2, 'amount3', '客户可用资金', 'amount.DATA', 'customerAvailable', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('1', 'XPPVUBalaIVZTN_7M2dAFUqCplSR1H93AuEVE60DN0A', '期货客户资金风险通知', 3, 'character_string4', '客户风险度', 'character_string.DATA', 'clientRiskDegree', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('2', 'KJQFQHlmRcX8dvt5vC-Ou9cdxnMiRVFzK-_yasX3wHI', '期货客户交割通知', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('2', 'KJQFQHlmRcX8dvt5vC-Ou9cdxnMiRVFzK-_yasX3wHI', '期货客户交割通知', 2, 'character_string2', '合约代码', 'character_string.DATA', 'contractId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('2', 'KJQFQHlmRcX8dvt5vC-Ou9cdxnMiRVFzK-_yasX3wHI', '期货客户交割通知', 3, 'time3', '交割日期', 'time.DATA', 'deliveryDate', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('2', 'KJQFQHlmRcX8dvt5vC-Ou9cdxnMiRVFzK-_yasX3wHI', '期货客户交割通知', 4, 'const4', '买卖方向', 'const.DATA', 'direction', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('2', 'KJQFQHlmRcX8dvt5vC-Ou9cdxnMiRVFzK-_yasX3wHI', '期货客户交割通知', 5, 'character_string5', '持仓数量', 'character_string.DATA', 'positionVolume', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('3', 'dE8wjYJ2osYLpUSQFuVCGGNq3DnwKPZ5k7qSjWfYUiM', '期货客户行权通知', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('3', 'dE8wjYJ2osYLpUSQFuVCGGNq3DnwKPZ5k7qSjWfYUiM', '期货客户行权通知', 2, 'thing2', '交易所', 'thing.DATA', 'exchangeId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('3', 'dE8wjYJ2osYLpUSQFuVCGGNq3DnwKPZ5k7qSjWfYUiM', '期货客户行权通知', 3, 'character_string3', '合约序列', 'character_string.DATA', 'seriesId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('3', 'dE8wjYJ2osYLpUSQFuVCGGNq3DnwKPZ5k7qSjWfYUiM', '期货客户行权通知', 4, 'time4', '最后交易日', 'time.DATA', 'execDate', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('3', 'dE8wjYJ2osYLpUSQFuVCGGNq3DnwKPZ5k7qSjWfYUiM', '期货客户行权通知', 5, 'character_string5', '持仓数量', 'character_string.DATA', 'positionVolume', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('4', 'FjivXYKD4jaa0xfGCDgn7F-X2jcjrc1gKMMQlLm0_3E', '资金账户解绑成功通知', 1, 'character_string1', '解绑账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('4', 'FjivXYKD4jaa0xfGCDgn7F-X2jcjrc1gKMMQlLm0_3E', '资金账户解绑成功通知', 2, 'time2', '解绑时间', 'time.DATA', 'unbindTime', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('5', 'uHouFWtbxFPdQAQSITxK0ee3KHzKIs0kafS1rvKZfHI', '期货客户强平确认通知', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('5', 'uHouFWtbxFPdQAQSITxK0ee3KHzKIs0kafS1rvKZfHI', '期货客户强平确认通知', 2, 'time2', '强平成交时间', 'time.DATA', 'forceCloseMatchTime', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('5', 'uHouFWtbxFPdQAQSITxK0ee3KHzKIs0kafS1rvKZfHI', '期货客户强平确认通知', 3, 'amount3', '客户可用资金', 'amount.DATA', 'customerAvailable', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('5', 'uHouFWtbxFPdQAQSITxK0ee3KHzKIs0kafS1rvKZfHI', '期货客户强平确认通知', 4, 'character_string4', '客户风险度', 'character_string.DATA', 'clientRiskDegree', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('6', 'FaRDP9rsnudviakltm_fJ7PlXyky_FMxDy_88K3z0YY', '期货申报费收取提醒', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('6', 'FaRDP9rsnudviakltm_fJ7PlXyky_FMxDy_88K3z0YY', '期货申报费收取提醒', 2, 'thing2', '交易所', 'thing.DATA', 'exchangeId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('6', 'FaRDP9rsnudviakltm_fJ7PlXyky_FMxDy_88K3z0YY', '期货申报费收取提醒', 3, 'character_string3', '合约代码', 'character_string.DATA', 'contractId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('6', 'FaRDP9rsnudviakltm_fJ7PlXyky_FMxDy_88K3z0YY', '期货申报费收取提醒', 4, 'character_string4', '报撤单笔数', 'character_string.DATA', 'infoAmount', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('6', 'FaRDP9rsnudviakltm_fJ7PlXyky_FMxDy_88K3z0YY', '期货申报费收取提醒', 5, 'character_string5', '报撤单笔数上限', 'character_string.DATA', 'infoAmountTap', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('7', 'E08eeScGUG-EeQwWoq7lWps6-qz0gnY-jUNOa16rTEc', '资金账户绑定成功通知', 1, 'character_string1', '绑定账户', 'character_string.DATA', 'accountId', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('7', 'E08eeScGUG-EeQwWoq7lWps6-qz0gnY-jUNOa16rTEc', '资金账户绑定成功通知', 2, 'time2', '绑定时间', 'time.DATA', 'bindTime', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('100', '6vOPKHF75sg1DdY-4kKRcBirvBMUAGsr53WDIl5hJr8', '开户申请审批结果通知', 1, 'thing1', '开户姓名', 'thing.DATA', 'openName', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('100', '6vOPKHF75sg1DdY-4kKRcBirvBMUAGsr53WDIl5hJr8', '开户申请审批结果通知', 2, 'phone_number2', '手机号码', 'phone_number.DATA', 'phoneNumber', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('100', '6vOPKHF75sg1DdY-4kKRcBirvBMUAGsr53WDIl5hJr8', '开户申请审批结果通知', 3, 'const3', '开户状态', 'const.DATA', 'openStatus', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('101', 'Yg7cqRVTgDKVAqyDPEetqFTte7wb2RlVcACjEfDC9h4', '账户开户成功通知', 1, 'time1', '开户时间', 'time.DATA', 'openTime', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('101', 'Yg7cqRVTgDKVAqyDPEetqFTte7wb2RlVcACjEfDC9h4', '账户开户成功通知', 2, 'phone_number2', '客服电话', 'phone_number.DATA', 'phoneNumber', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('102', 'SL3lxYfijx9uZpsW54VwewW8TYVqRB42jLXImg04ui8', '银期账户绑定成功通知', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('102', 'SL3lxYfijx9uZpsW54VwewW8TYVqRB42jLXImg04ui8', '银期账户绑定成功通知', 2, 'time2', '绑定时间', 'time.DATA', 'bindTime', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('103', '2nFhPU_AJhZ1U3NyPy8dgjjnC50kksovm3Dr9rML1pQ', '银期转账成功提醒', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('103', '2nFhPU_AJhZ1U3NyPy8dgjjnC50kksovm3Dr9rML1pQ', '银期转账成功提醒', 2, 'time2', '转账时间', 'time.DATA', 'mIOTime', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('103', '2nFhPU_AJhZ1U3NyPy8dgjjnC50kksovm3Dr9rML1pQ', '银期转账成功提醒', 3, 'const3', '转账方式', 'const.DATA', 'mIOType', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('103', '2nFhPU_AJhZ1U3NyPy8dgjjnC50kksovm3Dr9rML1pQ', '银期转账成功提醒', 4, 'amount4', '转账金额', 'amount.DATA', 'mIOAmt', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('103', '2nFhPU_AJhZ1U3NyPy8dgjjnC50kksovm3Dr9rML1pQ', '银期转账成功提醒', 5, 'amount5', '账户余额（期货）', 'amount.DATA', 'accountAmt', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('104', '7obRZqtr7m65IjnSw__aKN69cxyNa3uep2pZT6rsUGY', '结算账户变更办理结果通知', 1, 'character_string1', '资金账号', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('104', '7obRZqtr7m65IjnSw__aKN69cxyNa3uep2pZT6rsUGY', '结算账户变更办理结果通知', 2, 'const2', '办理结果', 'const.DATA', 'transactResult', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('105', 'hMe0bYif2GSynh4vZEsU6kijoiu92vX1H6sDMnGzCDQ', '交易权限申请成功通知', 1, 'character_string1', '资金账号', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('105', 'hMe0bYif2GSynh4vZEsU6kijoiu92vX1H6sDMnGzCDQ', '交易权限申请成功通知', 2, 'time2', '生效时间', 'time.DATA', 'effectiveTime', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('106', '8msAq8_py13URXv9K4VYgir-8ucw9awZbXip52CCS14', '期货日度结算单已生成通知', 1, 'character_string2', '资金账号', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('106', '8msAq8_py13URXv9K4VYgir-8ucw9awZbXip52CCS14', '期货日度结算单已生成通知', 2, 'time1', '结算单日期', 'time.DATA', 'billDate', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('107', 'Vwt7zFy3NzCU-UFEMo4W2KxUK_bf6NXssUOej42HMp4', '期货月度结算单已生成通知', 1, 'character_string2', '资金账号', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('107', 'Vwt7zFy3NzCU-UFEMo4W2KxUK_bf6NXssUOej42HMp4', '期货月度结算单已生成通知', 2, 'time1', '结算单月份', 'time.DATA', 'billMonth', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('108', 'WR3Cj-bQjnt16RfQuU0GnVLL4oXl9p9G9VnBhL4PiZ0', '掌厅修改密码办理成功通知', 1, 'character_string1', '申请编号', 'character_string.DATA', 'applyNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('108', 'WR3Cj-bQjnt16RfQuU0GnVLL4oXl9p9G9VnBhL4PiZ0', '掌厅修改密码办理成功通知', 2, 'time2', '申请时间', 'time.DATA', 'applyTime', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('109', 'sHewedgMwdZoAwd3cUhPhJfqfae-0pRP3Toy-T7GqPs', '银期账户解绑成功通知', 1, 'character_string1', '资金账户', 'character_string.DATA', 'accountNo', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('109', 'sHewedgMwdZoAwd3cUhPhJfqfae-0pRP3Toy-T7GqPs', '银期账户解绑成功通知', 2, 'time2', '解绑时间', 'time.DATA', 'unbindTime', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('110', 'DgmVHGRJE7OpEMX_rp0mjlT0eqEQwS0jsouhG-pqgJc', '销户结果通知', 1, 'const1', '销户结果', 'const.DATA', 'closeResult', 0, '20240704', '10:10:10' ,'');
insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, UPDATE_OP_DATE, UPDATE_OP_TIME, MEMO)
values ('110', 'DgmVHGRJE7OpEMX_rp0mjlT0eqEQwS0jsouhG-pqgJc', '销户结果通知', 2, 'time2', '销户日期', 'time.DATA', 'closeDate', 0, '20240704', '10:10:10' ,'');

insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, APP_NAME, MEMO)
values (111,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',5,'thing5','交易所','thing5.DATA','exchangeId',0,'测试期货有限公司','模板已启用'),
(111,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',1,'character_string1','资金账号','character_string1.DATA','accountId',0,'测试期货有限公司','模板已启用'),
(111,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',3,'character_string3','合约号','character_string3.DATA','contractId',0,'测试期货有限公司','模板已启用'),
(111,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',2,'const2','异常类型','const2.DATA','alertType',0,'测试期货有限公司','模板已启用'),
(111,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',4,'time4','异常类型','time4.DATA','alertTime',0,'测试期货有限公司','模板已启用');


update xone_boss.message_tw_message_define set inner_template_id = CONCAT('risk',inner_template_id) where inner_template_id in ('1','2','3','4','5','6','7');

delete from xone_boss.message_menu;
delete from xone_boss.message_t_menu_action;
delete from xone_boss.message_t_operator;
delete from xone_boss.message_t_operator_auth;
delete from xone_boss.message_t_url_auth_config;

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (76, '账户管理', '9', '账户管理', null, null);

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (77, '账号绑定', '9-1', '账号绑定', null, null);

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (78, '信息分发', '10', '信息分发', null, null);

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (83, '模板管理', '10-1', '模板管理', null, null);

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (80, '消息管理', '10-2', '消息管理', null, null);

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (81, '数据统计', '11', '数据统计', null, null);

insert into xone_boss.message_menu (COLUMN_ID, DEFINITION, MENU_LEVEL, SHORT_NAME, AUTHORITIES, ALIAS)
values (82, '账号绑定统计', '11-1', '账号绑定统计', null, null);



insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (1, 1, date('2018-09-26 07:17:08'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (276, 76, date('2023-10-21 15:57:15'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (277, 76, date('2023-10-21 15:57:15'), 'ADD');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (278, 76, date('2023-10-21 15:57:15'), 'DELETE');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (279, 76, date('2023-10-21 15:57:15'), 'EXPORT');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (280, 76, date('2023-10-21 15:57:15'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (281, 77, date('2023-10-21 16:40:40'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (282, 77, date('2023-10-21 16:40:40'), 'ADD');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (283, 77, date('2023-10-21 16:40:40'), 'DELETE');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (284, 77, date('2023-10-21 16:40:40'), 'EXPORT');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (285, 77, date('2023-10-21 16:40:40'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (286, 78, date('2023-10-21 16:40:40'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (287, 78, date('2023-10-21 16:40:40'), 'ADD');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (288, 78, date('2023-10-21 16:40:40'), 'DELETE');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (289, 78, date('2023-10-21 16:40:40'), 'EXPORT');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (290, 78, date('2023-10-21 16:40:40'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (291, 79, date('2023-10-21 16:40:40'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (292, 79, date('2023-10-21 16:40:40'), 'ADD');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (293, 79, date('2023-10-21 16:40:40'), 'DELETE');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (294, 79, date('2023-10-21 16:40:40'), 'EXPORT');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (295, 79, date('2023-10-21 16:40:40'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (296, 80, date('2023-10-21 16:40:40'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (297, 80, date('2023-10-21 16:40:40'), 'ADD');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (298, 80, date('2023-10-21 16:40:40'), 'DELETE');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (299, 80, date('2023-10-21 16:40:40'), 'EXPORT');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (300, 80, date('2023-10-21 16:40:40'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (301, 81, date('2023-10-21 16:40:40'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (302, 82, date('2023-10-21 16:40:40'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (303, 82, date('2023-10-21 16:40:40'), 'EXPORT');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (304, 83, date('2023-10-21 16:40:40'), 'ADD');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (305, 83, date('2023-10-21 16:40:40'), 'ALL');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (306, 83, date('2023-10-21 16:40:40'), 'DELETE');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (307, 83, date('2023-10-21 16:40:40'), 'QUERY');

insert into xone_boss.message_t_menu_action (ID, MENU_ID, CREATE_TIMESTAMP, ACTION_NAME)
values (308, 83, date('2023-10-21 16:40:40'), 'EXPORT');


insert into xone_boss.message_t_operator (OPERATOR_ID, OPERATOR_NAME, OPERATOR_TYPE, DEPARTMENT_ID, STATUS, PASSWORD, MOBILE, EMAIL, DEVICE_AUTHORITY_FLAG, DATA_AUTHORITY_FLAG, TRADE_AUTHORITY_FLAG, NOTE, UPDATE_TIMESTAMP, LAST_LOGIN_TIMESTAMP, NOW_LOGIN_TIMESTAMP, LOGIN_COUNT, ERROR_LOGIN_COUNT, SESSION_I_D)
values ('admin', 'admin', 1, null, 1, 'c7f66beee198fb411c8623e53cbbc6eb1e0f078b5d68ed7f10d02ffb0af46d44', '18624370121', 'message@dfitc.com', 2, 2, 2, 'admin DO NOT DELETE', '2024-01-01 12:00:00', '2024-01-01 12:00:00', '2024-01-01 12:00:00', 0, 0, null);


insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (1, 'admin', 1, date('2018-09-26 07:17:08'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (824, 'admin', 276, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (825, 'admin', 277, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (826, 'admin', 278, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (827, 'admin', 279, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (828, 'admin', 280, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (829, 'admin', 281, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (830, 'admin', 282, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (831, 'admin', 283, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (832, 'admin', 284, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (833, 'admin', 285, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (834, 'admin', 286, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (835, 'admin', 287, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (836, 'admin', 288, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (837, 'admin', 289, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (838, 'admin', 290, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (839, 'admin', 291, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (840, 'admin', 292, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (841, 'admin', 293, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (842, 'admin', 294, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (843, 'admin', 295, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (844, 'admin', 296, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (845, 'admin', 297, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (846, 'admin', 298, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (847, 'admin', 299, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (848, 'admin', 300, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (849, 'admin', 301, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (850, 'admin', 302, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (851, 'admin', 303, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (852, 'admin', 304, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (853, 'admin', 305, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (854, 'admin', 306, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (855, 'admin', 307, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_operator_auth (ID, OPERATOR_ID, ACTION_ID, CREATE_TIMESTAMP)
values (856, 'admin', 308, date('2023-10-21 16:37:00'));

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/menu', 'GET', 0, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/secret/modify-pwd', 'POST', 0, 'EDIT');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/operatorsession/logout', 'POST', 0, null);

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/deleteAccount', 'POST', 77, 'DELETE');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/exportAccountList', 'POST', 77, 'EXPORT');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/getQryCondition', 'POST', 77, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/params', 'POST', 77, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/exportMessageList', 'POST', 80, 'EXPORT');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/getAccountList', 'POST', 79, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/sendMessage', 'POST', 79, 'ADD');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/getTemplateList', 'POST', 79, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/getTemplateQryCondition', 'POST', 79, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/getAccountListStatistics', 'POST', 82, 'QUERY');

insert into xone_boss.message_t_url_auth_config (API_URL, API_METHOD, MENU_ID, ACTION_NAME)
values ('/messagemanage/exportAccountStatistics', 'POST', 82, 'EXPORT');

commit;
