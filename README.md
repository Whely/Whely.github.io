# Блог whely

Личный блог на Jekyll + GitHub Pages в стиле [geohot.github.io/blog](https://geohot.github.io/blog/).

- **Сайт:** https://whely.github.io/
- **Репозиторий:** https://github.com/Whely/Whely.github.io

## Как написать новый пост

Посты — это обычные Markdown-файлы в папке `_posts`.
Имя файла: `ГГГГ-ММ-ДД-короткий-слаг.md`, например `2026-12-27-moy-post.md`.

Создай файл с таким содержимым:

```markdown
---
layout: post
title: "Заголовок поста"
date: 2026-12-27
---

Текст поста в Markdown...
```

Затем закоммить и запушь:

```powershell
git add _posts
git commit -m "new post"
git push
```

Через ~1 минуту пост появится на https://whely.github.io/.

Дата в имени файла и в `date` — дата публикации. Если указать будущую дату,
пост не появится до неё (если не добавить `future: true` в `_config.yml`).

### Быстро создать заготовку поста

В PowerShell:

```powershell
.\new-post.ps1 "Заголовок поста" "slug-posta"
```

В Git Bash (MINGW64):

```bash
./new-post.sh "Заголовок поста" "slug-posta"
```

Слаг можно не указывать — для русского заголовка он сделается транслитом:
`./new-post.sh "Почему ИИ меняет всё"` создаст `_posts/ГГГГ-ММ-ДД-pochemu-ii-menyaet-vse.md`.

## Картинки

Положи картинку в `assets/images/`, например `assets/images/photo.jpg`, и вставь в пост:

```markdown
![Описание](/assets/images/photo.jpg)
```

## Настройки

- Название и описание блога — `_config.yml` (`title`, `description`).
- Страница «О блоге» — `about.markdown`.
- Тема — стандартная [minima](https://github.com/jekyll/minima); свои правки
  можно класть в `_layouts` и `assets`.
- RSS-подписка: https://whely.github.io/feed.xml

## Локальный запуск (по желанию)

Нужен Ruby с DevKit (https://rubyinstaller.org/), затем в папке репозитория:

```powershell
bundle install
bundle exec jekyll serve
```

Сайт откроется на http://localhost:4000/.
