-- (8.21 DB 과제 ~ 8.23 09:00 AM 까지)
    
-- 151. (08-21 과제)모든 사원의 모든 정보를 조회한다. 결과 107건
    SELECT 
	  EMPLOYEE_ID
	, FIRST_NAME
	, LAST_NAME
	, EMAIL
	, PHONE_NUMBER
	, HIRE_DATE
	, JOB_ID
	, SALARY
	, COMMISSION_PCT
	, MANAGER_ID
	, DEPARTMENT_ID 
  FROM EMPLOYEES;

-- 152. (08-21 과제)근무하는 부서가 없는 사원의 모든 정보를 조회한다. 결과 1건
SELECT 
	  EMPLOYEE_ID
	, FIRST_NAME
	, LAST_NAME
	, EMAIL
	, PHONE_NUMBER
	, HIRE_DATE
	, JOB_ID
	, SALARY
	, COMMISSION_PCT
	, MANAGER_ID
	, DEPARTMENT_ID 
  FROM EMPLOYEES
 WHERE DEPARTMENT_ID IS NULL;

-- 153. (08-21 과제)수행하는 직무가 없는 사원의 모든 정보를 조회한다. 결과 0건
SELECT 
	  EMPLOYEE_ID
	, FIRST_NAME
	, LAST_NAME
	, EMAIL
	, PHONE_NUMBER
	, HIRE_DATE
	, JOB_ID
	, SALARY
	, COMMISSION_PCT
	, MANAGER_ID
	, DEPARTMENT_ID 
  FROM EMPLOYEES
 WHERE JOB_ID IS NULL; 

-- 154. (08-21 과제)부서와 직무가 모두 있는 사원의 모든 정보를 조회한다. 결과 106건
SELECT 
	  EMPLOYEE_ID
	, FIRST_NAME
	, LAST_NAME
	, EMAIL
	, PHONE_NUMBER
	, HIRE_DATE
	, JOB_ID
	, SALARY
	, COMMISSION_PCT
	, MANAGER_ID
	, DEPARTMENT_ID 
  FROM EMPLOYEES
 WHERE JOB_ID IS NOT NULL
   AND DEPARTMENT_ID IS NOT NULL;
  
-- 155. (08-21 과제)부서장이 없는 모든 부서의 모든 정보를 조회한다. 결과 9건
SELECT 
	   E.EMPLOYEE_ID
	 , E.FIRST_NAME
	 , E.LAST_NAME
	 , E.EMAIL
	 , E.PHONE_NUMBER
	 , E.HIRE_DATE
	 , E.JOB_ID
	 , E.SALARY
	 , E.COMMISSION_PCT
	 , E.MANAGER_ID
	 , E.DEPARTMENT_ID 
	 , D.MANAGER_ID 
  FROM EMPLOYEES E INNER JOIN DEPARTMENTS D ON E.EMPLOYEE_ID = D.DEPARTMENT_ID
 WHERE D.MANAGER_ID IS NULL;

-- 156. (08-21 과제)부서장이 있는 모든 부서의 모든 정보를 조회한다. 결과 27건
SELECT DEPARTMENT_ID
	 , DEPARTMENT_NAME
	 , MANAGER_ID
	 , LOCATION_ID
  FROM DEPARTMENTS 
  WHERE DEPARTMENT_NAME IS NOT NULL;

-- 157. (08-21 과제)부서장의 모든 사원 정보를 조회한다. 결과 11건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES 
 WHERE EMPLOYEE_ID IN (SELECT MANAGER_ID 
 						FROM DEPARTMENTS);
 			

-- 158. (08-21 과제)사원의 이름만 조회한다. 107건
SELECT FIRST_NAME
  FROM EMPLOYEES;
  
-- 159. (08-21 과제)사원의 이름이 7자리인 사원의 모든 정보를 조회한다. 결과 23건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES
 WHERE FIRST_NAME LIKE '_______';

-- 160. (08-21 과제)사원의 이메일이 6자리인 사원의 모든 정보를 조회한다. 결과 25건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES
 WHERE EMAIL LIKE '______';

-- 161. (08-21 과제)모든 지역의 모든 정보를 조회한다. 결과 23건
SELECT 
	    LOCATION_ID
	  , STREET_ADDRESS
	  , POSTAL_CODE
	  , CITY
	  , STATE_PROVINCE
	  , COUNTRY_ID
  FROM LOCATIONS;
  

-- 162. (08-21 과제)지역이 없는 모든 부서의 정보를 조회한다. 0건
SELECT DEPARTMENT_ID
	 , DEPARTMENT_NAME
	 , MANAGER_ID
	 , LOCATION_ID
  FROM DEPARTMENTS 
 WHERE LOCATION_ID IS NULL;

-- 163. 지역이 있는 모든 부서의 정보와 도시 정보를 조회한다.
-- 164. 모든 사원의 모든 정보와 부서명을 조회한다.
-- 165. 111번 사원의 모든 정보와 부서명을 조회한다.
-- 166. 115번의 사원의 모든 정보와 부서명, 직무명을 조회한다.
-- 167. 100번 사원의 모든 정보와 부서명, 직무명, 도시명을 조회한다.
-- 168. (08-21 과제)부서아이디별 사원의 평균월급을 조회한다. 결과 12건
SELECT DEPARTMENT_ID 
	 , AVG(SALARY)
  FROM EMPLOYEES 
 GROUP BY DEPARTMENT_ID;

