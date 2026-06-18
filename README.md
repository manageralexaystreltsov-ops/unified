# Unified Portal — Макаров и партнёры

Единый репозиторий для всех юридических и финансовых сервисов.

## Структура

```
unified/
├── index.html          # Главная — хаб всех проектов
├── lawyer/             # Лендинг юриста Сергея Макарова
│   ├── index.html
│   ├── konsult.html
│   ├── share.html
│   ├── nagrada.html
│   ├── offer.html
│   ├── privacy.html
│   └── assets/
├── hrl/                # HR & Legal — электронные документы
│   ├── index.html
│   ├── admin/
│   ├── sign/
│   ├── assets/
│   └── data/
├── ardfm/              # Портал АРРФР (Next.js static export)
│   ├── index.html
│   └── ...
├── ardfm-src/          # Исходники ARDFM для пересборки
│   ├── src/
│   ├── package.json
│   └── ...
├── docs/               # Анти-фрод пособия
│   ├── index.html
│   └── *.md / *.html
├── deploy.sh           # Скрипт деплоя
├── .github/workflows/  # GitHub Actions автодеплой
└── README.md
```

## Ссылки (продакшен)

| Сервис | URL |
|--------|-----|
| **Хаб** | `https://<user>.github.io/<repo>/` |
| **Юрист** | `https://<user>.github.io/<repo>/lawyer/` |
| **Консультация** | `https://<user>.github.io/<repo>/lawyer/konsult.html` |
| **Документы HRL** | `https://<user>.github.io/<repo>/hrl/` |
| **Пособия** | `https://<user>.github.io/<repo>/docs/` |
| **ARDFM** | `https://<user>.github.io/<repo>/ardfm/` |
| **ARDFM (отдельный домен)** | `https://govkz.online` |

## Деплой

### Вариант 1: GitHub Actions (рекомендуется)

1. Загрузить репозиторий на GitHub
2. Settings → Pages → Source: **GitHub Actions**
3. Push в `main` автоматически собирает ARDFM и деплоит всё

### Вариант 2: Ручной деплой

```bash
chmod +x deploy.sh
./deploy.sh [repo-name] [github-user]
```

### Пересборка ARDFM

```bash
cd ardfm-src
npm install
GITHUB_PAGES=true npm run build
rm -rf ../ardfm
cp -r out ../ardfm
```

## Кастомный домен

Для использования своего домена:

1. Создайте файл `CNAME` в корне с вашим доменом
2. Настройте DNS:
   - A-записи: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - CNAME для `www`: `<user>.github.io`
3. GitHub → Settings → Pages → Custom domain → включить **Enforce HTTPS**

## Обновление контента

- **Юрист**: редактируйте HTML в `lawyer/`
- **Документы**: редактируйте файлы в `hrl/`
- **Пособия**: редактируйте/добавляйте файлы в `docs/`
- **ARDFM**: редактируйте исходники в `ardfm-src/src/`, затем пересобирайте

## Технологии

- Статический HTML/CSS/JS (lawyer, hrl, docs)
- Next.js 16 + Tailwind CSS + Framer Motion (ardfm)
- GitHub Pages + GitHub Actions
