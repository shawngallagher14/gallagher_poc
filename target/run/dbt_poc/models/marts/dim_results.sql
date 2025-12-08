
  
    
        create or replace table `delfi_poc`.`default`.`dim_results`
      
      
    using delta
  
      
      
      
      
      
      
      
      as
      SELECT 
  COUNT(*) as record_count
FROM `delfi_poc`.`default`.`stg_source_data`
  