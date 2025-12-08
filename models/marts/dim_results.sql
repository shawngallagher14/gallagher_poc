SELECT 
  COUNT(*) as record_count
FROM {{ ref('stg_source_data') }}
