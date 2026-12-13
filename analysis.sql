SELECT 
    stay,                                    -- Length of stay in Japan (in years)
    COUNT(*) AS count_int,                   -- Total number of international students per stay duration
    ROUND(AVG(todep), 2) AS average_phq,     -- Mean depression score (PHQ-9 test), rounded to 2 decimals
    ROUND(AVG(tosc), 2) AS average_scs,      -- Mean social connectedness score (SCS test), rounded to 2 decimals
    ROUND(AVG(toas), 2) AS average_as        -- Mean acculturative stress score (ASISS test), rounded to 2 decimals
FROM students 
WHERE inter_dom = 'Inter'                    -- Filter strictly to international students (excludes domestic & NULL rows)
GROUP BY stay                                -- Aggregate metrics by each distinct length of stay
ORDER BY stay DESC;                          -- Sort results from longest stay (10 years) to shortest (1 year)