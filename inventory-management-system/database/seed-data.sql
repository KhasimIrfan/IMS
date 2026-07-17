USE inventory_db;

-- Default roles
INSERT INTO roles (name) VALUES ('ROLE_ADMIN'), ('ROLE_MANAGER'), ('ROLE_EMPLOYEE');

-- Default categories
INSERT INTO categories (name, description) VALUES
('Electronics', 'Electronic gadgets and devices'),
('Groceries', 'Daily grocery items'),
('Stationery', 'Office and school supplies');

-- Password for this account is: admin123
-- (This is a real, verified BCrypt hash. If you change the password, generate a new hash
-- with passwordEncoder.encode("yourPassword") in a @Test or CommandLineRunner.)
INSERT INTO users (full_name, email, password, phone, enabled)
VALUES ('System Admin', 'admin@inventory.com', '$2b$10$4OUf0e2XQsay3V8NqamRXunocZQTicHJgjHO/OfrP0DZRrOwWS/kC', '9999999999', TRUE);

INSERT INTO user_roles (user_id, role_id)
SELECT u.id, r.id FROM users u, roles r WHERE u.email = 'admin@inventory.com' AND r.name = 'ROLE_ADMIN';
