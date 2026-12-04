CREATE TABLE author (
    id_author INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL
);

CREATE TABLE category (
    id_category INT PRIMARY KEY,
    name_category VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE ingredient (
    id_ingredient INT PRIMARY KEY,
    name_ingredient VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE recipe (
    id_recipe INT PRIMARY KEY,
    id_author INT NOT NULL,
    id_category INT NOT NULL,
    name_recipe VARCHAR(255) NOT NULL,
    cooking_time INT NOT NULL CHECK (cooking_time > 0),
    servings INT NOT NULL CHECK (servings > 0),
    FOREIGN KEY (id_author) REFERENCES author(id_author),
    FOREIGN KEY (id_category) REFERENCES category(id_category)
);

CREATE TABLE recipe_ingredient (
    id_recipe INT,
    id_ingredient INT,
    quantity DECIMAL(8, 2) NOT NULL CHECK (quantity > 0),
    unit VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_recipe, id_ingredient),
    FOREIGN KEY (id_recipe) REFERENCES recipe(id_recipe),
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
);


CREATE TABLE recipe_step (
    id_recipe INT,
    step_number INT CHECK (step_number > 0),
    instruction TEXT NOT NULL,
    PRIMARY KEY (id_recipe, step_number),
    FOREIGN KEY (id_recipe) REFERENCES recipe(id_recipe)
);