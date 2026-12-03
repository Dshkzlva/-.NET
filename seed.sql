-- ============================================
-- SEED DATA для проекта CorpApp
-- Запускать после docker compose up -d
-- ============================================

-- 1. Роли
INSERT INTO user_roles (id, name) VALUES 
(1, 'student'),
(2, 'teacher')
ON CONFLICT DO NOTHING;

-- 2. Категории спорта
INSERT INTO sport_categories (id, name) VALUES 
(1, 'Командные игры'),
(2, 'Водный спорт'),
(3, 'Ракеточные виды'),
(4, 'Единоборства'),
(5, 'Общая подготовка'),
(6, 'Интеллектуальный спорт')
ON CONFLICT DO NOTHING;

-- 3. Спортивные объекты
INSERT INTO facilities (id, name) VALUES 
(1, 'Зал №1'),
(2, 'Спортивная площадка'),
(3, 'Бассейн'),
(4, 'Теннисный корт')
ON CONFLICT DO NOTHING;

-- 4. Тренеры
INSERT INTO coaches (id, first_name, last_name) VALUES 
(1, 'Сергей', 'Иванов'),
(2, 'Дмитрий', 'Кузнецов'),
(3, 'Анна', 'Петрова'),
(4, 'Алексей', 'Смирнов'),
(5, 'Игорь', 'Орлов'),
(6, 'Максим', 'Волков'),
(7, 'Елена', 'Соколова'),
(8, 'Андрей', 'Морозов')
ON CONFLICT DO NOTHING;

-- 5. Пользователи
INSERT INTO users (id, email, password_hash, first_name, last_name, role_id) VALUES 
('00000000-0000-0000-0000-000000000001', 'ivanov@susu.ru', 'hash123', 'Иван', 'Иванов', 1),
('11111111-1111-1111-1111-111111111111', 'petrov@susu.ru', 'hash123', 'Петр', 'Петров', 1),
('22222222-2222-2222-2222-222222222222', 'sokolov@susu.ru', 'hash123', 'Павел', 'Соколов', 2),
('33333333-3333-3333-3333-333333333333', 'sidorova@susu.ru', 'hash123', 'Анна', 'Сидорова', 1)
ON CONFLICT DO NOTHING;

-- 6. Профили студентов
INSERT INTO student_profiles (id, user_id, group_number) VALUES 
(1, '00000000-0000-0000-0000-000000000001', 'КЭ-305'),
(2, '11111111-1111-1111-1111-111111111111', 'ИТ-201'),
(3, '33333333-3333-3333-3333-333333333333', 'КЭ-306')
ON CONFLICT DO NOTHING;

-- 7. Секции
INSERT INTO sports_sections (id, name, category_id, coach_id) VALUES 
(1, 'Футбол', 1, 1),
(2, 'Баскетбол', 1, 2),
(3, 'Волейбол', 1, 3),
(4, 'Плавание', 2, 4),
(5, 'Теннис', 3, 5),
(6, 'Борьба', 4, 6),
(7, 'Йога', 5, 7),
(8, 'Шахматы', 6, 8)
ON CONFLICT DO NOTHING;

-- 8. Расписание
INSERT INTO schedules (id, section_id, facility_id, day_of_week, start_time, end_time) VALUES 
(1, 1, 1, 'Вторник', '17:00:00'::interval, '18:30:00'::interval),
(2, 1, 1, 'Четверг', '17:00:00'::interval, '18:30:00'::interval),
(3, 2, 1, 'Понедельник', '18:00:00'::interval, '19:30:00'::interval),
(4, 2, 1, 'Среда', '18:00:00'::interval, '19:30:00'::interval),
(5, 3, 1, 'Вторник', '19:00:00'::interval, '20:30:00'::interval),
(6, 3, 1, 'Пятница', '19:00:00'::interval, '20:30:00'::interval),
(7, 4, 3, 'Понедельник', '16:00:00'::interval, '17:30:00'::interval),
(8, 4, 3, 'Среда', '16:00:00'::interval, '17:30:00'::interval),
(9, 5, 4, 'Вторник', '17:00:00'::interval, '18:30:00'::interval),
(10, 5, 4, 'Четверг', '17:00:00'::interval, '18:30:00'::interval),
(11, 6, 1, 'Понедельник', '19:00:00'::interval, '20:30:00'::interval),
(12, 6, 1, 'Среда', '19:00:00'::interval, '20:30:00'::interval),
(13, 7, 1, 'Вторник', '18:00:00'::interval, '19:30:00'::interval),
(14, 7, 1, 'Четверг', '18:00:00'::interval, '19:30:00'::interval),
(15, 8, 1, 'Пятница', '16:00:00'::interval, '17:30:00'::interval)
ON CONFLICT DO NOTHING;

-- 9. Записи на секции
INSERT INTO enrollments (id, user_id, section_id, enrolled_at, status) VALUES 
(1, '00000000-0000-0000-0000-000000000001', 2, NOW(), 'active'),
(2, '11111111-1111-1111-1111-111111111111', 1, NOW(), 'active'),
(3, '33333333-3333-3333-3333-333333333333', 7, NOW(), 'active')
ON CONFLICT DO NOTHING;

-- 10. Новости
INSERT INTO news (id, author_id, title, content, published_at) VALUES 
(1, '22222222-2222-2222-2222-222222222222', 'Открытие сезона 2026', 'Приглашаем всех на тренировки!', NOW())
ON CONFLICT DO NOTHING;
