-- 0002: retenção "por dias" passa a no máximo 15 dias (antes o padrão era 30). Outras políticas não mudam.
-- Roda uma vez só: um valor maior escolhido depois no painel é respeitado.
UPDATE settings SET value = json_set(value, '$.retentionDays', 15)
WHERE key = 'app' AND json_extract(value, '$.retentionMode') = 'days' AND json_extract(value, '$.retentionDays') > 15;
