/* =====================================================================
   NHS Referral to Treatment (RTT) Waiting Times Analysis — March 2026
   Source data : NHS England RTT Waiting Times statistics, March 2026
                 (full extract, ~183,000 rows, one row per provider /
                 commissioner / specialty combination)
   Tool used   : DB Browser for SQLite
   ===================================================================== */


/* ---------------------------------------------------------------------
   QUERY 1 — Top 10 specialties by total patients waiting
   Purpose: Identify which specialties have the largest waiting lists
            across England.
   --------------------------------------------------------------------- */
SELECT
    [Treatment Function Name],
    SUM([Total All]) AS Total_Patients
FROM [20260331-RTT-March-2026-full-extract_2]
WHERE [Treatment Function Name] != 'Total'
GROUP BY [Treatment Function Name]
ORDER BY Total_Patients DESC
LIMIT 10;

-- Result: Trauma & Orthopaedics highest, at 1,432,912 patients waiting


/* ---------------------------------------------------------------------
   QUERY 2 — Top 10 trusts by 52+ week waiters
   Purpose: Identify which NHS trusts are breaching the 52-week RTT
            target most severely. Waiting-time data is banded into
            weekly columns (e.g. "Gt 52 To 53 Weeks"), so every band
            from 52 weeks up to 104+ weeks is summed per trust.
   --------------------------------------------------------------------- */
SELECT
    [Provider Org Name],
    SUM(
        [Gt 52 To 53 Weeks SUM 1]  + [Gt 53 To 54 Weeks SUM 1]  +
        [Gt 54 To 55 Weeks SUM 1]  + [Gt 55 To 56 Weeks SUM 1]  +
        [Gt 56 To 57 Weeks SUM 1]  + [Gt 57 To 58 Weeks SUM 1]  +
        [Gt 58 To 59 Weeks SUM 1]  + [Gt 59 To 60 Weeks SUM 1]  +
        [Gt 60 To 61 Weeks SUM 1]  + [Gt 61 To 62 Weeks SUM 1]  +
        [Gt 62 To 63 Weeks SUM 1]  + [Gt 63 To 64 Weeks SUM 1]  +
        [Gt 64 To 65 Weeks SUM 1]  + [Gt 65 To 66 Weeks SUM 1]  +
        [Gt 66 To 67 Weeks SUM 1]  + [Gt 67 To 68 Weeks SUM 1]  +
        [Gt 68 To 69 Weeks SUM 1]  + [Gt 69 To 70 Weeks SUM 1]  +
        [Gt 70 To 71 Weeks SUM 1]  + [Gt 71 To 72 Weeks SUM 1]  +
        [Gt 72 To 73 Weeks SUM 1]  + [Gt 73 To 74 Weeks SUM 1]  +
        [Gt 74 To 75 Weeks SUM 1]  + [Gt 75 To 76 Weeks SUM 1]  +
        [Gt 76 To 77 Weeks SUM 1]  + [Gt 77 To 78 Weeks SUM 1]  +
        [Gt 78 To 79 Weeks SUM 1]  + [Gt 79 To 80 Weeks SUM 1]  +
        [Gt 80 To 81 Weeks SUM 1]  + [Gt 81 To 82 Weeks SUM 1]  +
        [Gt 82 To 83 Weeks SUM 1]  + [Gt 83 To 84 Weeks SUM 1]  +
        [Gt 84 To 85 Weeks SUM 1]  + [Gt 85 To 86 Weeks SUM 1]  +
        [Gt 86 To 87 Weeks SUM 1]  + [Gt 87 To 88 Weeks SUM 1]  +
        [Gt 88 To 89 Weeks SUM 1]  + [Gt 89 To 90 Weeks SUM 1]  +
        [Gt 90 To 91 Weeks SUM 1]  + [Gt 91 To 92 Weeks SUM 1]  +
        [Gt 92 To 93 Weeks SUM 1]  + [Gt 93 To 94 Weeks SUM 1]  +
        [Gt 94 To 95 Weeks SUM 1]  + [Gt 95 To 96 Weeks SUM 1]  +
        [Gt 96 To 97 Weeks SUM 1]  + [Gt 97 To 98 Weeks SUM 1]  +
        [Gt 98 To 99 Weeks SUM 1]  + [Gt 99 To 100 Weeks SUM 1] +
        [Gt 100 To 101 Weeks SUM 1] + [Gt 101 To 102 Weeks SUM 1] +
        [Gt 102 To 103 Weeks SUM 1] + [Gt 103 To 104 Weeks SUM 1] +
        [Gt 104 Weeks SUM 1]
    ) AS Waiters_Over_52_Weeks
