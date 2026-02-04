-- CREATE 테이블 만들기
CREATE TABLE my_friends (
    friend_id NUMBER,
    name VARCHAR2(50),
    phone VARCHAR2(20),
    birth_date DATE
);

-- INSERT 데이터 넣기
INSERT INTO my_friends (friend_id, name, phone, birth_date)
VALUES (1, '홍길동', '010-1234-5678', '1995-05-10');

-- SELECT 조회하기
SELECT * FROM my_friends;

-- COMMIT 저장 확정
commit;

-- WHERE 필터링하기
SELECT * FROM my_friends
WHERE name = '홍길동' OR name = '이순신';

-- ORDER BY 정렬하기
SELECT * FROM my_friends
ORDER BY birth_date ASC;

-- 집계함수 & GROUP BY - 통계 내기
SELECT COUNT(*)
FROM my_friends;

-- JOIN 흩어진 데이터 합치기

/*
PK(기본키) : 각 테이블에서 데이터를 식별하는 유일한 열쇠
FK(외래키) : 다른 테이블의 기본키를 참조하는 컬럼 이걸로 두 테이블을 연결함
INNER JOIN : 양쪽 테이블에 모두 데이터가 있는 경우만 합쳐서 보여줌 가장 많이 쓴다
*/

SELECT f.name, c.city_name
FROM my_friends f
INNER JOIN city_info c ON f.city_id = c.city_id;

-- UPDATE 데이터 수정하기
/*
UPDATE [테이블명] SET: 어떤 컬럼을 바꿀지 정함
WHERE : WHERE을 안쓰면 테이블에 있는 모든 사람의 전화번호가 똑같이 바뀌어버리는 참사가 일어남
*/
UPDATE my_friends
SET phone = '010-9999-8888'
WHERE name = '홍길동';

-- DELETE 데이터 삭제하기
/*
DELETE FROM : 데이터를 지우겠다는 뜻
WHERE : 수정할 때와 마찬가지로 조건을 안주면 모든 데이터가 증발함
*/
DELETE FROM my_friends
WHERE friend_id =1;

CREATE TABLE books(
book_id number,
title VARCHAR2(50),
writer_id VARCHAR2(100)
);

CREATE TABLE authors(
writer_id VARCHAR2(100),
writer_name VARCHAR2(50),
country VARCHAR2(100)
);

INSERT INTO books (book_id, title, writer_id)
VALUES (1, '고양이' , '베르나르 베르베르');

INSERT INTO books (book_id, title, writer_id)
VALUES (2, '구의 증명' , '최진영');

INSERT INTO books (book_id, title, writer_id)
VALUES (3, '당신 거기 있어줄래요?', '기욤뮈소');

commit;

INSERT INTO authors (writer_id, writer_name, country)
VALUES ('기욤뮈소', '엥' ,'프랑스');

INSERT INTO authors (writer_id, writer_name, country)
VALUES ('최진영', '엥' ,'대한민국');

INSERT INTO authors (writer_id, writer_name, country)
VALUES ('베르나르 베르베르', '엥' ,'프랑스');

SELECT b.writer_id, a.country
FROM books b
INNER JOIN authors a ON b.writer_id = a.writer_id;

-- 컬럼 별칭 = "출력되는 이름 바꾸기"
-- 키워드는 : AS
-- 사용법 : 컬럼명 AS "보여줄 이름"

SELECT b.title AS "책 제목", a.country AS "국가"
FROM books b
INNER JOIN authors a ON b.writer_id = a.writer_id;

-- DISTINCT (중복제거) -"한번씩 보여주기"
-- 데이터를 뽑았는데 똑같은 결과가 여러번 나올 때 쓰는 거

SELECT DISTINCT country FROM authors;

-- 집계 심화 (GROUP BY & HAVING)
-- 키워드 HAVING (그룹화된 결과에 조건을 걸때 씀 WHERE랑 다르다)

SELECT country, COUNT(*)
FROM authors
GROUP BY country
HAVING COUNT(*) >=2;
