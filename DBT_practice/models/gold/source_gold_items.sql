with deduplicated_items as (
    SELECT 
        *,
        ROW_NUMBER() OVER (PARTITION BY id ORDER BY updateDate DESC) as deduplicated_id
    FROM
        {{ source('source', 'items') }}
)
SELECT 
    id,
    name,
    category,
    updateDate
FROM 
    deduplicated_items 
WHERE
    deduplicated_id = 1
