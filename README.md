<div align="center">
  <h1>⚡ DevOps Automation Matrix ⚡</h1>
  <p><i>Лабораторная работа №4: systemd, bash-скрипты и Ansible</i></p>

  ![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
  ![Ansible](https://img.shields.io/badge/ansible-%231A1918.svg?style=for-the-badge&logo=ansible&logoColor=white)
  ![Python](https://img.shields.io/badge/python-3670A0?style=for-the-badge&logo=python&logoColor=ffdd54)
  ![Bash](https://img.shields.io/badge/GNU%20Bash-4EAA25?style=for-the-badge&logo=GNU%20Bash&logoColor=white)
  ![systemd](https://img.shields.io/badge/systemd-E34F26?style=for-the-badge&logo=linux&logoColor=white)
</div>

---

## 🌌 Об архитектуре
Проект представляет собой автоматизированный процесс развертывания веб-сервиса с применением подхода **Infrastructure as Code (IaC)**. Включает в себя запуск HTTP-сервера на Python, демонизацию процесса через `systemd`, настройку автоматических проверок (healthcheck) и полную автоматизацию конфигурации серверов с помощью Ansible.

## 📂 Структура системы

| Артефакт | Назначение |
| :--- | :--- |
| `site.yml` | Основной Ansible-плейбук для идемпотентного развертывания. |
| `lab4-service.service` | Конфигурация systemd-юнита для управления процессом. |
| `service.sh` | Скрипт запуска статического HTTP-сервера. |
| `lab4-healthcheck.sh` | Скрипт мониторинга состояния сервиса (проверка HTTP 200). |
| `inventory.example.ini` | Шаблон конфигурации хостов (без секретов). |

## ⚙️ Протокол инициализации

```bash
git clone [https://github.com/Prodigysy/lab4-devops.git](https://github.com/Prodigysy/lab4-devops.git)
cd lab4-devops
