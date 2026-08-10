-- ============================================================
-- Brisora Experience — Datos iniciales (seed)
-- Primer partner + 8 experiencias del catálogo inicial
-- ============================================================

USE brisora;

-- ─── CATEGORÍAS ──────────────────────────────────────────────
INSERT INTO categories (slug, name_es, name_en, name_it) VALUES
  ('gastronomia',  'Gastronomía',      'Food & Drink',     'Gastronomia'),
  ('cultura',      'Cultura y Arte',   'Culture & Art',    'Cultura e Arte'),
  ('aventura',     'Aventura',         'Adventure',        'Avventura'),
  ('nocturna',     'Vida Nocturna',    'Nightlife',        'Vita Notturna'),
  ('premium',      'Experiencias Premium', 'Premium Experiences', 'Esperienze Premium'),
  ('naturaleza',   'Naturaleza',       'Nature',           'Natura');

-- ─── PRIMER PARTNER ──────────────────────────────────────────
INSERT INTO partners (name, email, phone, commission_type, commission_value)
VALUES ('Partner Inicial Barcelona', 'partner@example.com', '+34600000000', 'fixed', 20.00);

-- ─── 8 EXPERIENCIAS INICIALES ────────────────────────────────
INSERT INTO experiences
  (partner_id, category_id, slug, title_es, title_en, description_es, description_en, price, duration_minutes, max_participants, languages, meeting_point)
VALUES
  (1, 1, 'paella-cooking-experience-barcelona',
   'Clase de Paella en Barcelona', 'Paella Cooking Experience Barcelona',
   'Aprende a cocinar la auténtica paella valenciana con ingredientes frescos del mercado. Una experiencia gastronómica única en el corazón de Barcelona.',
   'Learn to cook authentic Valencian paella with fresh market ingredients. A unique gastronomic experience in the heart of Barcelona.',
   72.00, 180, 15, '["es","en","it"]', 'La Barceloneta, Barcelona'),

  (1, 4, 'tapas-flamenco-evening-barcelona',
   'Noche de Tapas y Flamenco', 'Tapas and Flamenco Evening Barcelona',
   'Disfruta de una velada inolvidable combinando las mejores tapas tradicionales con un espectáculo de flamenco en vivo.',
   'Enjoy an unforgettable evening combining the best traditional tapas with a live flamenco show.',
   59.00, 180, 30, '["es","en","it"]', 'Gothic Quarter, Barcelona'),

  (1, 6, 'montserrat-day-tour-barcelona',
   'Excursión a Montserrat', 'Montserrat Day Tour from Barcelona',
   'Visita el emblemático monasterio de Montserrat y disfruta de vistas espectaculares de Cataluña. Incluye transporte desde Barcelona.',
   'Visit the iconic Montserrat monastery and enjoy spectacular views of Catalonia. Transport from Barcelona included.',
   47.00, 480, 25, '["es","en","it"]', 'Plaça Espanya, Barcelona'),

  (1, 3, 'costa-brava-kayaking-barcelona',
   'Kayak en la Costa Brava', 'Costa Brava Kayaking Adventure',
   'Explora las aguas cristalinas y calas escondidas de la Costa Brava en kayak. Una aventura única en plena naturaleza mediterránea.',
   'Explore the crystal clear waters and hidden coves of the Costa Brava by kayak. A unique adventure in Mediterranean nature.',
   75.00, 360, 12, '["es","en"]', 'Calella de Palafrugell, Costa Brava'),

  (1, 1, 'cocktail-making-experience-barcelona',
   'Taller de Cócteles en Barcelona', 'Cocktail Making Experience Barcelona',
   'Aprende a preparar los cócteles más famosos con un bartender profesional. Incluye todos los ingredientes y degustación.',
   'Learn to prepare the most famous cocktails with a professional bartender. All ingredients and tasting included.',
   48.00, 120, 20, '["es","en","it"]', 'El Born, Barcelona'),

  (1, 1, 'wine-tasting-barcelona',
   'Cata de Vinos Locales', 'Local Wine Tasting Barcelona',
   'Descubre los mejores vinos catalanes con un sommelier experto. Cataremos Priorat, Penedès y Empordà con maridaje incluido.',
   'Discover the best Catalan wines with an expert sommelier. We will taste Priorat, Penedès and Empordà with pairing included.',
   66.00, 150, 18, '["es","en","it"]', 'Eixample, Barcelona'),

  (1, 2, 'ghosts-legends-tour-barcelona',
   'Tour de Fantasmas y Leyendas', 'Ghosts and Legends Tour Barcelona',
   'Recorre los rincones más misteriosos del Barrio Gótico mientras descubres las leyendas y secretos más oscuros de Barcelona.',
   'Explore the most mysterious corners of the Gothic Quarter while discovering Barcelona\'s darkest legends and secrets.',
   19.00, 120, 20, '["es","en","it"]', 'Catedral de Barcelona'),

  (1, 5, 'yacht-charter-tapas-barcelona',
   'Paseo en Yate con Tapas', 'Yacht Charter with Tapas Barcelona',
   'Navega por las aguas del Mediterráneo desde el puerto de Barcelona disfrutando de un exclusivo servicio de tapas a bordo.',
   'Sail the Mediterranean waters from Barcelona port enjoying an exclusive tapas service on board.',
   120.00, 240, 10, '["es","en","it"]', 'Port Olímpic, Barcelona');
