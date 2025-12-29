#【例1.1】-【例1.3】略
#【例1.4】Navicat中执行查询语句，查看MySQL内置的系统变量
SHOW VARIABLES;

#【例1.5】查看MySQL支持的字符集。
SHOW CHARACTER SET ;
#或
SHOW CHARSET;

#【例1.6】查看uft8mb4相关字符集的校对规则。
SHOW COLLATION LIKE 'utf8mb4_0900%' ;


#【例1.7】查看“SQL语言👍”，在指定字符集下的转换结果，其中“👍”为emoji字符。
SELECT CONVERT('SQL语言👍' USING utf8mb4),
			CONVERT('SQL语言👍' USING utf8),
			CONVERT('SQL语言👍' USING gbk),
			CONVERT('SQL语言👍' USING latin1);


#【例1.8】使SHOW语句查看字符集变量
SHOW VARIABLES LIKE 'char%' ;


#【例1.9】使用SET语句修改字符集变量。
SET character_set_client = utf8mb4 ;
SET character_set_connection = utf8mb4;
SET character_set_results = utf8mb4;
#或
SET NAMES utf8mb4;





