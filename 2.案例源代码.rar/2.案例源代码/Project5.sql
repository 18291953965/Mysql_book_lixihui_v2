# project5
# begin
##############################################
#task 1：视图

#【例5.1】
# 略

#【例5.2】创建名为view_cart的视图，用来显示购物车信息，列出用户id、用户名、商品id、商品名称、购买数量以及商品价格。
CREATE VIEW view_cart(uid, uname, gid, gname, price, num)
AS
SELECT u.uid, u.uname, g.gid, g.gname, g.gprice, c.cnum
FROM users u JOIN cart c JOIN goods g
ON u.uid=c.uid AND c.gid=g.gid ;


【例5. 3】查看onlinedb数据库中所有的视图信息。
SELECT * 
FROM information_schema.views 
WHERE table_schema = 'onlinedb';


#【例5.4】使用SHOW TABLE STATUS语句查看名为view_cart的视图。
SHOW TABLE STATUS LIKE 'view_cart' \G;

#【例5. 5】使用DESCRIBE语句查看名为view_cart的视图。
DESCRIBE view_cart ; 

#【例5. 6】查询用户段湘林购物车中的商品id, 商品名称，价格和购买数量
SELECT uid,gid, gname, price, num FROM view_cart
WHERE uname = '段湘林' ;

#扩展1
#查询用户段湘林购物车中的商品总价。
SELECT SUM(price*num) 
FROM view_cart
WHERE uname = '段湘林' ;

desc goods;


#【例5. 7】查询用户蔡静在2021年全年的总销费金额
SELECT SUM(gprice*inum) as total_2021
FROM view_users_orders 
WHERE uname = '蔡静'  AND YEAR(ordertime) = 2021;

#【例5.8】修改名为view_cart的视图，在原有查询的基础上增加用户的邮箱。
CREATE OR REPLACE VIEW view_cart(uid, uname, uemail, gid, gname, price, num)
AS
SELECT u.uid, u.uname, u.uemail, g.gid, g.gname, g.gprice, c.cnum
FROM users u JOIN cart c JOIN goods g
ON u.uid=c.uid AND c.gid=g.gid ;

#【例5.9】创建名为view_users的视图，列出用户id、登录名、用户名、密码和性别。
CREATE OR REPLACE VIEW view_users 
AS
SELECT uid, ulogin, uname, upwd, ugender
FROM users ;
#
SELECT * 
FROM information_schema.views 
WHERE table_schema = 'onlinedb';

#【例5.10】使用ALTER VIEW语句实现【例5.8】。
ALTER VIEW view_cart(uid,uname,uemail,gid,gname,price,num)
AS
SELECT u.uid, u.uname, u.uemail, g.gid, g.gname, g.gprice, c.cnum
FROM users u JOIN cart c JOIN goods g
ON u.uid=c.uid AND c.gid=g.gid ;

#【例5.11】删除视图view_users_orders。
DROP VIEW view_users_orders ;

SHOW CREATE VIEW view_users_orders ;

#【例5.12】通过视图view_cart修改用户李小莉的邮箱为'lixiaoli@qq.com'。
UPDATE view_cart
SET uemail = 'lixiaoli@qq.com'
WHERE uname = '李小莉' ;
#验证修改结果
SELECT uemail FROM users WHERE uname = '李小莉' ;

【例5.13】通过视图view_users，向数据表users中插入一条记录。
INSERT INTO view_users(ulogin, uname, upwd, ugender)
VALUES('13876431290', '周鹏', '123', '男') ;

SELECT * FROM users;

#【例5.14】通过视图view_users，删除数据表users用户名为“周鹏”的记录。
DELETE FROM view_users
WHERE uName='周鹏'


#【例5.15】
#略

#【例5.16】
#略

#【例5.17】创建goods_bak表，并在gcode列上创建名为ix_gcode的唯一索引。
CREATE TABLE goods_bak
(  gid int NOT NULL PRIMARY KEY AUTO_INCREMENT,
   cid int,
   gcode varchar(50) NOT NULL,
   gname varchar(100) NOT NULL,
   gprice decimal(10,2),
   gsale_qty int,
	 ginfo varchar(20000),     #商品详情
   UNIQUE INDEX ix_gcode(gcode)
 );


