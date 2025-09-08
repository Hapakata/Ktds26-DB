INSERT INTO MV
 (MV_ID
, PSTR
, TTL
, LMT_AGE
, OPN_DT
, RNNG_TM
, KWRD
, SNPSS
, ORGNL_TTL
, OPN_STTS
, ORGNL_LNGG
, PRDCT_FEE
, PRFT)
VALUES
(
'1061474-superman'
,'https://media.themoviedb.org/t/p/w300_and_h450_bestv2/kCXGCEsDqjzWJVDyHgBUg0AMetT.jpg'
,'슈퍼맨'
,12	
,TO_DATE('2025.07.09', 'YYYY-MM-DD')
,150
,'지금 시작된다'
,'슈퍼맨은 오늘도 세계 곳곳의….'
,'Superman'
,'O'
,'영어'	
,22500000000 	
,605303910 

)

INSERT INTO MV
 (MV_ID
, PSTR
, TTL
, LMT_AGE
, OPN_DT
, RNNG_TM
, KWRD
, SNPSS
, ORGNL_TTL
, OPN_STTS
, ORGNL_LNGG
, PRDCT_FEE
, PRFT)
VALUES
( '16869-inglourious-basterds'
, 'https://media.themoviedb.org/t/p/w300_and_h450_bestv2/rl8DDqnafx5kRnw50uwlLGzr7Qt.jpg'
, '바스터즈: 거친 녀석들'
, 18
, TO_DATE('2009-10-28', 'YYYY-MM-DD')
, 152
, '가장 쿨한 녀석들의 통쾌한 복수'
, '2차 세계 대전, 나치의 잔인하고 폭력적인 …'
, 'Inglourious Basterds'
, 'O'
, '영어'
, 70000000
, 321457747)


--(
--	'911430-f1'	
--	, 'https://media.themoviedb.org/t/p/w300_and_h450_bestv2/idhIZtest5NCeuFVAAgeOKqQiDP.jpg'	
--	, 'F1더무비'	
--	, 12	
--	, TO_DATE('2025.6.25', 'YYYY-MM-DD')
--	, 140 	
--	, '최고가 되지 못한 전설 VS최고가 되고싶은 루키	'
--	, '한때 주목받는 유망주였지만 끔찍한 사고로….	'
--	, 'F1	'
--	, 'O'
--	, '영어'	
--	, 25000000000 	
--	, 604934520 
--);

--( '755898-war-of-the-worlds'
--, 'w300_and_h450_bestv2/yvirUYrva23IudARHn3mMGVxWqM.jpg'
--, '우주전쟁'
--, 13
--, TO_DATE('2025-7-30', 'YYYY-MM-DD')
--, 145
--, 'Your data is deadly.'
--, '전설적인 동명소설을 새롭게 재해석한….'
--, 'War of the Worlds'
--, 'O'
--, '영어'
--, null
--, null);





;;

;

SELECT
    MV_ID
  , PSTR
  , TTL
  , LMT_AGE
  , TO_CHAR(OPN_DT, 'YYYY-MM-DD') AS OPN_DT
  , RNNG_TM
  , KWRD
  , SNPSS
  , ORGNL_TTL
  , CASE OPN_STTS
        WHEN 'O' THEN '개봉중'
        ELSE '개봉예정'
    END AS OPN_STTS_NM   
  , OPN_STTS             
  , ORGNL_LNGG
  , PRDCT_FEE
  , PRFT
FROM MV
WHERE MV_ID = '755898-war-of-the-worlds';


SELECT G.GNR_ID
	 , G.GNR_NM
  FROM GNR G
 INNER JOIN MV_GNR MG
	ON G.GNR_ID = MG.GNR_ID
 WHERE MG.MV_ID = '755898-war-of-the-worlds';

SELECT MKNG_ID
	 , MV_ID
	 , STFF_ID
	 , STFF_RL
	 , STFF_PRT
  FROM MKNG
 WHERE MV_ID = '755898-war-of-the-worlds';


SELECT CST_ID
	 , ACTR_RL_NL 
	 , MV_ID 
	 , ACTR_ID 
  FROM CST 
 WHERE MV_ID = '755898-war-of-the-worlds';

SELECT ACTR_ID 
	 , ACTR_PHT
	 , ACTR_NM
  FROM ACTR 
 WHERE ACTR_ID = '9778-ice-cube';
