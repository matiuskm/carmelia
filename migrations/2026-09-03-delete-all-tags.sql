-- Removes ALL post_tag terms sitewide -- this was checked against the
-- karmel DB: 28,761 tags, almost all of them garbage split from
-- Joomla-imported article body/meta-keyword text (sentence fragments,
-- not real curated tags), e.g. "muak untuk hidup.Apa yang dewasa ini
-- dirumuskan secara dramatis oleh para filsuf eksistensialis".
--
-- Only touches taxonomy = 'post_tag'. Categories, nav menus, and any
-- other taxonomy (e.g. lokasi_retret) are untouched -- verified in a
-- dry run against a cloned copy of these 3 tables before this was
-- handed over.
--
-- Not reversible without a DB backup -- take one first if unsure.

DELETE tr FROM `cse_term_relationships` tr
JOIN `cse_term_taxonomy` tt ON tt.term_taxonomy_id = tr.term_taxonomy_id
WHERE tt.taxonomy = 'post_tag';

DELETE tt FROM `cse_term_taxonomy` tt
WHERE tt.taxonomy = 'post_tag';

-- Cleans up now-orphaned rows in the shared terms table (wp_terms holds
-- every taxonomy's terms together; only removes rows no taxonomy uses anymore).
DELETE t FROM `cse_terms` t
LEFT JOIN `cse_term_taxonomy` tt ON tt.term_id = t.term_id
WHERE tt.term_id IS NULL;