#【例5.18】在users表的ulogin、uname和uemail三列上创建名为ix_users的复合索引。
ALTER TABLE users
ADD INDEX ix_users (ulogin, uname, uemail) ;

#【例5.19】在goods_bak表的gname列上创建名为ix_gname的前缀索引，取gname列数据库前10个字符。
CREATE INDEX ix_gname
ON goods_bak(gname(10));

#【例5.20】在goods_bak表的ginfo列上创建名为ix_ft_ginfo的全文索引。
CREATE FULLTEXT INDEX ix_ft_ginfo
ON goods_bak(ginfo);

#【例5.21】使用SHOW INDEX FROM语句，查看goods_bak表的索引信息。
SHOW INDEX FROM goods_bak ;

#【例5.22】删除goods_bak表上名为ix_ft_ginfo的索引。
ALTER TABLE goods_bak 
DROP INDEX ix_ft_ginfo ;

#【例5.23】删除goods_bak表中名为ix_gname的索引。
DROP INDEX ix_gname ON goods_bak ;

#【例5.24】设置goods_bak表中ix_gcode索引为隐形索引。
ALTER TABLE goods_bak
ALTER INDEX ix_gcode INVISIBLE ;

#【例5.25】使用EXPLAIN语句分析查询users_bg表的执行计划。
EXPLAIN SELECT * FROM users_bg WHERE card = 'HS395964JA39'

#【例5.26】使用EXPLAIN语句中ANALYZE关键字分析执行时间。
EXPLAIN ANALYZE SELECT * FROM users_bg WHERE card = 'HS395964JA39';

#【例5.27】查看【例5.26】查询执行的精确时间。
#开启profile功能
SET profiling = 1;
#执行查询语句
SELECT * FROM users_bg WHERE card = 'HS395964JA39' ;
#查看语句执行的精确时间
SHOW profiles \G;


#【例5.28】为表users_bg中card列建立索引，并再次查看执行计划和执行时间。
show index FROM users_bg;
#建立索引
CREATE INDEX ix_card ON users_bg(card);
#查看执行计划
EXPLAIN SELECT * FROM users_bg WHERE card = 'HS395964JA39' ;
#查看执行时间
EXPLAIN ANALYZE SELECT * FROM users_bg WHERE card = 'HS395964JA39' ;

#【例5.29】使用LIMIT语句返回users_bg表中的第500001-500010行共10行数据。
EXPLAIN SELECT * FROM  users_bg LIMIT 500000,10 ;
EXPLAIN ANALYZE SELECT * FROM  users_bg LIMIT 500000,10 ;

EXPLAIN SELECT * FROM  users_bg WHERE id > 500000 LIMIT 10 ;
EXPLAIN ANALYZE SELECT * FROM  users_bg WHERE id > 500000 LIMIT 10 ;


#【例5.30】查询users_bg表中的id和card列，并按card列升序排列，返回500001-500010之间的行。
#查看执行计划
EXPLAIN SELECT  id, card FROM  users_bg WHERE id > 500000 ORDER BY card LIMIT 10 ;
#执行查询
SELECT  id, card FROM  users_bg WHERE id > 500000 ORDER BY card LIMIT 10 ;
#查看精确时间
SHOW profiles \G;
#在card列上建立索引后，再执行上述三行语句，对比查询结果。
CREATE INDEX ix_card ON users_bg(card);

#【例5.31】查询users_bg表中的card，age列，并按card列排序，返回1000行数据。
#查看执行计划
EXPLAIN SELECT card, age FROM  users_bg ORDER BY card LIMIT 1000 ;
#执行查询
SELECT card, age FROM  users_bg ORDER BY card LIMIT 1000 ;
#查看精确时间
SHOW profiles \G;
#在card,age列上建立复合索引后，再执行上述三行语句，对比查询结果。
#先删除索引
DROP INDEX ix_card ON users_bg;
#再创建复合索引
CREATE INDEX ix_mix_card ON users_bg(card, age);

#############################################################
#end