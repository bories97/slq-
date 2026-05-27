#sql 실습

SELECT * FROM emp;

#1
SELECT ename, sal, comm, (sal + comm) AS sum_sc FROM emp
WHERE comm IS NOT NULL
ORDER BY sum_sc DESC;

#2
SELECT ename, sal, (sal*0.13) AS bbonus, deptno FROM emp
WHERE deptno = 10;

#3
SELECT ename, deptno, sal, mgr, (sal*1.5) AS bbonus FROM emp
WHERE deptno = 30;

#4
SELECT ename, sal, ROUND((sal/(12*6)), 0) AS ysal FROM emp
WHERE deptno = 20;

#5
SELECT ename, sal, ROUND((sal*0.15), 1) AS money FROM emp
WHERE sal >= 1500 AND sal <= 3000;

#6
SELECT ename, sal, CEIL((sal*0.2)) AS money FROM emp
WHERE sal >= 2000;

#7
SELECT deptno, ename, hiredate, CURDATE() AS today,
ROUND(DATEDIFF(CURDATE(), hiredate)/365, 0) AS total_y,
ROUND(DATEDIFF(CURDATE(), hiredate)/30, 0) AS total_m,
ROUND(DATEDIFF(CURDATE(), hiredate)/7, 0) AS total_w
FROM emp;

#8
SELECT ename, sal, (sal - (sal*0.1)) AS tax_sal FROM emp
ORDER by tax_sal DESC;


#16
SELECT AVG(sal) AS avg_sal,
MAX(sal) AS max_sal,
MIN(sal) AS min_sal,
COUNT(*) AS count_pe
FROM emp
WHERE deptno = 10;

#17
SELECT AVG(sal) AS avg_sal,
MAX(sal) AS max_sal,
MIN(sal) AS min_sal,
COUNT(*) AS count_pe,
deptno
FROM emp
GROUP BY deptno;

#18
SELECT deptno,
job,
COUNT(*) AS count_pe
FROM emp
GROUP BY deptno, job;

#19
SELECT job,
COUNT(*) AS count_pe
FROM emp
GROUP BY job
HAVING count_pe >= 4;

#20
SELECT AVG(sal) AS avg_sal,
SUM(sal) AS total_sal,
MAX(sal) AS max_sal,
MIN(sal) AS min_sal,
deptno
FROM emp
GROUP BY deptno
ORDER BY avg_sal DESC;
