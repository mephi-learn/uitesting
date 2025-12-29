# UI Testing (Selenium + Appium)

Автотесты для сайта Wikipedia (Selenium + TestNG) и Android‑приложения Wikipedia (Appium + TestNG).

## Требования
- JDK 11+
- Maven 3.8+
- Браузер (по умолчанию Chrome, поддерживаются Firefox/Edge)
- Для мобильных тестов: Android SDK + эмулятор/устройство, запущенный Appium Server, установленное приложение Wikipedia (`org.wikipedia`)

## Веб-тесты (Selenium)
- Сценарии: английская главная страница, поиск статьи "Selenium (software)", проверка блока Featured article, открытие случайной статьи.
- Запуск только веб-группы:
  ```bash
  mvn test -Dgroups=web
  ```
- Полезные свойства:
  - `-Dbrowser=chrome|firefox|edge`
  - `-DwebBaseUrl=https://en.wikipedia.org`
  
## Мобильные тесты (Appium, Wikipedia Android)
- Сценарии: поиск "Selenium" с проверкой результатов и описаний, открытие статьи "Software testing" из поиска, очистка запроса и проверка, что результаты исчезают.
- Подготовка окружения:
  - Android SDK установлен (`sudo pacman -S android-sdk` для ArchLinux).
  - Переменные окружения:
    ```bash
    export ANDROID_HOME="$HOME/Android/Sdk"  # или /opt/android-sdk в ArchLinux
    export ANDROID_SDK_ROOT="$ANDROID_HOME"
    export PATH="$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator"
    ```
  - Установлен Appium и драйвер UiAutomator2:
    ```bash
    npm install -g appium
    appium driver install uiautomator2
    ```
  - Запустите Appium Server (по умолчанию `http://127.0.0.1:4723`, при необходимости можно указать `/wd/hub`, код попробует оба пути):
    ```bash
    appium --address 127.0.0.1 --port 4723
    ```
    Если порт занят, освободите его (например, `lsof -i :4723` → `kill <pid>`).
  - Запустите эмулятор или подключите устройство.
  - Убедитесь, что приложение Wikipedia установлено. Если приложение отсутствует, скачайте APK и установите:
    ```bash
    # Скачивание последней версии Wikipedia APK (замените URL на актуальный)
    curl -L -o wikipedia.apk "https://releases.wikimedia.org/mobile/android/wikipedia/stable/wikipedia-50564-r-2025-12-15.apk"
    # Установка APK на устройство/эмулятор
    adb install wikipedia-50564-r-2025-12-15.apk
    ```
- Запуск только мобильной группы (пример для эмулятора):
  ```bash
  mvn test -Dgroups=mobile \
    -DappiumServerUrl=http://127.0.0.1:4723 \
    -DdeviceName="emulator-5554"
  ```
- Свойства для мобильных:
  - `-DappiumServerUrl=http://127.0.0.1:4723`
 - `-DdeviceName=emulator-5554` (для эмулятора, запущенного на порту 5554)
  - `-DplatformVersion=16` (опционально)

## Запуск всех тестов
- Для запуска всех тестов (веб и мобильные) используйте команду:
```bash
 ./run_all_tests.sh
```

## Структура проекта
- `src/test/java/com/uitesting/pages/web` — Page Object’ы для веб-версии.
- `src/test/java/com/uitesting/pages/mobile` — Page Object’ы для Android-приложения.
- `src/test/java/com/uitesting/tests/web` — веб-тесты TestNG.
- `src/test/java/com/uitesting/tests/mobile` — мобильные тесты TestNG.
- `src/test/resources/testng.xml` — сьют с группами `web` и `mobile`.

## Примечания
- Драйверы браузеров ставятся автоматически через WebDriverManager; Chrome стартует в maximized.
- Мобильные тесты используют UiAutomator2 и `noReset=true`; онбординг пропускается, если доступна кнопка Skip.
- Все ключевые параметры можно переопределять через системные свойства без правок кода.
