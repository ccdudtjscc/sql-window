-- 요금제별 «고객 한 명이 2025년에 평균 몇 번 문의했나» (문의 없는 고객 포함)
WITH t AS (                                   -- 문의를 고객별로 먼저 집계 (팬아웃 방지)
  SELECT customer_id, COUNT(*) AS 문의수
  FROM support_tickets
  GROUP BY customer_id
)
SELECT c.plan_type AS 요금제,
       COUNT(*) AS 고객,
       SUM(COALESCE(t.문의수, 0)) AS 문의,
       ROUND(AVG(COALESCE(t.문의수, 0)), 2) AS 고객당_문의  -- COALESCE 를 빼면 «문의한 고객»의 평균이 된다
FROM customers c
LEFT JOIN t USING (customer_id)
GROUP BY c.plan_type
ORDER BY 고객당_문의 DESC;
