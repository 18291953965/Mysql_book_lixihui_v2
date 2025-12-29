# project8
# begin
##############################################
#task 1：备份和恢复数据

#【例8.1】
#略

#以下8.2-8.4题均在Windows命令行执行。
#【例8.2】使用root用户备份onlinedb数据库下的goods表和users表，并将备份好的文件保存到D盘根目录，文件名为users_bak.sql。
mysqldump –uroot –p  onlinedb goods users > D:\users_bak.sql

#【例8.3】使用root用户备份onlinedb数据库和mysql数据库。
mysqldump –uroot –p –database onlinedb mysql > D:\dbs_bak.sql

#【例8.4】使用root用户备份该服务器下的所有数据库。
mysqldump –uroot –p ––all-database > D:\alldb_bak.sql

#【例8.5】
#略

#8.6题在Windows命令行执行。
#【例8.6】使用mysql命令将脚本文件“users_bak.sql”还原成数据库test中。
mysql –uroot –p  test < D:\users_bak.sql

#【例8.7】使用SOURCE语句实现【例8.6】的操作。
USE test

SOURCE d:/users_bak.sql

#【例8.8】使用SELECT…INTO OUTFILE语句导出onlinedb数据库中的goods表中的数据。其中，字段之间用“、”隔开，字符型数据用双引号分隔。
SELECT * FROM goods
INTO OUTFILE 'D:\goods.txt'
FIELDS TERMINATED BY '\、' OPTIONALLY ENCLOSED BY '\" '
LINES TERMINATED BY '\r\n';

#以下8.9-8.10题均在Windows命令行执行。
#【例8.9】使用mysql工具导出onlinedb数据库中的users表中的数据。
mysql –u root –p –e ”SELECT * FROM users” onlinedb > D:\users.txt

#【例8.10】使用mysql命令导出onlinedb数据库中users表的数据，生成HTML文件。
mysql –u root –p -H ”SELECT * FROM users” onlinedb > D:\users.html


#【例8.11】
#略

#【例8.12】使用LOAD DATA INFILE语句将D盘根目录下goods.txt文件中的数据导入至数据库onlinedb中goods表中。
LOAD DATA INFILE 'D:\goods.txt' 
INTO TABLE onlinedb.goods
FIELDS TERMINATED BY '、' OPTIONALLY ENCLOSED BY '\" '
LINES TERMINATED BY '\r\n';

#task2 使用日志备份和恢复数据
#【例8.13】
#略

#【例8.14】使用SHOW BINARY LOGS语句查看当前二进制日志个数及文件信息
SHOW BINARY LOGS ;

#8.15-8.16题在Windows命令行执行。
#【例8.15】使用mysqlbinlog命令查看二进制日志文件logbin.000001的内容。
#（1）设置二进制日志文件所在的目录设置为当前目录。
cd  C:\ProgramData\MySQL\MySQL Server 8.0\data
#（2）使用mysqlbinlog查看日志文件。
mysqlbinlog -v logbin.000001

#【例8.16】将二进制日志文件logbin.000001的内容，输出到名为mysql_temp.sql文件。
mysqlbinlog -vv logbin.000001 > mysql_temp.sql 

#【例8.17】使用mysqlbinlog恢复MySQL数据库到“2019-9-24 09:57:00”时的状态。
mysqlbinlog --stop-date="2019-9-24 09:57:00" "logbin.000001" |mysql –uroot –p

#【例8.18】使用mysqlbinlog恢复logbin.000001文件中偏移位置从314至454之间的所有操作恢复。
#（1）在Windows命令窗口中输入如下命令。
mysqlbinlog --start-position=314 --stop-position=454 --database=onlinedb logbin.000001 | mysql -uroot -p

#【例8.19】使用PURGE MASTER LOGS删除比logbin.000003编号小的日志文件。
#（1）使用SHOW BINARY LOGS语句查看当前二进制日志文件。
SHOW BINARY LOGS;
#（2）删除比logbin.000003编号小的日志文件，语句如下。
PURGE BINARY LOGS TO 'logbin.000003' ;

#【例8.20】查看MySQL的错误日志。
SHOW VARIABLES LIKE 'log_error' ;

#【例8.21】
#略

#【例8.22】使用SHOW VARIABLES语句查看通用查询日志的系统变量。
 SHOW VARIABLES LIKE 'general%'

#【例8.23】使用SET语句关闭通用查询日志的系统变量。
SET GLOBAL general_log = OFF;

#【例8.24】设置输出通用查询日志格式为table。
SET GLOBAL log_output='file';

SHOW VARIABLES LIKE 'log_output';

#【例8.25】-【例8.26】
#略
#############################################################
#end