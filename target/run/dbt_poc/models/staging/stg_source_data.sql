
  
  
  create or replace view `delfi_poc`.`default`.`stg_source_data`
  
  as (
    SELECT 
sequenced_sample_id,
control_type,
CASE 
WHEN sample_class = 'LDT' AND control_type = 'PositiveControl' THEN 'control'
WHEN sample_class = 'LDT' AND control_type = 'NegativeControl' THEN 'control'
WHEN sample_class = 'LDT' AND control_type = 'NTC' THEN 'control'
ELSE sample_class 
END AS derived_sample_class,
batch_id, 
lane_number,
spikein_lot_number,
i7_adapter,
i5_adapter,
flowcell_id,
control_lot_number,
sample_id,
specimen_id,
`Biological sex` as biological_sex,
sample_class,
patient_age,
patient_date_of_birth,
specimen_collection_date,
assay_version,
CURRENT_TIMESTAMP() AS loaded_at
FROM delfi_poc.default.pipeline_sample_sheet_di
  )
