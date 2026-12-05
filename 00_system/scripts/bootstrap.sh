#!/usr/bin/env bash
set -e

echo "🚀 Инициализация структуры favorites-graph..."

# 1. Создание жесткой структуры директорий
mkdir -p 00_system/{assets,scripts,templates}
mkdir -p 01_docs
mkdir -p 02_inbox
mkdir -p 99_nodes

# 2. Создание базовых файлов в корне и системных папках
touch .AGENTS.md
touch README.md
touch 00_system/assets/.gitkeep
touch 00_system/scripts/.gitkeep
touch 01_docs/taxonomy.md

# Создание файла очереди для ИИ-генерации
cat << 'EOF' > 02_inbox/queue.md
# Очередь на добавление в граф (Dropzone)
<!-- Пиши сюда списком фильмы, треки, книги, игры или мысли в свободном формате и скомандуй агенту разобрать файл -->

EOF

# 3. Создание ЕДИНОГО жесткого шаблона в 00_system/templates/node.md
cat << 'EOF' > 00_system/templates/node.md
---
tags: []
up: []
links: []
---
EOF

# 4. Создание правильного .gitignore для Obsidian
cat << 'EOF' > .gitignore
.DS_Store
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/cache
.trash/
EOF

# 5. Функция для генерации стартовых узлов-кластеров в 99_nodes/
create_cluster() {
    local name="$1"
    local tag="$2"
    cat << EOF > "99_nodes/${name}.md"
---
tags:
  - ${tag}
up: []
links: []
---
EOF
}

echo "📦 Генерация фундаментальных кластеров в 99_nodes/..."

# Жанры (#cluster/genre) - 11 шт.
GENRES=("Action" "Adventure" "Drama" "Comedy" "Dark" "Mystery" "Scifi" "Fantasy" "Surreal" "Chill" "Nonfiction")
for g in "${GENRES[@]}"; do
    create_cluster "$g" "cluster/genre"
done

# Темы (#cluster/theme) - 8 шт.
THEMES=("Mind" "Philosophy" "Society" "War" "Love" "Science" "History" "Style")
for t in "${THEMES[@]}"; do
    create_cluster "$t" "cluster/theme"
done

# Эпохи и Декады (#cluster/era) - 19 шт.
ERAS=("Antiquity" "Medieval" "Renaissance" "Enlightenment" "1800s" "1900s" "1910s" "1920s" "1930s" "1940s" "1950s" "1960s" "1970s" "1980s" "1990s" "2000s" "2010s" "2020s" "2030s")
for e in "${ERAS[@]}"; do
    create_cluster "$e" "cluster/era"
done

# Базовые страны (#cluster/country) - 5 стартовых шт.
COUNTRIES=("USSR" "Russia" "USA" "UK" "Japan")
for c in "${COUNTRIES[@]}"; do
    create_cluster "$c" "cluster/country"
done

echo "✅ Структура favorites-graph успешно создана! Всего стартовых кластеров в 99_nodes: $(ls -1 99_nodes | wc -l | tr -d ' ')"
