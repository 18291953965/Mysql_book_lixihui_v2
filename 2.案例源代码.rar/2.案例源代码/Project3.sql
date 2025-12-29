#Project 3
#####################################
#task1
#【例3.1】略

#【例3.2】使用SQL语句，创建名为onlinedb的数据库。
CREATE DATABASE onlinedb ;

#【例3.3】使用SHOW DATABASES语句，查看数据库服务器中存在的数据库，执行结果如下。
SHOW DATABASES;

#【例3.4】使用SHOW语句，查看数据库onlinedb的信息，执行结果如下。
 SHOW CREATE DATABASE onlinedb;

#【例3.5】使用SQL语句，修改数据库onlinedb的字符集设置为uft8，排序规则设置为utf8_bin。
ALTER DATABASE onlinedb CHARACTER SET utf8 COLLATE utf8_bin ;

#【例3.6】删除数据库服务器中名为onlinedb的数据库。
 DROP DATABASE onlinedb;

#【例3.7】查看MySQL服务器系统支持的存储引擎。
SHOW ENGINES;

#【例3.8】查看MySQL服务器系统支持的默认存储引擎。
SHOW VARIABLES LIKE 'default_storage_engine';


######################################
#task2
#【3.9】创建test_int表，用于测试整数类型的存储。
#（1）创建测试表
CREATE TABLE test_int
(
	 int_1 INT ,
	 int_2 INT UNSIGNED ,
	 int_3 INT(6) ZEROFILL ,
	 int_4 TINYINT ,
	 int_5 TINYINT UNSIGNED
) ;

#（2）添加测试数据
#测试1：添加成功
INSERT INTO test_int VALUES(100, 100, 100, 100, 100);
#测试2：添加失败
INSERT INTO test_int VALUES(100, -100, 100, 100, 100);

#（3）查看表结构
DESC test_int ;

#（4）查询test_int表
SELECT * FROM test_int ;

#【例3.10】创建test_dec表，用于测试小数类型的数据存储。
#（1）创建测试表
CREATE TABLE test_dec
(
	 float_1 FLOAT(10, 2) ,
	 double_2 DOUBLE(10, 2) ,
	 decimal_3 DECIMAL(10, 2)
) ;

#（2）添加测试数据
INSERT INTO test_dec VALUES(12345678.99, 12345678.99, 12345678.99);

#（3）查询表结果
SELECT * from test_dec ;


#【例3.11】创建test_date表，用于测试日期类型的数据存储。
#（1）创建测试表
CREATE TABLE test_date
(
	 year_1 YEAR , 
	 date_2 DATE ,
	 time_2 TIME ,
	 datetime_4 datetime ,
	 timestamp_5 TIMESTAMP
) ;

