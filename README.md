# 💰 FinanceFlow

<p align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?style=for-the-badge\&logo=flutter)

![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge\&logo=dart)

![MockAPI](https://img.shields.io/badge/Backend-MockAPI-orange?style=for-the-badge)

![Provider](https://img.shields.io/badge/State%20Management-Provider-green?style=for-the-badge)

![License](https://img.shields.io/badge/License-Educational-red?style=for-the-badge)

</p>

---

## 📖 Descripción

FinanceFlow es una aplicación móvil desarrollada en Flutter para la gestión de finanzas personales.

Permite registrar ingresos y gastos, visualizar balances en tiempo real, administrar movimientos financieros y consultar estadísticas mediante gráficos dinámicos.

Los datos son almacenados y gestionados a través de una API REST desarrollada con MockAPI.

---

## ✨ Características

✅ Registro de usuarios

✅ Inicio de sesión seguro

✅ Persistencia de sesión con Flutter Secure Storage

✅ Dashboard financiero

✅ Registro de ingresos

✅ Registro de gastos

✅ Balance automático

✅ Edición de movimientos

✅ Eliminación de movimientos

✅ Deslizamiento lateral (Swipe Actions)

✅ Búsqueda en tiempo real

✅ Filtros por categoría

✅ Estadísticas visuales

✅ Gráficos interactivos

✅ Arquitectura organizada y escalable

---

## 🏗️ Arquitectura

```text
lib/
│
├── config/
├── models/
├── providers/
├── services/
├── screens/
├── widgets/
└── main.dart
```

---

## 🛠 Tecnologías Utilizadas

| Tecnología             | Uso                 |
| ---------------------- | ------------------- |
| Flutter                | Desarrollo móvil    |
| Dart                   | Lenguaje principal  |
| Provider               | Gestión de estado   |
| HTTP                   | Consumo de API      |
| MockAPI                | Backend             |
| Flutter Secure Storage | Persistencia segura |
| Flutter Slidable       | Gestos Swipe        |
| FL Chart               | Estadísticas        |

---

## 🌐 API

### Base URL

```text
https://69fccc2e30ad0a6fd1c0292c.mockapi.io
```

### Endpoints

```text
GET    /users
POST   /users

GET    /transactions
POST   /transactions
PUT    /transactions/{id}
DELETE /transactions/{id}
```

---

## 🚀 Instalación

### 1. Clonar repositorio

```bash
git clone https://github.com/SernaJav/financeflow.git
```

### 2. Entrar al proyecto

```bash
cd financeflow
```

### 3. Instalar dependencias

```bash
flutter pub get
```

### 4. Ejecutar aplicación

```bash
flutter run
```

---

## 📱 Funcionalidades Principales

### Dashboard

* Balance total
* Total ingresos
* Total gastos
* Resumen financiero

### Movimientos

* Crear
* Editar
* Eliminar
* Buscar
* Filtrar

### Estadísticas

* Gráfico circular
* Gráfico de barras
* Resumen financiero

### Seguridad

* Inicio de sesión
* Registro de usuarios
* Almacenamiento seguro de sesión

---

## 📷 Capturas

Agrega aquí las capturas de pantalla del proyecto.

```text
assets/screenshots/
```

---

## 👨‍💻 Autor

**Javier Mauricio Serna Osorio**

Ingeniería de Sistemas

---

## 📚 Proyecto Académico

Aplicación desarrollada con fines educativos para la gestión de finanzas personales utilizando Flutter y MockAPI.
