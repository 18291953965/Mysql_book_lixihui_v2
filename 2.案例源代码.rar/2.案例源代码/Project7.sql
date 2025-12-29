# project7
# begin
##############################################
#task 1：数据库用户权限管理

#【例7.1】创建名为user1的用户。
CREATE USER 'user1' ;

#查看用户
SELECT host, user, authentication_string
FROM mysql.user WHERE user = 'user1';

#【例7.2】创建名为user2的用户，只能在本机登录，密码为“123456“。
CREATE USER 'user2'@'localhost' IDENTIFIED BY '123456' ;

#【例7.3】创建名为user3和user4的用户，密码分别为“user333”和“user444”，其中user3只能从本地登录，user4可以从任意地址登录。
CREATE USER 'user3'@'localhost' IDENTIFIED BY 'user333', 
            'user4'@'%' IDENTIFIED BY 'user444' ;

#【例7.4】创建名为user5的用户，使用插件为“mysql_native_password”。
CREATE USER 'user5'@'localhost' 
            IDENTIFIED WITH 'mysql_native_password' BY '123456';

#【例7.5】创建名为user6的用户，设置密码过期时间为30天。
CREATE USER 'user6'@'localhost' IDENTIFIED BY 'user666'
PASSWORD EXPIRE INTERVAL 30 DAY ;

#【例7.6】创建名为user7的用户，设置该用户一小时内最多连接服务器5次。
CREATE USER 'user7'@'localhost' IDENTIFIED BY 'user777'
WITH MAX_CONNECTIONS_PER_HOUR 5 ;

#【例7.7】修改用户user1的密码为“123456”。
ALTER USER 'user1'@'%' IDENTIFIED BY '123456' ;

#【例7.8】修改当前用户密码为“123456”。
ALTER USER user() IDENTIFIED BY '123456' ;

#【例7.9】修改用户user1的密码为queen。
SET PASSWORD FOR 'user1'@'%' = 'queen' ;

#【例7.10】修改用户user2的密码为“1234”。
#在CMD命令提示符下执行
mysqladmin –u user2 –p password 123456

#【例7.11】修改用户user1和user2的名称分别为lily和jack，lily可从任意主机登录。
RENAME USER ' user1'@'%' to 'lily'@'%',
            'user2'@'localhost' to 'Jack'@'localhost';

#【例7.12】锁定账户'jack'@'localhost'。
ALTER USER 'jack'@'localhost' ACCOUNT LOCK;

#【例7.13】为账户'lily'@'%'添加资源控制，每小时该用户查询数据库次数不超过100次。。
ALTER USER 'lily'@'%' WITH MAX_QUERIES_PER_HOUR 100;

#【例7.14】删除用户user6和user7。
DROP USER user6@localhost ,user7@localhost ;

#【例7.15】授予用户'lily'@'%'对数据库onlinedb所有表有SELECT、INSERT、UPDATE和DELETE的权限。
GRANT SELECT,INSERT,UPDATE,DELETE ON onlinedb. * TO 'lily'@'%';

#【例7.16】查看用户'lily'@'%'的权限。
SHOW GRANTS FOR 'lily'@'%';

#【例7.17】授予用户'jack'@'localhost'对数据库onlinedb在goods表中gname、gprice、gimage三列数据有UPDATE的权限。
GRANT UPDATE(gname, gprice, gimage)
     ON onlinedb.goods TO 'jack'@'localhost';

#【例7.18】授予用户'jack'@'localhost',对数据库onlinedb中名为“proc_getGoodsPage”存储过程的执行权限。
GRANT EXECUTE ON PROCEDURE onlinedb. proc_getGoodsPage TO 'jack'@'localhost';

#【例7.19】收回用户'jack'@'localhost'对数据库onlinedb中名为“proc_getGoodsPage”存储过程的执行权限。
REVOKE EXECUTE ON PROCEDURE onlinedb.proc_getGoodsPage 
FROM 'jack'@'localhost'; 

#【例7.20】收回用户'jack'@'localhost'的所有权限。
REVOKE ALL PRIVILEGES,GRANT OPTION FROM 'jack'@'localhost';

#【例7.21】刷新用户权限。
FLUSH PRIVILEGES ;

#【例7.22】-【例7.23】
# 略

#【例7.24】创建app_developer、app_read和app_write三个角色。
CREATE ROLE 'app_developer', 'app_read', 'app_write' ;

#【例7.25】为app_developer、app_read和app_write三个角色分配权限。
#将onlinedb数据库的所有权限分配给角色app_developer
GRANT ALL ON onlinedb.* TO 'app_developer';
#将onlinedb数据库上数据查询权限分配给角色app_read
GRANT SELECT ON onlinedb.* TO 'app_read' ;
#将onlinedb数据库上数据修改权限分配给角色app_read
GRANT INSERT, UPDATE, DELETE ON onlinedb.* TO 'app_write' ;

#【例7.26】将用户jack和lily设定为app_developer角色，将用户user5和user6设定为app_read角色，将用户test设定为app_read和app_write角色。
#指定用户为app_developer角色
GRANT 'app_developer' TO 'jack'@'localhost', 'lily'@'%';
#指定用户为app_ read角色
GRANT 'app_read' TO 'user5'@'localhost', 'user6'@'localhost';
#指定用户为app_ read和app_write角色
GRANT 'app_read', 'app_write' TO 'test'@'localhost'


#task 2：使用事务保证数据操作的安全性

#【例7.27】手动提交事务应用示例。在onlinedb数据库中，当用户成功提交订单后（向orders表添加一条记录），用户积分按规则增加。
#操作步骤如下。
#（1）事务操作前，查看数据
USE onlinedb;
Database changed
#查看uid为2的用户名和积分
SELECT uname, ucredit FROM users WHERE uid = 2;
#（2）开启事务，执行数据处理
#开启事务
START TRANSACTION ;
#uid为2的用户提交了订单，订单金额为125元
INSERT INTO orders(uid,ocode,oamount) values(2,'O1232',125) ;
#修改uid为2的用户积分，每10元积1分
UPDATE users SET ucredit = ucredit + 125/10 WHERE uid = 2 ;
#（3）手动事务提交，查看数据
#提交事物
COMMIT ;
SELECT uname, ucredit FROM users WHERE uid = 2 ;

#【例7.28】-【例7.29】
#略

#【例7.30】查看系统变量@@session.transaction_isolation。
SELECT @@session.transaction_isolation ;

#【例7.31】修改当前会话的隔离级别为提交读（READ-COMMITTED）。
SET @@session.transaction_isolation = 'READ-COMMITTED';

#【例7.32】
#略


#task 3：使用锁保证事务并发的安全性
#【例7.33】-【例7.35】
#略


#############################################################
#end