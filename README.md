# 📰 News App Pro

![Flutter](https://img.shields.io/badge/Flutter-3.19-%2302569B?logo=flutter)
![Dio](https://img.shields.io/badge/Network-Dio-%23000000?logo=dio)
![Architecture](https://img.shields.io/badge/Architecture-Clean-orange)
![Provider](https://img.shields.io/badge/State-Provider-%2300f?logo=flutter)

Современный агрегатор новостей, построенный на принципах **Clean Architecture**. Приложение демонстрирует продвинутую работу с REST API, кэширование изображений, поиск и обработку ошибок.

---

## 🚀 Ключевые особенности

* **⚡ Мощный сетевой слой:** Использование **Dio** вместо стандартного http-клиента для настройки таймаутов и интерцепторов.
* **🖼️ Умное кэширование:** `CachedNetworkImage` сохраняет изображения локально. Приложение не тратит трафик при повторном просмотре и работает быстрее.
* **✨ UX/UI:** Использование **Shimmer Effect** (мерцающий скелет) при загрузке вместо скучных спиннеров.
* **🔍 Поиск и Фильтры:** Динамическая фильтрация новостей по категориям (Бизнес, Спорт, Технологии) и ключевым словам.
* **🛡️ Безопасность:** API-ключи скрыты в `.env` файле и не попадают в репозиторий.
* **🏗️ Архитектура:** Разделение на слои: Service (Data) -> Provider (Logic) -> UI (View). Внедрение зависимостей через `GetIt`.

## 🛠️ Технический стек

* **Network:** Dio
* **State Management:** Provider
* **DI:** GetIt
* **Images:** Cached Network Image, Shimmer
* **Utils:** Intl (Date formatting), Url Launcher
* **Security:** flutter_dotenv

---

## 📸 Скриншоты

| Лента новостей | Поиск | Категории |
|:---:|:---:|:---:|
| ![main](https://github.com/user-attachments/assets/19e1415f-ab0e-4fa3-bdfe-1afa75aacd6d) | ![search](https://github.com/user-attachments/assets/6792c54e-1064-4277-9fdc-e4cb83ae0eb0) | ![category](https://github.com/user-attachments/assets/d17a6d41-30a5-457b-82fd-a29743f0de5b) |

---

## 📂 Структура проекта

Код организован чисто и масштабируемо:

```text
lib/
├── main.dart           # Точка входа
├── locator.dart        # Dependency Injection (GetIt)
├── models/             # Data Models (Json parsing)
├── services/           # API Calls (Dio)
├── providers/          # State Management
├── screens/            # UI Screens
└── widgets/            # Reusable Components (NewsCard)
