
USE prepaexams3;


SELECT DATE(t.date_heure_debut) AS jour,
       m.immatriculation        AS moto,
       l.nom                    AS livreur,
       SUM(tr.distance_km)      AS km,
       SUM(t.recette)           AS recette,
       SUM(t.carburant)         AS carburant
FROM tournee t
JOIN moto m    ON m.id = t.moto_id
JOIN livreur l ON l.id = t.livreur_id
JOIN trajet tr ON tr.id = t.trajet_id
GROUP BY DATE(t.date_heure_debut), m.immatriculation, l.nom
ORDER BY jour, moto;


SELECT m.immatriculation AS moto,
       SUM(t.recette - t.carburant) AS benefice
FROM tournee t
JOIN moto m ON m.id = t.moto_id
GROUP BY m.immatriculation
ORDER BY benefice DESC;

SELECT DATE(date_heure_debut) AS jour,
       SUM(recette - carburant) AS benefice
FROM tournee
GROUP BY DATE(date_heure_debut)
ORDER BY jour;

SELECT DATE(t.date_heure_debut) AS jour,
       t.id AS tournee,
       t.moto_id,
       t.livreur_id,
       (t.recette - t.carburant) AS benefice
FROM tournee t
WHERE (t.recette - t.carburant) = (
    SELECT MAX(t2.recette - t2.carburant)
    FROM tournee t2
    WHERE DATE(t2.date_heure_debut) = DATE(t.date_heure_debut)
)
ORDER BY jour;


SELECT id, immatriculation
FROM moto
WHERE id NOT IN (
    SELECT moto_id
    FROM panne
    WHERE date_debut <= '2026-12-01'
      AND (date_fin IS NULL OR date_fin >= '2026-12-01')
);


SELECT m.immatriculation AS moto,
       COALESCE(SUM(DATEDIFF(LEAST(IFNULL(p.date_fin, '2026-11-30'), '2026-11-30'),
                             GREATEST(p.date_debut, '2026-11-01')) + 1), 0) AS jours_panne,
       ROUND(COALESCE(SUM(DATEDIFF(LEAST(IFNULL(p.date_fin, '2026-11-30'), '2026-11-30'),
                             GREATEST(p.date_debut, '2026-11-01')) + 1), 0) / 25 * 100, 2) AS taux_pct
FROM moto m
LEFT JOIN panne p ON p.moto_id = m.id
                 AND p.date_debut <= '2026-11-30'
                 AND (p.date_fin IS NULL OR p.date_fin >= '2026-11-01')
GROUP BY m.id, m.immatriculation;



SELECT DATE(t.date_heure_debut) AS jour,
       l.nom                    AS livreur,
       m.immatriculation        AS moto,
       SUM(t.recette)           AS versement,
       m.versement_minimum      AS minimum,
       IF(SUM(t.recette) >= m.versement_minimum,
          p.pct_minimum_atteint,
          p.pct_minimum_non_atteint) AS pourcentage,
       SUM(t.recette) * IF(SUM(t.recette) >= m.versement_minimum,
                           p.pct_minimum_atteint,
                           p.pct_minimum_non_atteint) / 100 AS salaire
FROM tournee t
JOIN moto m    ON m.id = t.moto_id
JOIN livreur l ON l.id = t.livreur_id
JOIN parametre_salaire p
  ON p.date_application = (SELECT MAX(date_application)
                           FROM parametre_salaire
                           WHERE date_application <= DATE(t.date_heure_debut))
GROUP BY DATE(t.date_heure_debut), l.id, m.id, p.id
ORDER BY jour, livreur;