FROM [20260331-RTT-March-2026-full-extract_2]
WHERE [Provider Org Name] != 'Total'
GROUP BY [Provider Org Name]
ORDER BY Waiters_Over_52_Weeks DESC
LIMIT 10;

-- Result: Mid and South Essex NHS Foundation Trust highest, at 40,316
-- 52+ week waiters — more than double the next-highest trust
-- (Northern Care Alliance, 16,964)


/* ---------------------------------------------------------------------
   QUERY 3 — Which specialties drive the 52+ week breaches at
              Mid and South Essex NHS Foundation Trust?
   Purpose: Drill into the worst-performing trust identified in Query 2
            to find where the long-waiter problem is concentrated.
   --------------------------------------------------------------------- */
SELECT
    [Treatment Function Name],
    SUM(
        [Gt 52 To 53 Weeks SUM 1] + [Gt 53 To 54 Weeks SUM 1] +
        [Gt 54 To 55 Weeks SUM 1] + [Gt 55 To 56 Weeks SUM 1] +
        [Gt 56 To 57 Weeks SUM 1] + [Gt 57 To 58 Weeks SUM 1] +
        [Gt 58 To 59 Weeks SUM 1] + [Gt 59 To 60 Weeks SUM 1] +
        [Gt 60 To 61 Weeks SUM 1] + [Gt 61 To 62 Weeks SUM 1] +
        [Gt 62 To 63 Weeks SUM 1] + [Gt 63 To 64 Weeks SUM 1] +
        [Gt 64 To 65 Weeks SUM 1] + [Gt 65 To 66 Weeks SUM 1] +
        [Gt 66 To 67 Weeks SUM 1] + [Gt 67 To 68 Weeks SUM 1] +
        [Gt 68 To 69 Weeks SUM 1] + [Gt 69 To 70 Weeks SUM 1] +
        [Gt 70 To 71 Weeks SUM 1] + [Gt 71 To 72 Weeks SUM 1] +
        [Gt 72 To 73 Weeks SUM 1] + [Gt 73 To 74 Weeks SUM 1] +
        [Gt 74 To 75 Weeks SUM 1] + [Gt 75 To 76 Weeks SUM 1] +
        [Gt 76 To 77 Weeks SUM 1] + [Gt 77 To 78 Weeks SUM 1] +
        [Gt 78 To 79 Weeks SUM 1] + [Gt 79 To 80 Weeks SUM 1] +
        [Gt 80 To 81 Weeks SUM 1] + [Gt 81 To 82 Weeks SUM 1] +
        [Gt 82 To 83 Weeks SUM 1] + [Gt 83 To 84 Weeks SUM 1] +
        [Gt 84 To 85 Weeks SUM 1] + [Gt 85 To 86 Weeks SUM 1] +
        [Gt 86 To 87 Weeks SUM 1] + [Gt 87 To 88 Weeks SUM 1] +
        [Gt 88 To 89 Weeks SUM 1] + [Gt 89 To 90 Weeks SUM 1] +
        [Gt 90 To 91 Weeks SUM 1] + [Gt 91 To 92 Weeks SUM 1] +
        [Gt 92 To 93 Weeks SUM 1] + [Gt 93 To 94 Weeks SUM 1] +
        [Gt 94 To 95 Weeks SUM 1] + [Gt 95 To 96 Weeks SUM 1] +
        [Gt 96 To 97 Weeks SUM 1] + [Gt 97 To 98 Weeks SUM 1] +
        [Gt 98 To 99 Weeks SUM 1] + [Gt 99 To 100 Weeks SUM 1] +
        [Gt 100 To 101 Weeks SUM 1] + [Gt 101 To 102 Weeks SUM 1] +
        [Gt 102 To 103 Weeks SUM 1] + [Gt 103 To 104 Weeks SUM 1] +
        [Gt 104 Weeks SUM 1]
    ) AS Waiters_Over_52_Weeks
FROM [20260331-RTT-March-2026-full-extract_2]
WHERE [Provider Org Name] = 'MID AND SOUTH ESSEX NHS FOUNDATION TRUST'
  AND [Treatment Function Name] != 'Total'
GROUP BY [Treatment Function Name]
ORDER BY Waiters_Over_52_Weeks DESC
LIMIT 10;

-- Result: Trauma & Orthopaedic (4,514), Ear Nose & Throat (3,009) and
-- Oral Surgery (1,859) are the top three specialties driving long
-- waits at Mid and South Essex NHS FT.
