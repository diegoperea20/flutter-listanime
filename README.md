# Listanime - Flutter application

> A modern Flutter application that replicates the full functionality of the Next.js Listanime project, consuming data from REST APIs.
> 
[web listanime](https://listanime-umber.vercel.app/)

[![Flutter](https://img.shields.io/badge/Flutter-3.10+-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

### [Spanish version](#spanish)

<p align="center">
  <img src="assets/images/home.png" alt="home" width="50%" />
</p>


<p align="center">
  <img src="assets/images/homeScroll.png" alt="homescroll" width="50%" />
</p>

<p align="center">
  <img src="assets/images/insideanime.png" alt="insideanime" width="50%" />
</p>

<p align="center">
  <img src="assets/images/paginationf.png" alt="paginationf" width="50%" />
</p>

<p align="center">
  <img src="assets/images/searchbar.png" alt="searchbar" width="50%" />
</p>



-----

## 📸 Features

- ✨ **Anime List**: Responsive grid with 20 animes per page
- 🔍 **Real-Time Search**: Instant results in dropdown
- 🎯 **Advanced Filters**: Categories, rating, status, order, and name search
- 📱 **Responsive Design**: Adapts to any screen size
- 🎨 **Dark Theme**: Design identical to the original Next.js project
- 📄 **Anime Details**: Complete information with description
- ⚡ **Performance**: Image caching and optimized pagination
- 🛡️ **Error Handling**: Clear messages and retry button

## 🚀 Quick Start

### Prerequisites
- Flutter 3.10 or higher
- Dart 3.0 or higher
- Android Studio or Xcode (optional)

### Installation
```bash
# Clone or navigate to the project directory
cd flutter_listanime

# Get dependencies
flutter pub get

# Run the application
flutter run
```

### Responsive
- **Desktop** (≥1080px): 5 columns
- **Tablet** (≥768px): 4 columns
- **Mobile** (≥480px): 3 columns
- **Small Mobile** (≥320px): 2 columns

## 🔌 APIs Used
```
GET https://listanime-umber.vercel.app/api/listanimes
└─ Gets all animes

GET https://listanime-umber.vercel.app/api/search/<name>
└─ Searches animes by name
```

## 📦 Dependencies
```yaml
dependencies:
  flutter: sdk: flutter
  http: ^1.6.0                    # HTTP requests
  cached_network_image: ^3.3.0    # Image caching
```

## 🎯 Features

### Search
- Real-time search in header
- Results in dropdown with images
- Click on result navigates to details

### Filters
- **Categories**: Multiple selection
- **Rating**: Range from 0 to 10
- **Order**: A-Z, Z-A, value asc/desc
- **Status**: Finished or Active
- **Name Search**: Text field
- **Clear**: Resets all filters

### Pagination
- 20 animes per page
- Navigation with previous/next buttons
- Direct page numbers

### Anime Details
- Large image
- Name, rating, and status
- Categories as tags
- Complete description

## 🛠️ Useful Commands
```bash
# Run in development
flutter run

# Run in release (faster)
flutter run --release

# Build APK
flutter build apk --release

# Build App Bundle (Google Play)
flutter build appbundle --release

# Build for iOS
flutter build ios --release

# Build for Web
flutter build web --release

# Clear cache
flutter clean

# Code analysis
flutter analyze

# View logs
flutter logs
```

### Application freezes
```bash
flutter clean
flutter pub get
flutter run
```

## 📊 Comparison with Next.js

| Aspect | Next.js | Flutter |
|--------|---------|---------|
| **Language** | JavaScript/JSX | Dart |
| **Data** | Local file (db.js) | REST APIs |
| **Platforms** | Web | Android, iOS, Web |
| **Performance** | Good | Excellent |
| **Caching** | No | Yes (images) |

## 🎓 Technologies

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **Material Design 3**: Design system
- **HTTP**: REST requests
- **Cached Network Image**: Image caching

## 🔒 Security

- ✅ HTTPS for all requests
- ✅ Input validation
- ✅ Safe error handling
- ✅ No sensitive data storage

## 📱 Compatibility

- **Android**: 5.0+ (API 21+)
- **iOS**: 11.0+
- **Web**: Chrome, Firefox, Safari, Edge
- **Desktop**: Windows, macOS, Linux

------

## ⚠️ Warning advice

For internet usage on Android, go to the file

```bash
android\app\src\main\AndroidManifest.xml
```

and put

```bash
<uses-permission android:name="android.permission.INTERNET"/>
```

```bash
# example put between this
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET"/>
    <application
```


-----

## ⚠️ Warning advice

A new Flutter project.

1. Create a new Flutter project.
```bash
#flutter create --empty <project_name>
flutter create --empty flutter_listanime
```

2. To use an Android Studio emulator or any other
```bash
flutter emulators
```

3. Run applications
```bash
flutter run
```

---

## 📄 License

This project is under the  License. See the `LICENSE` file for more details.



---

## 👨‍💻 Author

**Diego Ivan Perea Montealegre**

- GitHub: [@diegoperea20](https://github.com/diegoperea20)

----

Created by [Diego Ivan Perea Montealegre](https://github.com/diegoperea20)
---

<footer style="text-align:center; color:#777; margin-top:40px;">
© 2025 Diego Ivan Perea Montealegre
</footer>


----


# Spanish

# Listanime - Aplicación Flutter

> Una aplicación Flutter moderna que replica la funcionalidad completa del proyecto Next.js Listanime, consumiendo datos desde APIs REST.

[web listanime](https://listanime-umber.vercel.app/)

[![Flutter](https://img.shields.io/badge/Flutter-3.10+-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

<p align="center">
  <img src="assets/images/home.png" alt="home" width="50%" />
</p>


<p align="center">
  <img src="assets/images/homeScroll.png" alt="homescroll" width="50%" />
</p>

<p align="center">
  <img src="assets/images/insideanime.png" alt="insideanime" width="50%" />
</p>

<p align="center">
  <img src="assets/images/paginationf.png" alt="paginationf" width="50%" />
</p>

<p align="center">
  <img src="assets/images/searchbar.png" alt="searchbar" width="50%" />
</p>



-----

## 📸 Características

- ✨ **Listado de Animes**: Grid responsivo con 20 animes por página
- 🔍 **Búsqueda en Tiempo Real**: Resultados instantáneos en dropdown
- 🎯 **Filtros Avanzados**: Categorías, rating, estado, orden y búsqueda por nombre
- 📱 **Diseño Responsivo**: Se adapta a cualquier tamaño de pantalla
- 🎨 **Tema Oscuro**: Diseño idéntico al proyecto Next.js original
- 📄 **Detalle del Anime**: Información completa con descripción
- ⚡ **Performance**: Caché de imágenes y paginación optimizada
- 🛡️ **Manejo de Errores**: Mensajes claros y botón de reintentar

## 🚀 Inicio Rápido

### Requisitos Previos
- Flutter 3.10 o superior
- Dart 3.0 o superior
- Android Studio o Xcode (opcional)

### Instalación

```bash
# Clona o navega al directorio del proyecto
cd flutter_listanime

# Obtén las dependencias
flutter pub get

# Ejecuta la aplicación
flutter run
```




### Responsive
- **Desktop** (≥1080px): 5 columnas
- **Tablet** (≥768px): 4 columnas
- **Mobile** (≥480px): 3 columnas
- **Mobile pequeño** (≥320px): 2 columnas

## 🔌 APIs Utilizadas

```
GET https://listanime-umber.vercel.app/api/listanimes
└─ Obtiene todos los animes

GET https://listanime-umber.vercel.app/api/search/<name>
└─ Busca animes por nombre
```

## 📦 Dependencias

```yaml
dependencies:
  flutter: sdk: flutter
  http: ^1.6.0                    # Peticiones HTTP
  cached_network_image: ^3.3.0    # Caché de imágenes
```

## 🎯 Funcionalidades

### Búsqueda
- Búsqueda en tiempo real en el header
- Resultados en dropdown con imágenes
- Click en resultado navega a detalle

### Filtros
- **Categorías**: Selección múltiple
- **Rating**: Rango de 0 a 10
- **Orden**: A-Z, Z-A, valor asc/desc
- **Estado**: Finalizado o Activo
- **Búsqueda por nombre**: Campo de texto
- **Limpiar**: Resetea todos los filtros

### Paginación
- 20 animes por página
- Navegación con botones anterior/siguiente
- Números de página directos

### Detalle del Anime
- Imagen grande
- Nombre, rating y estado
- Categorías como etiquetas
- Descripción completa

## 🛠️ Comandos Útiles

```bash
# Ejecutar en desarrollo
flutter run

# Ejecutar en release (más rápido)
flutter run --release

# Compilar APK
flutter build apk --release

# Compilar App Bundle (Google Play)
flutter build appbundle --release

# Compilar para iOS
flutter build ios --release

# Compilar para Web
flutter build web --release

# Limpiar caché
flutter clean

# Análisis de código
flutter analyze

# Ver logs
flutter logs
```



### La aplicación se congela
```bash
flutter clean
flutter pub get
flutter run
```


## 📊 Comparación con Next.js

| Aspecto | Next.js | Flutter |
|--------|---------|---------|
| **Lenguaje** | JavaScript/JSX | Dart |
| **Datos** | Archivo local (db.js) | APIs REST |
| **Plataformas** | Web | Android, iOS, Web |
| **Performance** | Bueno | Excelente |
| **Caché** | No | Sí (imágenes) |



## 🎓 Tecnologías

- **Flutter**: Framework UI multiplataforma
- **Dart**: Lenguaje de programación
- **Material Design 3**: Sistema de diseño
- **HTTP**: Peticiones REST
- **Cached Network Image**: Caché de imágenes



## 🔒 Seguridad

- ✅ HTTPS para todas las peticiones
- ✅ Validación de entrada
- ✅ Manejo seguro de errores
- ✅ Sin almacenamiento de datos sensibles

## 📱 Compatibilidad

- **Android**: 5.0+ (API 21+)
- **iOS**: 11.0+
- **Web**: Chrome, Firefox, Safari, Edge
- **Desktop**: Windows, macOS, Linux



------

## ⚠️ Consejo de advertencia

Para el uso de internet en Android, vaya al archivo

```bash
android\app\src\main\AndroidManifest.xml
```

y poner

```bash
<uses-permission android:name="android.permission.INTERNET"/>
```

```bash
# example put between this
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET"/>
    <application
```


-----

## ⚠️ Consejo de advertencia

Un nuevo proyecto de Flutter.

1. Crear un nuevo proyecto de Flutter.
```bash
#flutter create --empty <project_name>
flutter create --empty flutter_listanime
```

2. Para usar un emulador de Android Studio o cualquier otro
```bash
flutter emulators
```

3. Run applications
```bash
flutter run
```

---

## 📄 License

This project is under the  License. See the `LICENSE` file for more details.



---

## 👨‍💻 Author

**Diego Ivan Perea Montealegre**

- GitHub: [@diegoperea20](https://github.com/diegoperea20)

----

Created by [Diego Ivan Perea Montealegre](https://github.com/diegoperea20)
---

<footer style="text-align:center; color:#777; margin-top:40px;">
© 2025 Diego Ivan Perea Montealegre
</footer>