-- 데이터 수정/삭제 복습: UPDATE나 DELETE를 더 안전하게 쓰는 법

-- 1. 조회 먼저하기
SELECT * FROM books WHERE book_id = 3;
-- 2. 삭제하기
DELETE FROM books WHERE book_id = 3;

-- SQLDEVELOPER의 장점 데이터를 건드려도 확정하기 전까지는 되돌릴수있음
/*
    COMMIT: 확정
    ROLLBACK: 다시 되돌리기
    
    꿀팁: SQL Developer에서 데이터를 지웠는데 이상하면 ROLLBACK 버튼을 누르면 됨
*/

-- 서브쿼리를 이용한 안전한 수정
-- 다른 테이블의 정보를 참고해서 수정할 때는 이름보다는 고유한 ID(PK)를 사용하는게좋다

-- 예시 : 프랑스 작가의 책들만 할인중으로 표시해라
UPDATE books
SET title = '[할인]' || title
WHERE writer_id IN (
    SELECT writer_id
    FROM authors
    WHERE country = '프랑스'
);

desc books;

-- 4.실무자들의 진짜 안전 비법
/*
현업에서는 데이터를 진짜로 지우는 대신 상태값을 바꾸는 방식을 많이 씀. 이걸 소프트 델리트(SOFT DELETE)라함
직접 삭제: DELETE FROM books WHERE ... (데이터가 물리적으로 사라짐)
상태 변경: UPDATE books SET status = 'DELETED' WHERE ... (데이터는 남겨두고 안보이게만 함)

이유는 나중에 실수로 지웠을때 UPDATE status = 'NORMAL'로 금방 복구할 수 있기 때문임
*/