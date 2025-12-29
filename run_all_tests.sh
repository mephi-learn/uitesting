#!/bin/bash

# Скрипт для запуска всех тестов (веб и мобильные)

echo "Запуск веб-тестов..."
mvn test -Dgroups=web

WEB_TESTS_RESULT=$?

echo "Запуск мобильных тестов..."
mvn test -Dgroups=mobile -DappiumServerUrl=http://127.0.0.1:4723 -DdeviceName="emulator-5554"

MOBILE_TESTS_RESULT=$?

echo "Веб-тесты: завершены с кодом $WEB_TESTS_RESULT"
echo "Мобильные тесты: завершены с кодом $MOBILE_TESTS_RESULT"

if [ $WEB_TESTS_RESULT -eq 0 ] && [ $MOBILE_TESTS_RESULT -eq 0 ]; then
    echo "Все тесты успешно выполнены!"
    exit 0
else
    echo "Некоторые тесты завершились с ошибками!"
    exit 1
fi