SELECT username,
       lname AS 'Last Name',
       FNAME AS 'First Name',
       parti.descrp AS 'Partition',
       CASE GR_FLG WHEN 'G' THEN 'Manually' WHEN 'C' THEN 'Class' WHEN 'NULL' THEN 'None' END AS 'Granted through'
FROM   UID
       FULL OUTER JOIN
       USER_PARTITION
       ON uid.ID = USER_PARTITION.ID
       FULL OUTER JOIN
       PARTI
       ON USER_PARTITION.PARTID = parti.ID;