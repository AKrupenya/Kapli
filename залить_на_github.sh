#!/bin/bash
# Залить «Капли» в репозиторий AKrupenya/Kapli и включить GitHub Pages.
#
# Как пользоваться:
#   1) распакуйте архив (там index.html, .nojekyll, README.md, gen_links.py) в одну папку;
#   2) запустите этот скрипт из этой же папки:  bash залить_на_github.sh
#   3) когда скрипт спросит — введите логин и токен GitHub.
#
# Токен: GitHub → Settings → Developer settings → Personal access tokens →
#        Fine-grained tokens → создать токен с правом Contents: Read and write
#        (или classic-токен с правом repo). Вводить вводится как пароль.

set -e
REPO="https://github.com/AKrupenya/Kapli.git"
HERE="$(cd "$(dirname "$0")" && pwd)"

if [ ! -f "$HERE/index.html" ]; then
  echo "Рядом со скриптом нет index.html. Распакуйте архив в одну папку и запустите оттуда."
  exit 1
fi

DIR="$(mktemp -d)"
echo "==> копирую репозиторий в $DIR"
git clone "$REPO" "$DIR"

cp "$HERE/index.html" "$DIR/index.html"
touch "$DIR/.nojekyll"
[ -f "$HERE/README.md" ] && cp "$HERE/README.md" "$DIR/README.md"
[ -f "$HERE/gen_links.py" ] && cp "$HERE/gen_links.py" "$DIR/gen_links.py"

cd "$DIR"
git add -A
if git diff --cached --quiet; then
  echo "Нечего коммитить: файлы уже в репозитории."
else
  if ! git -c user.name="Mavis" -c user.email="mavis@local" commit -q -m "Капли: адвент-календарь на январь"; then
    echo "Не удалось создать коммит. Проверьте настройку имени пользователя:"
    echo "  git config --global user.name \"Ваше имя\""
    echo "  git config --global user.email \"ваша@почта\""
    exit 1
  fi
  echo "==> отправляю в GitHub"
  git push origin HEAD:main
fi

echo
echo "Готово. Осталось включить Pages:"
echo "  1) https://github.com/AKrupenya/Kapli/settings/pages"
echo "  2) Source: Deploy from a branch  →  ветка main  →  папка / (root)  →  Save"
echo "  3) через 1–2 минуты календарь откроется здесь:"
echo "     https://akrupenya.github.io/Kapli/"
