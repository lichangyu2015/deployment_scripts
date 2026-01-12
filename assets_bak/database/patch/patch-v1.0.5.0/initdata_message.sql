insert into xone_boss.message_tw_message_define (INNER_TEMPLATE_ID, TEMPLATE_ID, TEMPLATE_NAME, FIELD_NUMBER, FIELD_ID, FIELD_NAME, FIELD_DATA_TYPE, FIELD_KEY, FIELD_STATUS, APP_NAME, MEMO)
values (7,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',5,'thing5','交易所','thing5.DATA','exchangeId',0,'测试期货有限公司','模板已启用'),
(7,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',1,'character_string1','资金账号','character_string1.DATA','accountId',0,'测试期货有限公司','模板已启用'),
(7,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',3,'character_string3','合约号','character_string3.DATA','contractId',0,'测试期货有限公司','模板已启用'),
(7,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',2,'const2','异常类型','const2.DATA','alertType',0,'测试期货有限公司','模板已启用'),
(7,'Afr1vkNRgjhjGGwP5aXb-7xqsL2fYkXTbgt-iSt4EFA','期货异常交易提醒',4,'time4','异常类型','time4.DATA','alertTime',0,'测试期货有限公司','模板已启用');

ALTER TABLE `message_tw_open_account` ADD COLUMN `phone_number` VARCHAR(128) NOT NULL DEFAULT '';