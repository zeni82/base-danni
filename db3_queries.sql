-- 1. Авторы с наибольшим количеством рецептов.
SELECT a.full_name, COUNT(*) AS recipe_count
FROM author a
JOIN recipe r ON r.id_author = a.id_author
GROUP BY a.id_author, a.full_name
ORDER BY recipe_count DESC, a.id_author
LIMIT 1;

-- 2. Среднее число шагов на рецепт по категориям.
SELECT c.name_category,
       ROUND(CAST(COUNT(s.step_number) AS numeric) / COUNT(DISTINCT r.id_recipe), 2) AS avg_steps
FROM category c
JOIN recipe r ON r.id_category = c.id_category
LEFT JOIN recipe_step s ON s.id_recipe = r.id_recipe
GROUP BY c.name_category;

-- 3. Рецепты с наибольшим числом ингредиентов.
WITH ingredient_counts AS (
    SELECT r.id_recipe, r.name_recipe, COUNT(ri.id_ingredient) AS ingredient_count
    FROM recipe AS r
    LEFT JOIN recipe_ingredient AS ri ON ri.id_recipe = r.id_recipe
    GROUP BY r.id_recipe, r.name_recipe
)
SELECT id_recipe, name_recipe, ingredient_count
FROM ingredient_counts
WHERE ingredient_count = (SELECT MAX(ingredient_count) FROM ingredient_counts)
ORDER BY id_recipe;

-- 4. Список покупок для рецептов из массива.
SELECT i.name_ingredient, SUM(ri.quantity) AS total_quantity, ri.unit
FROM recipe_ingredient AS ri
JOIN ingredient AS i ON i.id_ingredient = ri.id_ingredient
WHERE ri.id_recipe = ANY (ARRAY[1, 2])
GROUP BY i.id_ingredient, i.name_ingredient, ri.unit
ORDER BY i.name_ingredient, ri.unit;

-- 5. Количество рецептов по автору и категории.
SELECT a.full_name, c.name_category, COUNT(r.id_recipe) AS recipe_count
FROM author AS a
CROSS JOIN category AS c
LEFT JOIN recipe AS r
    ON r.id_author = a.id_author AND r.id_category = c.id_category
GROUP BY a.id_author, a.full_name, c.id_category, c.name_category
ORDER BY a.id_author, c.id_category;
