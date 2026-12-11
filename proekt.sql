SELECT a.full_name, COUNT(*) AS recipe_count
FROM author a
JOIN recipe r ON r.id_author = a.id_author
GROUP BY a.id_author, a.full_name
ORDER BY recipe_count DESC
FETCH FIRST 1 ROW WITH TIES;

SELECT c.name_category,
ROUND((COUNT(s.step_number) ::numeric) / COUNT(DISTINCT r.id_recipe), 2) AS avg_steps
FROM category c
JOIN recipe r ON r.id_category = c.id_category
LEFT JOIN recipe_step s ON s.id_recipe = r.id_recipe
GROUP BY c.name_category;

SELECT r.name_recipe, COUNT(ri.id_ingredient) AS ingredient_count
FROM recipe r
JOIN recipe_ingredient ri ON ri.id_recipe = r.id_recipe
GROUP BY r.id_recipe, r.name_recipe
ORDER BY ingredient_count DESC
FETCH FIRST 1 ROW WITH TIES;

SELECT i.name_ingredient,
SUM(ri.quantity) AS total_quantity, ri.unit
FROM ingredient i
JOIN recipe_ingredient ri ON ri.id_ingredient = i.id_ingredient
WHERE ri.id_recipe IN (1, 2, 21)
GROUP BY i.id_ingredient, i.name_ingredient, ri.unit;

SELECT name_recipe, id_recipe
FROM recipe
ORDER BY id_recipe;

SELECT a.full_name, c.name_category, COUNT(r.id_recipe) AS recipe_count
FROM author a
CROSS JOIN category c
LEFT JOIN recipe r ON r.id_author = a.id_author AND r.id_category = c.id_category
GROUP BY a.id_author, a.full_name, c.id_category, c.name_category
ORDER BY a.full_name, c.name_category;