CREATE TABLE IF NOT EXISTS tickets(
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	user_id INTEGER,
	subject TEXT CHECK(subject >= 5),
	priority TEXT CHECK(priority IN ('high', 'medium', 'low')),
	status TEXT CHECK(status IN ('open', 'in_progress', 'closed')),
	created_at TEXT,
	
	FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO tickets
(user_id, subject, priority, status, created_at)
VALUES
(2, 'Tolov amalga oshdi', 'high', 'open', '2026-03-01'),
(1, 'Buyurtma kelmadi', 'medium', 'in_progress', '2026-03-05'),
(4, 'Parol unitildi', 'low', 'closed', '2026-03-10'),
(3, 'Mahsulot singan keldi', 'high', 'open', '2026-03-18'),
(5, 'Chegirma ishlamadi', 'medium', 'closed', '2026-03-22');
