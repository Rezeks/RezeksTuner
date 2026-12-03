<div align="center">

# ⚡ RezeksTuner

**Плейбук для [AME Wizard](https://ameliorated.io), который приводит Windows 10 в порядок**

Без телеметрии, рекламы и предустановленного мусора, с нужными программами сразу после установки.

[![Windows 10 22H2](https://img.shields.io/badge/Windows%2010-22H2%20%C2%B7%2019045-0078D6?style=for-the-badge&logo=windows&logoColor=white)](#-требования)
[![AME Wizard](https://img.shields.io/badge/AME%20Wizard-playbook-7C3AED?style=for-the-badge)](https://ameliorated.io)
[![Release](https://img.shields.io/github/v/release/Rezeks/RezeksTuner?style=for-the-badge&color=22C55E&label=%D1%80%D0%B5%D0%BB%D0%B8%D0%B7)](https://github.com/Rezeks/RezeksTuner/releases/latest)

[**⬇️ Скачать RezeksTuner.apbx**](https://github.com/Rezeks/RezeksTuner/releases/latest) · [Что меняется](#-что-меняется) · [Установка](#-установка) · [Откат](#-как-откатить)

</div>

---

## 🔍 Почему RezeksTuner

- **🧾 Весь код открыт.** Внутри нет сторонних бинарников: только твики реестра, службы, задачи планировщика и три коротких скрипта, которые можно прочитать за пару минут.
- **📦 Программы из официальных источников.** Они ставятся через [winget](https://learn.microsoft.com/windows/package-manager/), менеджер пакетов Microsoft: установщики качаются с сайтов разработчиков и проверяются по SHA256.
- **🛡️ Defender не трогается.** Встроенный антивирус продолжает работать.
- **↩️ Изменения можно откатить.** Перед любыми изменениями создаётся точка восстановления.
- **👀 Можно проверить заранее.** `python validate.py --list` выводит все 247 действий по порядку, ничего не выполняя.

## ✨ Что меняется

<table>
<tr>
<td width="50%" valign="top">

### 🔒 Приватность
- Телеметрия, CEIP, отчёты об ошибках
- Рекламный ID и «персонализированные» советы
- Тихая установка «рекомендованных» приложений
- История активности (Timeline)
- Сбор рукописного и клавиатурного ввода
- Cortana, поиск Bing в Пуске, **Copilot**
- Лента «Новости и интересы»

</td>
<td width="50%" valign="top">

### 🧹 Удаление лишнего
- Почта, Skype, Люди, Карты, Кино и ТВ
- Paint 3D, OneNote, Советы, Solitaire, Candy Crush…
- OneDrive *(опция)*
- Xbox и Game Bar *(опция)*
- Microsoft Edge *(опция, только если поставился Chrome)*
- Ножницы → **ShareX** *(опция)*

</td>
</tr>
<tr>
<td valign="top">

### 🚀 Производительность
- Службы и задачи планировщика телеметрии
- Фоновые UWP-приложения
- Приоритет активного окна, быстрые меню
- Без задержки автозагрузки
- Гибернация, «Высокая производительность», индексирование, печать *(опции)*

</td>
<td valign="top">

### 🎨 Интерфейс
- Расширения файлов видны всегда
- Проводник открывается на «Этот компьютер»
- Без «Объёмных объектов» и лишних кнопок панели задач
- Чистое контекстное меню
- Тёмная тема *(опция)*

</td>
</tr>
</table>

### 🌌 Оформление

<table>
<tr>
<td width="55%" valign="top">

- **Тёмная тема** системы и приложений
- **Обои** с C.C. из Code Geass: режим «По размеру» на чёрном фоне, вертикальная картинка не обрезается
- **Фиолетовый акцент** `#A032F0` в тон свечению на обоях, фиолетовые заголовки окон
- **Полностью прозрачная панель задач** через [TranslucentTB](https://github.com/TranslucentTB/TranslucentTB) (открытый код, ставится через winget)
- **Курсор OutLier Lightsout v2**: чёрный с белой обводкой, по желанию фиолетовый указатель

</td>
<td width="45%" valign="top" align="center">

<img src="src/Executables/Wallpaper/wallpaper.jpg" alt="Обои RezeksTuner" width="260">

</td>
</tr>
</table>

### 🔄 Windows Update
- Система остаётся на **Windows 10 22H2**, Windows 11 не предлагается.
- Нет автоматической перезагрузки, пока ты в системе.
- Обновления не раздаются другим ПК (P2P выключен).
- Только уведомления вместо автоустановки и без драйверов из Windows Update *(опции)*.

### 📥 Программы через winget

| Группа | Что ставится |
|---|---|
| 🌐 Браузер | Google Chrome |
| 🎮 Игры | Steam, Visual C++ 2015–2022 (x64/x86), DirectX |
| 💻 Разработка | VS Code, Claude Code, Notepad++ |
| 🎬 Медиа и утилиты | ShareX, 7-Zip, VLC, Spotify |

Каждую группу можно снять галочкой в AME Wizard.

## ⚙️ Опции в AME Wizard

| Страница | Опции | По умолчанию |
|---|---|:---:|
| Программы | Chrome · Игры · Разработка · Медиа | ✅ все |
| Обновления | Только уведомлять · Автоматически | 🔔 уведомлять |
| Удаление | OneDrive · Xbox · Edge · Ножницы → ShareX | ✅ все |
| Система | Гибернация · Высокая производительность · Индексирование · Печать | только гибернация |
| Тема | Тёмная · Светлая | 🌙 тёмная |
| Оформление | Обои · Фиолетовый акцент · Прозрачная панель задач · Курсор | ✅ все |
| Интерфейс | Фиолетовый указатель · Скрытые файлы · Без драйверов из WU | только драйверы |

<details>
<summary><b>📸 Подробнее про замену Ножниц на ShareX</b></summary>

<br>

- «Набросок на фрагменте экрана» (Win+Shift+S) удаляется.
- Классические Ножницы блокируются официальной политикой `DisableSnippingTool`. Системный файл не удаляется, чтобы не ломать `sfc /scannow`.
- Клавиша PrtScn освобождается для ShareX. ShareX запускается вместе с Windows.

| Клавиши | Действие в ShareX |
|---|---|
| <kbd>Ctrl</kbd> + <kbd>PrtScn</kbd> | Снимок области (аналог Ножниц) |
| <kbd>PrtScn</kbd> | Весь экран |
| <kbd>Alt</kbd> + <kbd>PrtScn</kbd> | Активное окно |
| <kbd>Shift</kbd> + <kbd>PrtScn</kbd> | Запись экрана |

Клавиши меняются в ShareX → «Настройки горячих клавиш».

</details>

## 📋 Требования

- Windows 10 22H2 (билд **19045**)
- Интернет (для winget)
- Ноутбук подключён к зарядке
- Нет ожидающих обновлений Windows

> [!WARNING]
> Поддержка Windows 10 закончилась, расширенная поддержка для домашних пользователей (ESU) действовала до октября 2026. Обновления безопасности, скорее всего, больше не приходят. RezeksTuner этого не исправляет.

## 🚀 Установка

1. Скачай **AME Wizard** только с официального сайта [ameliorated.io](https://ameliorated.io).
2. Скачай [`RezeksTuner.apbx`](https://github.com/Rezeks/RezeksTuner/releases/latest) из последнего релиза.
3. Временно выключи **защиту в реальном времени** и **защиту от подделки** в «Безопасность Windows». Этого требует AME Wizard.
4. Перетащи `RezeksTuner.apbx` в AME Wizard, выбери опции и запусти.
5. После перезагрузки **включи защиту от подделки обратно**. Защита в реальном времени включится сама, защита от подделки нет.

> [!TIP]
> Сначала прогони плейбук на виртуальной машине со снимком. Особенно внимательно проверь удаление Edge и установку программ через winget.

> [!NOTE]
> На свежей Windows 10 winget иногда ещё не готов. Тогда программы не установятся, но плейбук продолжит работу и запишет предупреждение в лог. Edge в этом случае не удаляется.

## ↩️ Как откатить

| Что вернуть | Как |
|---|---|
| Всё сразу | Точка восстановления «Before RezeksTuner playbook» (`rstrui.exe`) |
| Удалённые приложения | Microsoft Store |
| Ножницы | Удалить значение `DisableSnippingTool` в `HKLM\SOFTWARE\Policies\Microsoft\TabletPC` |
| Обои, тема, акцент | «Параметры» → «Персонализация» |
| Прозрачная панель задач | Удалить TranslucentTB через «Приложения» |
| Курсор | «Параметры мыши» → «Указатели» → схема «Windows по умолчанию» |
| Edge | Скачать с [microsoft.com/edge](https://www.microsoft.com/edge) и удалить `DoNotUpdateToEdgeWithChromium` в `HKLM\SOFTWARE\Microsoft\EdgeUpdate` |

Ключ `DoNotUpdateToEdgeWithChromium` блокировал только первоначальную раскатку Edge. Гарантии, что Windows Update никогда не вернёт Edge, нет.

## 🛠️ Для разработки

<details>
<summary><b>Структура проекта</b></summary>

```text
RezeksTuner/
├── src/                          ← содержимое .apbx
│   ├── playbook.conf             описание и страницы опций AME Wizard
│   ├── Configuration/
│   │   ├── custom.yml            точка входа, порядок задач
│   │   └── tasks/*.yml           задачи по группам
│   └── Executables/
│       ├── Wallpaper/            обои
│       ├── Cursor/               курсоры OutLier Lightsout v2 (.cur/.ani)
│       ├── APPEARANCE.ps1        обои, акцент, курсор, запуск TranslucentTB
│       ├── SOFTWARE.ps1          установка через winget
│       ├── EDGE.ps1              удаление Edge (с проверкой Chrome)
│       └── ONEDRIVE.cmd          удаление OneDrive
├── validate.py                   проверка структуры и dry-run
└── build.ps1                     сборка dist/RezeksTuner.apbx
```

</details>

Для сборки нужны [7-Zip](https://www.7-zip.org) и Python с PyYAML.

```powershell
python validate.py --list   # все действия по порядку, ничего не выполняется
.\build.ps1                  # проверка и сборка dist\RezeksTuner.apbx
```

`validate.py` проверяет:
- известные AME действия;
- существование файлов из `!task`;
- что каждая опция из YAML объявлена в `playbook.conf`;
- наличие скриптов в `Executables`;
- лимиты опций на странице;
- кодировку и CRLF у скриптов.

Поведение на живой системе он не проверяет: для этого нужна виртуальная машина.

## 🙏 Благодарности

- **Обои:** арт с C.C. из *Code Geass* (© Sunrise). Персонаж принадлежит правообладателям, арт используется в некоммерческом личном проекте. Если ты автор и против, напиши в Issues, и я уберу файл.
- **Курсор:** OutLier Lightsout v2, скачан с [vsthemes.org](https://vsthemes.org/cursors/static/76293-outlier-lightsout-v2.html). Все права у автора набора.
- **[TranslucentTB](https://github.com/TranslucentTB/TranslucentTB)** за прозрачную панель задач.

---

<div align="center">

Сделано для себя · пользуйся на свой страх и риск · ⭐ если пригодилось

</div>