#（2）添加测试数据
INSERT INTO test_date VALUES(NOW(), CURRENT_DATE, CURRENT_TIME, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
select CURRENT_date;
#（3）查询表结果
SELECT * from test_date ;

#【例3.12】创建test_char1表，测试字符串类型单列数据存储大小。
#测试1：超出列长度的定义
CREATE TABLE test_char1
(
	 varchar_1 VARCHAR(65535) 
) ;
#测试2：超出列长度的定义
drop TABLE test_char1;
CREATE TABLE test_char1
(
	 varchar_1 VARCHAR(21845) 
) ;
#测试3：符合列长度的定义
CREATE TABLE test_char1
(
	 varchar_1 VARCHAR(21844) 
) ;

#【例3.13】创建test_char2表，测试单行数据的存储大小。
#测试1：超出行长度的定义
CREATE TABLE test_char2
(
	 varchar_1 VARCHAR(21844) ,
	 char_2 CHAR(10)
) ;
#测试2：符合行长度的定义
CREATE TABLE test_char2
(
	 varchar_1 VARCHAR(21834) ,
	 char_2 CHAR(10)
) ;


#【例3.14】创建test_json表，测试JSON数据类型的存储。
#（1）创建测试表
CREATE TABLE test_json
(
	 json_1 JSON ,
	 json_2 JSON
) ;
#（2）添加测试数据
INSERT INTO test_json 
VALUES('{ "uid":"1", "uname":"李明"}','["reading", "music"]') ;
		 
#（3）查看结果
SELECT * FROM test_json ;
		
#############################################
#task3
#【例3.15】查看onlinedb数据库下的数据表。
#（1）使用USE语句将onlinedb设为当前数据库。
 USE onlinedb;

#（2）查看数据表。
 SHOW TABLES;
	 
#【例3.16】略

#【例3.17】使用CREATE TABLE语句，实现【例3.16】中users表的创建。
CREATE TABLE users (
  uid int(11) PRIMARY KEY AUTO_INCREMENT COMMENT '用户id',
  uname varchar(30) NOT NULL,
  upwd varchar (50) NOT NULL,
  ugender char(1) DEFAULT '男'
);

SHOW TABLES;

#【例3.18】使用DESCRIBE语句查看users的表结构，执行结果如下
 DESCRIBE onlinedb.users;

#【例3.19】使用SHOW FULL COLUMNS FROM语句查看users的表结构。
SHOW FULL COLUMNS FROM users ;

#【例3.20】使用SHOW CREATE TABLE语句查看users的表结构，执行结果如下。
SHOW CREATE TABLE users \G;

#【例3.21】使用\G语法查看users的表结构，执行结果如下。
 DESC USERS \G;

#【例3.22】将数据库onlinedb中的users表更名为users_new表，执行结果如下。
ALTER TABLE users RENAME users_new;

#【例3.23】将users_new表中upwd的字段名称修改为upassword，数据类型为varchar(50)。执行结果如下。
ALTER TABLE users_new CHANGE upwd upassword varchar(50);

#【例3.24】修改users_new表，将upassword字段类型改为varbinary，长度为50。执行结果如下。
 ALTER TABLE users_new MODIFY upassword varbinary(50);

#【例3.25】修改users_new表，将字段upassword排列到ugender字段之后。
 ALTER TABLE users_new MODIFY upassword varbinary(50) AFTER ugender;

#【例3.26】在users_new表中增加字段ulogin，用于存储用户的登录帐号，其数据类型为varchar(20)，并将其放在uid之后。
 ALTER TABLE users_new ADD ulogin varchar(20) AFTER uid;

#【例3.27】删除users_new表中的字段ugender。
ALTER TABLE users_new DROP ugender;


#【例3.28】复制users_new表的结构及数据到temp1表。执行结果如下
CREATE TABLE temp1 SELECT * FROM users_new;

#【例3.29】复制users_new表的结构到temp2表，执行结果如下。
CREATE TABLE temp2 SELECT * FROM users_new WHERE FALSE;

#【例3.30】复制users_new表的结构到temp3表，执行结果如下。
 CREATE TABLE temp3 LIKE users_new;

#【例3.31】复制users_new表，将ulogin和upassword两列数据到temp4表。执行结果如下。
CREATE TABLE temp4 AS (SELECT ulogin, upassword FROM users_new);

#【例3.32】删除名为temp1的表。执行结果如下。
 DROP TABLE temp1;
 DESC temp1;

#【例3.33】同时删除名为temp2、temp3和temp4的表，执行结果如下。
DROP TABLE temp2, temp3, temp4;

#############################################
#task4
#【例3.34】略

#【例3.35】使用SQL语句，创建商品表goods，并设置gid列为主键
CREATE TABLE goods
(gid int PRIMARY KEY,     #标识该字段为主键
 gname varchar(30) NOT NULL,
 gprice decimal(20,2)
 );

#【例3.36】创建购物车表cart，字段属性如表3-9所示。
CREATE TABLE cart 
(gid int,
 uid int,
 cnum int,
 PRIMARY KEY(gid,uid)          #定义复合主键
 );

#【例3.37】为商品goods添加字段gcode（商品编号），类型为varchar(50)，不为NULL，并将其放置gid字段之后。
ALTER TABLE goods 
ADD gcode varchar(50) NOT NULL AFTER gid ;


#【例3.38】修改购物车表cart，将购买数量的默认值设置为1。
 ALTER TABLE cart 
 MODIFY cnum int DEFAULT 1 ;                #修改默认值为1

#【例3.39】修改users_new表，为字段登录名ulogin添加UNIQUE约束。
ALTER TABLE users_new
MODIFY ulogin varchar(50) UNIQUE ;

#【例3.40】修改goods表，为商品价格添加CHECK约束，要求价格必须大于0等于。
ALTER TABLE goods
ADD CONSTRAINT ck_gprice CHECK(gprice >= 0) ;

#【例3.41】略

#【例3.42】使用SQL语句，为goods表添加cid字段，数据类型为int，放在gid后，并为cid字段添加外键约束，引用category表中的cid字段。
ALTER TABLE goods_temp
ADD cid int AFTER gid,
ADD CONSTRAINT fk_goods_cid FOREIGN KEY(cid) REFERENCES category(cid);

#【例3.43】修改【例3.42】，为外键约束级增加联更新和级联删除。
 ALTER TABLE goods
 ADD CONSTRAINT fk_goods_cid FOREIGN KEY(cid) REFERENCES
 category(cid) ON UPDATE CASCADE ON DELETE CASCADE;


#【例3.44】【例3.44】删除goods表定义的主键、外键约束fk_goods_cid和CHECK约束ck_gprice，执行结果如下。
ALTER TABLE goods_temp DROP PRIMARY KEY ;
ALTER TABLE goods_temp DROP FOREIGN KEY fk_goods_cid; 
ALTER TABLE goods_temp DROP CHECK ck_gprice;


#############################################
#task5
#【例3.45】
#略

#【例3.46】向category表添加新记录，其中cname的值为“运动”，cid的值为7。
 INSERT INTO category VALUES(7,'运动');
#或
INSERT INTO category VALUES(null,'运动');

#【例3.47】为users表中添加新记录，其中ulogin为“13978000000”，uname为“李明”，upwd为“123”。
INSERT INTO users(ulogin,uname,upwd) 
VALUES('13978000000','李明','123');

#【例3.48】向users表中添加新记录，其中uid为1，登录名为“13546780000”用户名为“刘立”，密码为“111”，其余用默认值。
INSERT INTO users(uid,ulogin,uname,upwd)
VALUES(1,'13546780000','刘立','111');

#【例3.49】使用REPLACE语句，操作【例3.48】。
REPLACE INTO users(uid,ulogin,uname,upwd)
VALUES(1,'13546780000','刘立','111');

#【例3.50】向users表中添加3条新记录。执行结果如下。
INSERT INTO users(ulogin,uname,upwd) 
VALUES ('13123450000','郑霞','asd'),
       ('15676540000','刘红','555'),
       ('13456789000','朱小兰','123') ;

#【例3.51】向user表中添加3条新记录，如果记录有重复的实行替换。
REPLACE INTO users(uid,uname,ugender,upwd,ulogin) 
VALUES (2,'关关','女','qaz','13132540000'),
		  (4,'李兰','女','666','13154320000'),
			(5,'张顺','男','333','13125430000');

#【例3.52】向users表中添加记录，其中ulogin为“15987650000”，uname的值为“曲甜甜”，upwd值为“666”，usex的值为“女”。
INSERT INTO users
SET ulogin = '15987650000',
    uname = '曲甜甜',
    upwd = '666',
    ugender = '女';

#【例3.53】修改users表，将用户刘红的性别修改为女。
UPDATE users
SET ugender= '女'
WHERE uname= '刘红' ;

#【例3.54】修改users表，将所有用户密码重置为“888888”。
UPDATE users
SET upwd = '888' ;

#【例3.55】删除users表中性别为“男”的用户。
DELETE FROM users
WHERE ugender = '男';

#【例3.56】删除users表所有记录。
DELETE FROM users ;
SELECT * FROM users;

#【例3.57】向users表中添加2条新记录。执行结果如下。
INSERT INTO users_bak(ulogin,uname,upwd)
VALUES ('13123450000','郑霞','asd'),
       ('15676540000','刘红','555')

#【例3.58】使用TRUNCATE语句，删除users表所有记录。
TRUNCATE users;