-- 169. (08-21 과제)직무아이디별 사원의 최고월급을 조회한다. 결과 19건
SELECT JOB_ID 
	 , MAX(SALARY)
  FROM EMPLOYEES 
 GROUP BY JOB_ID;

-- 170. 부서명별 사원의 수를 조회한다.
-- 171. 직무명별 사원의 평균월급을 조회한다.
-- 172. 부서명, 직무명별 사원의 수와 평균월급을 조회한다.
-- 173. (08-21 과제)커미션을 안받는 사원의 모든 정보를 조회한다. 결과 72건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES
 WHERE COMMISSION_PCT IS NULL;

-- 174. 커미션을 받는 사원의 부서아이디를 중복없이 조회한다.
-- 175. 커미션을 받는 사원의 직무아이디를 중복없이 조회한다.
-- 176. 사원이 있는 부서의 지역아이디를 조회한다.
-- 177. 사원이 없는 부서의 부서명을 조회한다.
-- 178. 지역별 부서의 수를 조회한다. (부서가 없으면 부서의 수는 0으로 조회한다.)
-- 179. 지역별 사원의 평균월급을 조회한다. (사원이 없으면 평균월급은 0으로 조회한다.)
-- 180. (08-21 과제)Seattle의 부서 아이디를 조회한다. -> 21건
SELECT DEPARTMENT_ID 
  FROM DEPARTMENTS
 WHERE LOCATION_ID = (SELECT LOCATION_ID
 						FROM LOCATIONS
 					   WHERE CITY = 'Seattle')
 ;

-- 181. Seattle에서 근무중인 사원의 모든 직무명을 중복없이 조회한다.
-- 182. 사원이 한명도 없는 도시를 조회한다.
-- 183. 사원이 한명이라도 있는 도시를 조회한다.
-- 184. (08-21 과제)모든 사원의 정보를 월급으로 오름차순 정렬하여 조회한다. 결과 107건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES
 ORDER BY SALARY ASC;

-- 185. 부서명별 평균월급을 부서명으로 내림차순 정렬하여 조회한다.
-- 186. 부서명별 최고월급을 최고월급으로 오름차순 정렬하여 조회한다.
-- 187. (08-21 과제)부서명이 가장 긴 부서에서 근무중인 사원의 모든 정보를 조회한다. 결과 0건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES
 WHERE DEPARTMENT_ID =  (SELECT DEPARTMENT_ID 
 						   FROM DEPARTMENTS
 						  WHERE LENGTH(DEPARTMENT_NAME) = ( SELECT MAX(LENGTH(DEPARTMENT_NAME))
 						  							 		  FROM DEPARTMENTS
 						 									)
 						 );
 
 
 					
 						   

-- 188. 도시명 별 사원의 수를 도시명으로 오름차순 정렬하여 조회한다.
-- 189. 모든 사원의 사원번호, 이름, 성, 월급, 인센티브를 포함한 월급 정보를 조회한다.
-- 190. (08-21 과제)매년 10%의 상여금을 받는다고 했을 때, 사원별로 현재까지 받은 상여금의 합과 사원번호, 월급을 조회한다. 결과 107건
SELECT 
	 -- TO_CHAR(SYSDATE, 'YYYY') - TO_CHAR(HIRE_DATE, 'YYYY') AS 몇년
   	  (SALARY/10) * (TO_CHAR(SYSDATE, 'YYYY') - TO_CHAR(HIRE_DATE, 'YYYY')) AS 상여금의합
	 , eMPLOYEE_ID
	 , SALARY 
  FROM EMPLOYEES 

-- 191. (08-21 과제)직무가 변경되었던 사원들의 모든 정보를 조회한다. 결과 7건
SELECT EMPLOYEE_ID
	 , FIRST_NAME
	 , LAST_NAME
	 , EMAIL
	 , PHONE_NUMBER
	 , HIRE_DATE
	 , JOB_ID
	 , SALARY
	 , COMMISSION_PCT
	 , MANAGER_ID
	 , DEPARTMENT_ID 
	 , MANAGER_ID 
  FROM EMPLOYEES
 WHERE EMPLOYEE_ID IN (SELECT EMPLOYEE_ID 
 						 FROM JOB_HISTORY
 						WHERE JOB_ID IS NOT NULL)

-- 192. 모든 사원들의 현재 직무명과 과거의 직무명을 조회한다. 만약 직무가 한번도 변경되지 않았다면, 과거의 직무명은 '없음' 으로 조회한다.
-- 193. 직무가 변경될 때마다 월급이 15% 감소한다고 했을 때, 직무가 변경된 사원들의 감소된 월급을 조회한다.
-- 194. (08-21 과제)2003년에 입사한 사원은 몇 명인지 조회한다. 결과 1건(6명)
SELECT COUNT(*)
  FROM EMPLOYEES
 WHERE TO_CHAR(HIRE_DATE,'YYYY') =2003;

-- 195. 2002년부터 2006년까지 입사한 사원은 몇명인지 연도별로 조회한다.
-- 196. 113번 사원의 상사의 모든 정보를 조회한다.
-- 197. 100번 사원의 모든 부하직원을 계층조회한다.
-- 198. 113번 사원의 모든 상사를 계증조회한다.
-- 199. IT 부서장의 모든 부하직원을 계층조회한다.
-- 200. 모든 부서의 부서장들의 부하직원을 계층조회한다.