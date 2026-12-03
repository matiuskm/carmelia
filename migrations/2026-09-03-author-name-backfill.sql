-- Backfill _carmelia_author_name postmeta for posts imported from Joomla
-- (k5444188_carmelia17.j17_content, field created_by_alias), matched to
-- karmel.cse_posts by title.
--
-- Scoped to Joomla categories: Kesaksian (10), Tanya Jawab Iman (12),
-- Spiritualitas (13), Tulisan Rm. Yohanes Indrakusuma CSE (14), Karismatik (16).
--
-- Generated 353 statements. Matching logic (in order):
--   1. Unique title match between cse_posts and j17_content (within the
--      5 categories above).
--   2. Title matched multiple j17_content rows -> narrowed by matching
--      DATE(post_date) = DATE(created).
--   3. Still multiple candidates -> narrowed to Joomla rows with state = 1
--      (published), and only kept if all remaining candidates share the
--      exact same created_by_alias value.
-- Excluded entirely: rows with empty created_by_alias. 0 posts remained
-- ambiguous after all of the above.
--
-- IDEMPOTENT: each statement is INSERT ... SELECT ... WHERE NOT EXISTS,
-- so a post that already has a _carmelia_author_name value (set manually,
-- or from a previous run of this script) is skipped automatically --
-- safe to run this file more than once, no duplicate postmeta rows.

INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 18, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 18 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 30, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 30 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 33, '_carmelia_author_name', 'Rm. Ferry Hartono Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 33 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 41, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 41 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 45, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 45 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 48, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 48 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 50, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 50 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 59, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 59 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 61, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 61 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 64, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 64 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 70, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 70 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 77, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 77 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 119, '_carmelia_author_name', 'Rafael Suryadi Salim'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 119 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 120, '_carmelia_author_name', 'Heribertus'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 120 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 121, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 121 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 122, '_carmelia_author_name', 'Georgia Laurensia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 122 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 123, '_carmelia_author_name', 'Anna Maria Lena'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 123 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 124, '_carmelia_author_name', 'Tessa'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 124 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 125, '_carmelia_author_name', 'Sri P'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 125 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 126, '_carmelia_author_name', 'Eleine M.T. Magdalena'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 126 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 127, '_carmelia_author_name', 'Yenni'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 127 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 128, '_carmelia_author_name', 'Angelus CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 128 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 130, '_carmelia_author_name', 'Seorang dari Jakarta'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 130 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 131, '_carmelia_author_name', 'Ritha'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 131 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 132, '_carmelia_author_name', 'Frederikus Torok'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 132 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 133, '_carmelia_author_name', 'Octavianus Indra Kurniawan dan Theresia Nurcahyani'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 133 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 134, '_carmelia_author_name', 'Irene Maria Elizabeth Hamzaruddin de Saire'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 134 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 135, '_carmelia_author_name', 'Stefanus'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 135 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 136, '_carmelia_author_name', 'Novita Patricia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 136 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 137, '_carmelia_author_name', 'Sr. M. Veronica Murphy'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 137 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 138, '_carmelia_author_name', 'Grace Silvanna Wiradjaja'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 138 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 139, '_carmelia_author_name', 'Fransisca Jessica Leonardi'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 139 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 140, '_carmelia_author_name', 'Sr. Maria Rafaella P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 140 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 141, '_carmelia_author_name', 'Rm. Laurens Sopang Pr'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 141 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 142, '_carmelia_author_name', 'Mariana '
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 142 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 143, '_carmelia_author_name', 'Linda AB'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 143 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 144, '_carmelia_author_name', 'Lidwina Maria'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 144 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 145, '_carmelia_author_name', 'Robertus Runtu'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 145 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 146, '_carmelia_author_name', 'Laura Djatnica'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 146 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 147, '_carmelia_author_name', 'Rm. Jhon Oki Pr'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 147 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 148, '_carmelia_author_name', 'Sr. Maria Yoanita P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 148 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 149, '_carmelia_author_name', 'Sr. Maria Gertrudis P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 149 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 150, '_carmelia_author_name', 'Florentinus Budi Setiawan'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 150 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 151, '_carmelia_author_name', 'Yohanes E.'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 151 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 152, '_carmelia_author_name', 'Luisia Miranda'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 152 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 153, '_carmelia_author_name', 'Pasutri Fajar & Yayuk'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 153 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 154, '_carmelia_author_name', 'Bernadhet W'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 154 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 155, '_carmelia_author_name', 'Hendra Witanto Wisal'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 155 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 156, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 156 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 157, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 157 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 158, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 158 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 159, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 159 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 160, '_carmelia_author_name', 'Rm. Blasius Hermin Pr'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 160 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 161, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 161 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 162, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 162 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 163, '_carmelia_author_name', 'Rm. Ath. Ari Pawarto O.Carm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 163 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 164, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 164 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 165, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 165 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 166, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 166 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 167, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 167 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 168, '_carmelia_author_name', 'Rm. Valentinus Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 168 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 169, '_carmelia_author_name', 'Dionysius, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 169 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 170, '_carmelia_author_name', 'Rm. Athanasius Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 170 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 171, '_carmelia_author_name', 'Rm. Vincentius Elia, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 171 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 172, '_carmelia_author_name', 'Rm. Sergius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 172 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 173, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 173 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 174, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 174 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 175, '_carmelia_author_name', 'Rm. Ferry Hartono Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 175 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 176, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 176 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 177, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 177 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 178, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 178 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 179, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 179 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 180, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 180 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 181, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 181 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 182, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 182 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 183, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 183 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 184, '_carmelia_author_name', 'Rm. Ferry Hartono Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 184 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 185, '_carmelia_author_name', 'Rm. Eugeneus de Jesu, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 185 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 186, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 186 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 187, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 187 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 188, '_carmelia_author_name', 'Sr. Maria Gertrudis, P.Karm dan Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 188 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 189, '_carmelia_author_name', 'Sr. Marietta, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 189 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 190, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 190 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 191, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 191 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 192, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 192 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 193, '_carmelia_author_name', 'Agus Syawal Yudhistira'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 193 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 194, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 194 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 195, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 195 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 196, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 196 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 197, '_carmelia_author_name', 'Rm. Albertus dari Trinitas, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 197 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 198, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 198 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 199, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 199 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 200, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 200 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 201, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 201 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 202, '_carmelia_author_name', 'Rm. Ferry Hartono Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 202 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 203, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 203 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 204, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 204 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 205, '_carmelia_author_name', 'S. Alfonsus de Liguori'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 205 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 206, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 206 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 207, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 207 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 208, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 208 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 209, '_carmelia_author_name', 'Sr. Maria Andrea, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 209 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 210, '_carmelia_author_name', 'Ferry Ariesandy'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 210 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 211, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 211 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 212, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 212 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 213, '_carmelia_author_name', 'Angelus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 213 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 214, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 214 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 215, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 215 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 216, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 216 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 217, '_carmelia_author_name', 'Sr. Jeanne, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 217 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 218, '_carmelia_author_name', 'Sr. Maria Alvaresta, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 218 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 219, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 219 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 220, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 220 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 221, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 221 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 222, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 222 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 223, '_carmelia_author_name', 'Sr. Maria Rafaella, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 223 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 224, '_carmelia_author_name', 'Angelus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 224 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 225, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 225 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 226, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 226 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 227, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 227 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 228, '_carmelia_author_name', 'Klimakus de Jesu, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 228 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 229, '_carmelia_author_name', 'Sr. Maria Yoanita P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 229 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 230, '_carmelia_author_name', 'Sr. Angelica Maria, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 230 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 231, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 231 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 232, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 232 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 233, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 233 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 234, '_carmelia_author_name', 'Sr. Maria Rafaella, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 234 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 235, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 235 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 236, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 236 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 237, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 237 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 238, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 238 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 239, '_carmelia_author_name', 'Sr. Maria Alphonsa, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 239 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 240, '_carmelia_author_name', 'Sr. Maria Rufina, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 240 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 241, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 241 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 242, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 242 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 243, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 243 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 244, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 244 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 245, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 245 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 246, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 246 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 247, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 247 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 248, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 248 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 249, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 249 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 250, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 250 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 251, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 251 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 252, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 252 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 253, '_carmelia_author_name', 'Sr. Maria Andrea, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 253 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 254, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 254 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 255, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 255 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 256, '_carmelia_author_name', 'Sr. Maria Rafaella, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 256 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 257, '_carmelia_author_name', 'Rm. Sergius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 257 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 258, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 258 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 259, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 259 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 260, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 260 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 261, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 261 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 262, '_carmelia_author_name', 'Angelus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 262 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 263, '_carmelia_author_name', 'Sr. Maria Rafaella, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 263 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 264, '_carmelia_author_name', 'Catherine M. Odell'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 264 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 265, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 265 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 266, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 266 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 267, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 267 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 268, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 268 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 269, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 269 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 270, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 270 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 271, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 271 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 272, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 272 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 273, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 273 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 274, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 274 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 275, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 275 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 276, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 276 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 277, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 277 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 278, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 278 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 279, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 279 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 280, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 280 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 281, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 281 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 282, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 282 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 283, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 283 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 284, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 284 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 285, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 285 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 286, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 286 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 287, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 287 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 288, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 288 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 289, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 289 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 290, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 290 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 291, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 291 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 292, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 292 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 293, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 293 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 294, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 294 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 295, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 295 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 296, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 296 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 297, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 297 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 298, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 298 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 299, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 299 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 300, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 300 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 301, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 301 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 302, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 302 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 303, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 303 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 304, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 304 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 327, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 327 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 336, '_carmelia_author_name', 'Sr. Maria Alvaresta P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 336 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 337, '_carmelia_author_name', 'Tim Carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 337 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 338, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 338 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 339, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 339 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 340, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 340 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 341, '_carmelia_author_name', 'Sr. Maria Skolastika P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 341 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 342, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 342 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 343, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 343 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 344, '_carmelia_author_name', 'Rm. Ferry Hartono Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 344 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 345, '_carmelia_author_name', 'Dionysius CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 345 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 346, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 346 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 347, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 347 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 348, '_carmelia_author_name', 'Dionysius CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 348 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 349, '_carmelia_author_name', 'Dionisius CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 349 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 350, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 350 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 351, '_carmelia_author_name', 'Sr. Maria Gertrudis P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 351 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 352, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 352 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 353, '_carmelia_author_name', 'Sr. Maria Gertrudis P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 353 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 354, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 354 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 355, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 355 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 356, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 356 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 357, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 357 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 358, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 358 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 359, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 359 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 360, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 360 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 361, '_carmelia_author_name', 'Sr. Maria Skolastika P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 361 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 362, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 362 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 363, '_carmelia_author_name', 'Fr. Serafim Maria,  & Sr. Maria Gertrudis'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 363 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 364, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 364 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 365, '_carmelia_author_name', 'Sr. Maria Andrea P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 365 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 366, '_carmelia_author_name', 'Sr. Maria Petra P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 366 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 367, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 367 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 368, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 368 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 369, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 369 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 370, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 370 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 371, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 371 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 372, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 372 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 373, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 373 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 374, '_carmelia_author_name', 'Sr. Maria Skolastika P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 374 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 375, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 375 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 376, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 376 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 454, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 454 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 457, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 457 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 458, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 458 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 459, '_carmelia_author_name', 'Grace Silvana Wirajaya'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 459 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 474, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 474 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 568, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 568 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 571, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 571 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 572, '_carmelia_author_name', 'Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 572 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 573, '_carmelia_author_name', 'Sr. Marietta, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 573 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 574, '_carmelia_author_name', 'Sr.  Maria Yoanita P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 574 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 595, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 595 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 601, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 601 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 612, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 612 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 625, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 625 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 647, '_carmelia_author_name', 'Paskalis Klaudius CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 647 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 674, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 674 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 694, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 694 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 695, '_carmelia_author_name', 'Marie Pascale Ducroucq'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 695 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 705, '_carmelia_author_name', 'Tim Carmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 705 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 713, '_carmelia_author_name', 'Sr. Marietta P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 713 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 734, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 734 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 750, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 750 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 757, '_carmelia_author_name', 'Francois Jamart'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 757 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 774, '_carmelia_author_name', 'Serafim Maria CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 774 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 788, '_carmelia_author_name', 'Sr. Dominique Savio P. Karm '
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 788 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 801, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 801 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 810, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 810 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 817, '_carmelia_author_name', 'Pere Liagre'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 817 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 833, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 833 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 851, '_carmelia_author_name', 'Sdr. Daniel Pane'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 851 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 870, '_carmelia_author_name', 'Serafim Maria CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 870 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 887, '_carmelia_author_name', 'Rm. Bosco da Cunha O.Carm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 887 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 897, '_carmelia_author_name', 'Francois Jamart'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 897 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 903, '_carmelia_author_name', 'Christopher A.B.'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 903 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 905, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 905 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 910, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 910 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 920, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 920 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 926, '_carmelia_author_name', 'Rm. Bosco da Cunha, O.Carm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 926 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 935, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE dan Rm. Elisa Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 935 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 948, '_carmelia_author_name', 'Sr. Maria Andrea, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 948 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 950, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 950 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 954, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 954 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 959, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 959 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 980, '_carmelia_author_name', 'Sdr. Ifan'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 980 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 990, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 990 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1005, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1005 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1007, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1007 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1030, '_carmelia_author_name', 'RD. Blasius Harmin'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1030 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1042, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1042 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1056, '_carmelia_author_name', 'Rm. Serafim Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1056 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1062, '_carmelia_author_name', 'Angelus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1062 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1065, '_carmelia_author_name', 'George T. Montague'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1065 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1101, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1101 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1125, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1125 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1134, '_carmelia_author_name', 'Rm. Valentinus Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1134 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1135, '_carmelia_author_name', 'Rm. Ferry Hartono Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1135 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1160, '_carmelia_author_name', 'Sdr. Jason Aliwarga'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1160 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1169, '_carmelia_author_name', 'Stanley Oktavianus'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1169 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1176, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1176 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1177, '_carmelia_author_name', 'Rm. Ferry Hartono  Georgius Paulus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1177 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1180, '_carmelia_author_name', 'Sdr. Christianus Widhi Wasesa'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1180 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1181, '_carmelia_author_name', 'Ibu M.T. Eleine Magdalena'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1181 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1216, '_carmelia_author_name', 'Teresia Heronica'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1216 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1236, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1236 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1323, '_carmelia_author_name', 'Rm. Athanasius Ari Pawarta O.Carm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1323 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1401, '_carmelia_author_name', 'Rosdiana'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1401 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1428, '_carmelia_author_name', 'Rm. Atanasius Ari Pawarto, O.Carm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1428 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1473, '_carmelia_author_name', 'Sr. Maria Rafaella, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1473 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1501, '_carmelia_author_name', 'Scott Hahn'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1501 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1509, '_carmelia_author_name', 'Rina'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1509 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1515, '_carmelia_author_name', 'Kevin de Sanctis, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1515 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1583, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1583 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1591, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1591 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1797, '_carmelia_author_name', 'Sr. Maria Vianney, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1797 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1867, '_carmelia_author_name', 'Rm. Valentinus Maria, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1867 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1946, '_carmelia_author_name', 'Sr. Maria Andrea, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1946 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 1968, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 1968 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2015, '_carmelia_author_name', 'Tim carmelia.net'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2015 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2062, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2062 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2063, '_carmelia_author_name', 'Fanny Suruadji'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2063 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2069, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2069 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2070, '_carmelia_author_name', 'Hans Kurniadhi'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2070 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2106, '_carmelia_author_name', 'Sr. Maria Aurelia, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2106 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2123, '_carmelia_author_name', 'Sr. Maria Andrea, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2123 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2147, '_carmelia_author_name', 'Rm. Eugeneus de Jesu, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2147 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2163, '_carmelia_author_name', 'Sdri. Patricia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2163 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2166, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2166 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2167, '_carmelia_author_name', 'Sdri. Della Tristani'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2167 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2170, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2170 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2221, '_carmelia_author_name', 'Sr. Maria Rafaella, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2221 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2282, '_carmelia_author_name', 'Rm. Patrisius de Yesus, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2282 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2299, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2299 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2321, '_carmelia_author_name', 'Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2321 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2337, '_carmelia_author_name', 'Dionysius, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2337 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2423, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2423 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2424, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2424 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2491, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2491 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2715, '_carmelia_author_name', 'Dionysius, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2715 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2723, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2723 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2816, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2816 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2851, '_carmelia_author_name', 'Kevin de Sanctis, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2851 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2875, '_carmelia_author_name', 'Sr. Maria Skolastika, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2875 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2897, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2897 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2934, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2934 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 2971, '_carmelia_author_name', 'Sr. Maria Dominique Savio, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 2971 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3138, '_carmelia_author_name', 'Sr. Maria Yoanita, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3138 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3149, '_carmelia_author_name', 'Vincensius Januas'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3149 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3150, '_carmelia_author_name', 'Yakobus Suharyono (Yoas)'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3150 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3151, '_carmelia_author_name', 'Heinrica'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3151 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3152, '_carmelia_author_name', 'Team Karmelia'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3152 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3196, '_carmelia_author_name', 'Fr. Mansur Mariam, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3196 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3200, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3200 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 3213, '_carmelia_author_name', 'Sr. Maria Andrea, P.Karm'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 3213 AND `meta_key` = '_carmelia_author_name');
INSERT INTO `cse_postmeta` (`post_id`, `meta_key`, `meta_value`)
SELECT 4082, '_carmelia_author_name', 'Rm. Yohanes Indrakusuma, CSE'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `cse_postmeta` WHERE `post_id` = 4082 AND `meta_key` = '_carmelia_author_name');
