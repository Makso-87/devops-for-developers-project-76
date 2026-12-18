# Деплой Docker-образов с помощью Ansible

[![hexlet-check](https://github.com/Makso-87/devops-for-developers-project-76/actions/workflows/hexlet-check.yml/badge.svg)](https://github.com/Makso-87/devops-for-developers-project-76/actions)

Автоматизация раскатывания контейнеризированного приложения на кластер машин в облаке

Учебный проект Хекслета: https://ru.hexlet.io/programs/devops-for-developers
Как это должно работать: https://asciinema.org/a/v4evn7XjCdou7Yh71IG0ljb0W

## Развёрнутое приложение
https://maksodas.ru/

## Стек

- Docker
- Ansible
- Make

## Требования к системе

Необходимы установленные программы:
- ОС Ubuntu 24 или выше
- Docker с Compose версии 2 и выше
- Ansible версии 2 и выше
- Make версии 4 и выше
- CLI Yandex Cloud версии 1 и выше

## Установка

<!-- Опишите установку: клонирование, зависимости, переменные окружения -->

```bash
git clone https://github.com/Makso-87/devops-for-developers-project-76.git
cd devops-for-developers-project-76
```

## Команды

#### Установка зависимостей  
```bash
make install-deps
```
#### Запуск приложения локально
```bash
make run
```
#### Установка на серверах компонентов, необходимых для запуска приложения  
```bash
make prepare
```
#### Развертывание и запуск приложения на серверах
```bash
make deploy
```
#### Проверка работоспособности приложения снаружи через http
```bash
make check <APP_URL>
```
#### Редактирование зашифрованного файла vault.yml
```bash
make edit-vault
```

## Использование

<!-- Добавьте примеры запуска и запись asciinema — именно это смотрит работодатель -->

---

<details>
<summary>Автоматические тесты Хекслета</summary>

Тесты запускаются на каждый коммит. За запуск отвечает файл `.github/workflows/hexlet-check.yml` — не удаляйте и не переименовывайте ни его, ни репозиторий.

</details>

## О Хекслете

[Хекслет](https://ru.hexlet.io/) — школа программирования: авторские программы обучения с практикой, поддержкой наставников и реальными проектами, которые остаются в резюме. Этот репозиторий — один из таких проектов.
