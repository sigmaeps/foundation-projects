CREATE VIEW project_view AS
SELECT
    p.id,
    p.name,
    s.name   AS subject,
    p.description,
    d.name   AS dataset,
    d.source AS dataset_source,
    p.est_min
FROM projects p
LEFT JOIN subjects s ON p.subject_id = s.id
LEFT JOIN datasets d ON p.dataset_id = d.id;
