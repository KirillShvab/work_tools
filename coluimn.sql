-- 0 
SELECT * FROM reports."1332_267_source_reports_description" srd 
WHERE srd.report_id IN (384)

-- 1.1 проверка наименование схожее с alias или field 
SELECT *
FROM meta_report.new_field nf 
WHERE LOWER(nf.alias) LIKE '%источник%'

-- 1.2 вставка данных, если они не существуют
--INSERT INTO meta_report.new_field ("alias", field, field_type)
--VALUES ('Сгруппированный источник трафика','traffic_source_group','str')

-- 2 получение id нового/найденного field
SELECT *
FROM meta_report.new_field nf 
WHERE LOWER(nf.alias) LIKE '%источник%'
-- мы нашли 861

-- 3.1 проверка существует ли наименование 
SELECT *
FROM meta_report.new_source_field nsf 
WHERE nsf.field = 'traffic_source_group'
AND nsf.field_result_id   = 861 -- AND nsf.field  = 'traffic_source_group'

-- 3.2 если не существует вставка данных для связки new_filed и new_source_field
INSERT INTO meta_report.new_source_field (field_result_id, "alias", field, field_type)
VALUES (861, 'Сгруппированный источник трафика', 'traffic_source_group','str')

-- 3.3 проверка существует ли наименование 
SELECT *
FROM meta_report.new_source_field nsf 
WHERE nsf.field = 'traffic_source_group'
AND nsf.field_result_id   = 861 -- AND nsf.field  = 'traffic_source_group'
-- 4660	861	Сгруппированный источник трафика	traffic_source_group	str

-- 4 
SELECT *
FROM meta_report.new_reports nr 
WHERE nr.source_id IN (384)
-- получаем инфу id, source_id, report_name
-- 156	384	0_384

-- 5 добавление связки на new_source_field_distribution_report
SELECT *
FROM meta_report.new_source_field_distribution_report 
WHERE report_id = 156 AND field_id = 4660

INSERT INTO meta_report.new_source_field_distribution_report (field_id, report_id)
VALUES (4660, 156)