# Capítulo V: Product Implementation, Validation & Deployment

## 5.1. Software Configuration Management
### 5.1.1. Software Development Environment Configuration
Con el objetivo de garantizar un desarrollo fluido, estandarizado y consistente en todos los miembros del equipo ApexCode, se ha definido el siguiente entorno de desarrollo para la startup EasyPark:

| Actividad                           | Producto           | Propósito / Uso                                                                                            |
| ----------------------------------- | ------------------ | ---------------------------------------------------------------------------------------------------------- |
| Product Management                  | Trello             | Gestión del Product Backlog, planificación de Sprints y seguimiento de tareas.                             |
| Requirements Management             | Miro / UXPRESSIA   | Elaboración de descubrimiento (User persona, Empathy maps, Journey maps) para la definición de requisitos. |
| UX/UI Design                        | Figma              | Diseño de la guía de estilo, prototipos de baja fidelidad (wireframes) y alta fidelidad (mockups).         |
| User Flows & Wireflows              | LucidChart         | Elaboración de Wireflows y Userflows.                                                                      |
| Class Diagrams & Data Base Design   | PlantUML           | Elaboración de diagramas de clases y diseño de base de datos.                                              |
| Software Development (Landing Page) | Visual Studio Code | IDE para el desarrollo de la Landing Page con HTML5, CSS y JS.                                             |
| Version Control                     | Github / Rider     | Alojamiento de repositorios y gestión de versiones aplicando Gitflow y Conventional Commits.               |
| Documentation                       | Markdown           | Documentación del reporte del proyecto.                                                                    |
| Database Management                 | MySQL 8 / MySQL Workbench     | Motor de base de datos relacional y herramienta de administración y consulta.               |
| API Documentation                   | Swashbuckle / Scalar       |  Documento OpenAPI generado por el propio API con Swashbuckle y explorado de forma interactiva mediante Scalar.                                                    |
| Software Development (Web Services) | JetBrains Rider           |  IDE para el desarrollo del RESTful API con C# y ASP.NET Core 10.                                   |
| Containerization                    | Docker Desktop / Docker Compose | Ejecución local de MySQL 8.4 y del RESTful API en contenedores; imagen del API para el despliegue. |
| Automated Testing                   | xUnit / WebApplicationFactory / SQLite en memoria | Pruebas de dominio e integración del RESTful API (`dotnet test`). |
| Cloud Database                      | Aiven for MySQL | Base de datos MySQL remota con TLS para el entorno desplegado. |
| Web Services Hosting                | Render (Docker) | Publicación del contenedor del RESTful API con URL HTTPS. |
| Web Application Hosting             | Firebase Hosting | Publicación de la Web Application compilada con Vite. |

### 5.1.2. Source Code Management
El código fuente del proyecto se gestionará utilizando Git como sistema de control de versiones y GitHub como plataforma de alojamiento, bajo una organización pública. Se adoptará un enfoque estructurado que favorezca la colaboración, la modularidad y el despliegue continuo mediante repositorios independientes para cada componente del sistema.

**Estrategia de Ramas (GitFlow)**

Se implementará un flujo de trabajo basado en GitFlow con el objetivo de garantizar la estabilidad y trazabilidad del desarrollo:

**- main**: Rama principal que contiene únicamente código estable, probado y desplegado en producción. Cada versión liberada deberá estar debidamente etiquetada.

**- develop**: Rama de integración contínua donde se consolidan los avances antes de su liberación a producción.

**- feature** [nombre]: Ramas temporales creadas a partir de develop para el desarrollo de nuevas funcionalidades o User Stories. Una vez finalizadas, se integran nuevamente a develop mediante un Pull Request (PR).

**- hotifx** [nombre]: Ramas destinadas a la corrección de errores críticos detectados en producción (main), que requieren una solución inmediata.


**Convención de Commits (Conventional Commits)**

Para mantener un historial claro, consistente y facilitar la generación automática de changelogs, todos los commits deberán seguir el estándar de Conventional Commits:

**Tipos permitidos**

**-feat**: Nueva funcionalidad
(ej. feat(ordering): add automated order validation policy)

**-fix**: Corrección de errores
(ej. fix(auth): resolve token expiration on mobile devices)

**-docs**: Cambios en documentación
(ej. docs(interviews): update stakeholder interview records)

**-style**: Cambios de formato que no afectan la lógica del código (espacios, indentación, etc.)

### 5.1.3. Source Code Style Guide & Conventions

- **Naming Conventions:**
    - Variables y Métodos: camelCase (ej. `currentTemperature`).
    - Clases e Interfaces: PascalCase (ej. `LaboratoryController`).
    - Constantes: UPPER_CASE (ej. `MAX_GAS_LEVEL`).
    - Archivos CSS/HTML/Componentes: kebab-case (ej. `dashboard-view.component.html`).
    - **C# (RESTful API):** clases, interfaces (prefijo `I`), métodos, propiedades y constantes en PascalCase (ej. `ReservationCommandService`, `IParkingSpotRepository`); variables locales y parámetros en camelCase (ej. `plateNumber`).
    - **JavaScript (Web Application):** variables y funciones en camelCase (ej. `currentReservation`); clases en PascalCase (ej. `AccessMovement`); constantes de módulo en UPPER_CASE.
    - **Archivos Vue, CSS y HTML:** kebab-case (ej. `access-form.vue`, `parking-stay-list.vue`).
    - **Base de datos:** tablas y columnas en `snake_case` y en inglés, según 4.8.
- **Guías de estilo por lenguaje:**
    - C# y ASP.NET Core: Microsoft C# Coding Conventions.
    - JavaScript y Vue 3: Vue Style Guide oficial.
    - HTML/CSS: Google HTML/CSS Style Guide.
- **Organización del código:** cada bounded context se organiza en las capas `Domain`, `Application`, `Infrastructure` e `Interfaces` en el backend, y en `domain`, `application`, `infrastructure` y `presentation` en el frontend.
- **Commits:** Conventional Commits con alcance por bounded context (ej. `feat(reservations): add create reservation endpoint`).
### 5.1.4. Software Deployment Configuration

En esta sección se especifica la configuración y los pasos necesarios para el despliegue de cada uno de los productos que conforman la solución **EasyPark**. Se ha adoptado un enfoque de **Continuous Deployment (CD)** para asegurar que los cambios validados en los repositorios de GitHub se reflejen automáticamente en los entornos de producción mediante **GitHub Actions**.

| Producto | Entorno de despliegue | Pipeline / Herramienta | Estado (AV2) |
|---|---|---|---|
| **Landing Page** | GitHub Pages | GitHub Actions | Desplegado. Pendiente: enlazar *Log in / Sign up* con la Web Application (T3-15) |
| **Web Application (SPA)** | Firebase Hosting | `npm ci`, `npm run build` y `firebase deploy --only hosting --project easypark-5ffb2` | Desplegada: https://easypark-5ffb2.web.app |
| **RESTful Web Services** | Render (ASP.NET Core 10) | Docker, CORS, JWT, migraciones de EF Core y conexion MySQL TLS | Desplegado: https://easypark-backend-qheu.onrender.com |
| **Base de datos** | Aiven for MySQL | Migraciones `20261025150000_InitialCreate` y `20261102000000_ExtendedFeatures`; TLS obligatorio | Servicio accesible desde Render; esquema previsto de 15 tablas |

Consideraciones de los planes gratuitos (consultadas el 25/10/2026): Render suspende el servicio tras 15 minutos sin tráfico y tarda cerca de un minuto en reactivarlo; Aiven puede apagar un servicio gratuito sin actividad y permite encenderlo de nuevo desde su consola; Firebase Spark ofrece 10 GB de almacenamiento y 360 MB/día de transferencia.

## 5.2 Landing Page, Services & Applications Implementation.

En esta sección se describe el proceso de implementación del producto EasyPark, incluyendo el desarrollo, pruebas, documentación y despliegue del Landing Page. Para este avance, se implementó la primera versión del Landing Page, orientada a presentar la propuesta de valor del sistema. El desarrollo se realizó utilizando tecnologías web y GitHub como herramienta de control de versiones.

### 5.2.1 Sprint 1

En esta sección se presenta el avance del Sprint 1 en términos de desarrollo del producto y trabajo colaborativo del equipo. Durante este sprint se realizó la implementación de la primera versión del Landing Page de EasyPark, enfocada en presentar la propuesta de valor del sistema.

Asimismo, se incluyen las evidencias relacionadas con la planificación del sprint, la organización del equipo, el backlog definido, el desarrollo realizado, así como los resultados obtenidos y la colaboración durante el proceso.

#### 5.2.1.1 Sprint Planning 1.
En esta sección se describen los principales acuerdos y definiciones realizadas durante el Sprint Planning del Sprint 1, enfocado en la implementación del Landing Page de EasyPark.

<table>
  <tr>
    <th>Sprint #</th>
    <td>Sprint 1</td>
  </tr>

  <tr>
    <th colspan="2">Sprint Planning Background</th>
  </tr>

  <tr>
    <td>Date</td>
    <td>2026 - 09 - 15</td>
  </tr>

  <tr>
    <td>Time</td>
    <td>17:30</td>
  </tr>

  <tr>
    <td>Prepared By</td>
    <td>Evangelista Ygnacio, Sergio Joaquin</td>
  </tr>

  <tr>
    <td>Attendees (to planning meeting)</td>
    <td>
      Saravia Huaricancha, Arturo Axel; 
      Negrón Muñoz, Cayo Manuel Stefano; 
      Martín Farro, Alexis Sebastián;
      Lucas Córdova, Alvar;
    </td>
  </tr>

  <tr>
    <td>Sprint 1 Review Summary</td>
    <td>
      Durante el Sprint 1 se logró implementar correctamente el Landing Page
      responsive de EasyPark, incluyendo navegación entre secciones, adaptación
      móvil y soporte multilenguaje. Además, el equipo consolidó la estructura
      base del frontend y definió estándares iniciales de trabajo colaborativo
      utilizando GitFlow y Trello para la gestión de tareas.
    </td>
  </tr>

  <tr>
    <td>Sprint 1 Retrospective Summary</td>
    <td>
      El equipo identificó como principal fortaleza la buena distribución de
      tareas y la comunicación constante durante el desarrollo del Sprint 1.
      Sin embargo, se detectaron pequeños retrasos en la integración de
      componentes y validaciones responsive, por lo que para este sprint se
      acordó mejorar la coordinación durante los merges y aumentar la
      frecuencia de revisiones entre integrantes.
    </td>
  </tr>
</table>

#### 5.2.1.2 Aspect Leaders and Collaborators.

En esta sección se define la matriz de liderazgo y colaboración (LACX) del Sprint 1, la cual permite identificar claramente las responsabilidades de cada integrante del equipo en los distintos aspectos del desarrollo.

Para este sprint, los principales aspectos considerados están relacionados con la implementación del Landing Page,incluyendo la estructura visual, navegación entre secciones y adaptación responsive.

Estos aspectos fueron definidos en base a las funcionalidades abordadas en el sprint y permiten organizar de manera eficiente el trabajo del equipo.

| **Team Member (Last Name, First Name)** | **GitHub Username** | **Estructura del Landing Page** | **Navegación entre Secciones** | **Diseño Responsive** |
|---|---|---|---|---|
| Evangelista Ygnacio, Sergio Joaquin | Sergi9017 | C | L | C |
| Saravia Huaricancha, Arturo Axel | thunder053 | L | C | C |
| Negrón Muñoz, Cayo Manuel Stefano | fano1106-n | C | C | C |
| Martín Farro, Alexis Sebastián | axismf | C | C | C |
| Lucas Córdova, Alvar | Alvarl C | C | C | L |

#### 5.2.1.3 Sprint Backlog 1.

El Sprint 1 tuvo como objetivo principal la implementación del Landing Page de EasyPark, permitiendo presentar la propuesta de valor del sistema mediante una interfaz clara, estructurada y accesible.
Para la gestión del Sprint Backlog, se utilizó una herramienta de control de tareas basada en tableros (Trello), donde se organizaron los User Stories y sus respectivos tasks en columnas según su estado de avance.
A continuación, se presenta el tablero correspondiente al Sprint 1 junto con su enlace:
https://trello.com/b/KxGrDhN2/sprintseasypark


| Sprint # | User Story                                         | Work-Item / Task                 | Descripción                                                            | Estimación (Horas) | Assigned To | Status |
|---|----------------------------------------------------|----------------------------------|------------------------------------------------------------------------|---:|---|---|
| Sprint 1 | US-41 Conocer EasyPark                             | Setup Static Proj                | Inicializar el repositorio                                             | 4 | Sergio | Done |
| Sprint 1 | US-42 Conocer beneficios para conductores          | Maquetar sección "For Drivers"   | Crear contenedor y tarjetas interactivas                               | 3 | Arturo | Done |
| Sprint 1 | US-43 Conocer beneficios para administradores      | Maquetar sección "For Operators" | Desarrollar el layout de la sección                                    | 3 | Alvar | Done |
| Sprint 1 | US-44 Conocer funcionalidades principales          | Grid de funcionalidades          | Implementar una cuadrícula responsive                                  | 4 | Alexis | Done |
| Sprint 1 | US-45 Conocer funcionamiento de reservas           | Maquetar "Step-by-step"          | Crear sección de pasos secuenciales que muestran el flujo del conductor | 3 | Cayo | Done |
| Sprint 1 | US-46 Conocer gestión digital para administradores | Vista previa de Dashboard        | Colocar mock-up del panel                                              | 2 | Alexis | Done |
| Sprint 1 | US-47 Conocer integración progresiva con IoT       | Banner informativo               | Implementar bloque destacado que explica la adopción de hardware       | 2 | Sergio | Done |
| Sprint 1 | US-48 Consultar preguntas frecuentes               | Estructurar FAQ                  | Maquetar lista de preguntas                                            | 4 | Cayo | Done |
| Sprint 1 | US-49 Contactar con EasyPark                       | Maquetar footer                  | Añadir información de contacto                                         | 2 | Alvar | Done |
| Sprint 1 | US-50 Acceder a la aplicación web                  | Header / Navbar                  | Implementar la barra de navegación superior                            | 4 | Arturo | Done |
![Backlog - Trello.png](../assets/images/Backlog%20-%20Trello.png)

#### 5.2.1.4 Development Evidence for Sprint Review.

#### 5.2.1.5 Execution Evidence for Sprint Review.

1. Captura de la Landing Page
   ![tb1 Landing Page - Inicio.png](../assets/images/tb1%20Landing%20Page%20-%20Inicio.png)

2. Captura del sección "Quienes somos":
   ![tb1 Landing Page - About us.png](../assets/images/tb1%20Landing%20Page%20-%20About%20us.png)

3. Captura del sección "Beneficios":
   ![tb1 Landing Page - Benefits.png](../assets/images/tb1%20Landing%20Page%20-%20Benefits.png)

4. Captura del sección "Funcionalidades":
   ![tb1 Landing Page - Features.png](../assets/images/tb1%20Landing%20Page%20-%20Features.png)

5. Captura del sección "Reservas":
   ![tb1 Landing Page - Bookings.png](../assets/images/tb1%20Landing%20Page%20-%20Bookings.png)

6. Captura del sección "Precios":
   ![tb1 Landing Page -Pricing.png](../assets/images/tb1%20Landing%20Page%20-Pricing.png)

7. Captura del sección "Technology":
   ![tb1 Landing Page - Technology.png](../assets/images/tb1%20Landing%20Page%20-%20Technology.png)

8. Captura del sección "Nuestro Equipo":
   ![tb1 Landing Page - Our Team.png](../assets/images/tb1%20Landing%20Page%20-%20Our%20Team.png)

9. Captura del sección "Contacto"
   ![tb 1 Landing Page -Contact.png](../assets/images/tb%201%20Landing%20Page%20-Contact.png)

10. Captura del sección "Pie de pagina"
    ![tb1 Landing Page - Footer.png](../assets/images/tb1%20Landing%20Page%20-%20Footer.png)

#### 5.2.1.6 Services Documentation Evidence for Sprint Review.
N/A. Durante el Sprint 1 el esfuerzo de desarrollo se enfocó exclusivamente en la creación del sitio web estático promocional (Landing Page), por lo que aún no se han implementado APIs RESTful ni Endpoints backend que requieran ser documentados a través de Swagger/OpenAPI. Esta documentación se estructurará a partir del Sprint 2.

#### 5.2.1.7 Software Deployment Evidence for Sprint Review.
Para el despliegue continuo (CI/CD) de este Sprint, se configuró el entorno de GitHub Pages conectado directamente al repositorio de GitHub del Landing Page estático, permitiendo publicaciones automáticas y ultra-rápidas con cada PR fusionado en la rama main.:

* Landing Page (Estática): Mantenida y automatizada mediante GitHub Pages. https://upc-pre-202620-1asi0730-8074-apexcode.github.io/easypark-website/

#### 5.2.1.8 Team Collaboration Insights during Sprint.

Todos los miembros del equipo han participado activamente en la implementación de los productos del Sprint 1, lo cual se evidencia mediante los reportes de actividad y contribución del repositorio de GitHub de la organización Apex Code Solutions.

### 5.2.2 Sprint 2

#### 5.2.2.1 Sprint Planning

En esta sección se describen los principales acuerdos y definiciones realizadas durante el Sprint Planning del Sprint 2, enfocado en la implementación del Frontend Web Application de EasyPark.

<table>
  <tr>
    <th>Sprint #</th>
    <td>Sprint 2</td>
  </tr>

  <tr>
    <th colspan="2">Sprint Planning Background</th>
  </tr>

  <tr>
    <td>Date</td>
    <td>2026 - 10 - 04</td>
  </tr>

  <tr>
    <td>Time</td>
    <td>17:30</td>
  </tr>

  <tr>
    <td>Prepared By</td>
    <td>Evangelista Ygnacio, Sergio Joaquin</td>
  </tr>

  <tr>
    <td>Attendees (to planning meeting)</td>
    <td>
      Saravia Huaricancha, Arturo Axel; 
      Negrón Muñoz, Cayo Manuel Stefano; 
      Martín Farro, Alexis Sebastián;
      Lucas Córdova, Alvar;
    </td>
  </tr>

  <tr>
    <td>Sprint 1 Review Summary</td>
    <td>
      Durante el Sprint 1 se logró implementar correctamente el Landing Page
      responsive de EasyPark, incluyendo navegación entre secciones, adaptación
      móvil y soporte multilenguaje. La revisión del AV1 se observó que que la Landing page no manejaba multiidioma, en el BenchMark no se encontraban todos los precios, no se habían colocado Tecnical Stories, no se debían colocar Story Points de 8, tambien realizar una revisión de la BD y separar el capítulo de conclusiones y recomendaciones. 
    </td>
  </tr>

  <tr>
    <td>Sprint 1 Retrospective Summary</td>
    <td>
      El equipo mejoró en cuanto participación y hubo mejor comunicación entre los  miembros. Se acordó que cada integrante lidere un bounded context de la Frontend Application en su propia rama y que las correciones de la AV1 se resuelvan dentro del Sprint 2.
    </td>
  </tr>

<tr>
    <td>Sprint Goal & User Stories</td>
    <td>
      Our focus is on enabling drivers to find and reserve parking spaces and allowing parking operators to register vehicle entries, occupancy and exits.
      We believe it delivers a shorter parking search process to drivers and clearer operational control to independent parking operators.
      This will be confirmed when a driver completes a reservation and the operator can observe the corresponding space status in the dashboard.
    </td>
  </tr>

<tr>
    <td>Sprint 2 Velocity</td>
    <td>
    34
    </td>
  </tr>

<tr>
    <td>Sum of Story Points</td>
    <td>
    34
    </td>
  </tr>

</table>

#### 5.2.2.2 Aspect Leaders and Collaborators
Para el Sprint 2, el liderazgo se distribuyó según los Bounded Contexts definidos en el Design-Level EventStorming. La arquitectura se basa en un monolito modular con un contenedor Frontend en Vue 3 y un Backend RESTful API en ASP.NET Core.


| **Team Member (Last Name, First Name)** | **GitHub Username** | **Profile and Vehicles** | **Notifications** | **Monitoring and Alerts** | **Parking Management** | **Analytics and Reporting** | **Reservations** | **Access Control** |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Evangelista Ygnacio, Sergio Joaquin | Sergi9017 | C | C | C | L | C | C | C |
| Saravia Huaricancha, Arturo Axel | thunder053 | L | C | C | C | C | C | L |
| Negrón Muñoz, Cayo Manuel Stefano | fano1106-n | C | L | C | C | C | C | C |
| Martín Farro, Alexis Sebastián | axismf | C | C | L | C | C | C | C |
| Lucas Córdova, Alvar | Alvarl  | C | C | C | C | L | L | C |

#### 5.2.2.3 Sprint Backlog 2
El Sprint 2 incluye las historias críticas del Product Backlog (Epics 1, 2 y 3) que quedaron en estado To-Do durante el Sprint 1 como se puede observar en el Trello:
https://trello.com/b/KxGrDhN2/sprintseasypark

**Tablero del proyecto en Trello**. El Product Backlog contiene las User Stories y Technical Stories pendientes, y las listas de cada Sprint registran el avance de sus historias.

<table>
  <tr>
    <th>Sprint #</th>
    <td>Sprint 2</td>
  </tr>

  <tr>
    <th> User Story </th>
    <th> </th>
    <th> Work-Item / Task </th>
  </tr>

  <tr>
    <td>Id</td>
    <td>Title</td>
    <td>Description</td>
    <td>Estimation(Hours)</td>
    <td>Assigned To</td>
    <td>Status(To-do/ In-Process / To-Review / Done)</td>
  </tr>

  <tr>
    <td> US-01 </td>
    <td> Buscar Estacionamiento por ubicación </td>
    <td> Como conductor, deseo buscar estacionamientos cercanos a mi destino para evaluar opciones disponibles.</td>
    <td> 6</td>
    <td> Saravia, Arturo</td>
    <td>Done</td>
  </tr>

  <tr>
    <td> US-03 </td>
    <td> Consultar disponibilidad de espacios</td>
    <td> Como conductor, deseo ver la disponibilidad en tiempo real para asegurar que encontraré un lugar libre.</td>
    <td> 5</td>
    <td> Evangelista, Sergio</td>
    <td> Done</td>
  </tr>

  <tr>
    <td> US-11 </td>
    <td> Reservar espacio</td>
    <td> Como conductor, deseo reservar un espacio para tener mayor certeza de encontrar estacionamiento al llegar.</td>
    <td> 8</td>
    <td> Lucas, Alvar</td>
    <td> Done</td>
  </tr>

  <tr>
    <td> US-19 </td>
    <td> Registrar ingreso de vehículo</td>
    <td> Como administrador, deseo registrar el ingreso (check-in) de un vehículo para iniciar el cómputo de su permanencia.</td>
    <td> 6</td>
    <td> Martin, Alexis</td>
    <td> Done</td>
  </tr>

  <tr>
    <td> US-20</td>
    <td> Registrar salida de vehículo</td>
    <td> Como administrador, deseo registrar la salida (check-out) de un vehículo para liberar el espacio utilizado.</td>
    <td> 5</td>
    <td> Negrón, Cayo</td>
    <td> Done</td>
  </tr>

  <tr>
    <td> US-21 </td>
    <td> Consultar ocupación actual</td>
    <td> Como administrador, deseo ver la ocupación de mis zonas (ej. "Zona A - Miraflores: 78%") para monitorear la capacidad.</td>
    <td> 5</td>
    <td> Saravia, Arturo</td>
    <td> Done</td>
  </tr>

  <tr>
    <td> TS-03 </td>
    <td> Servicio de disponibilidad</td>
    <td> Como Developer, deseo un endpoint REST para consultar los espacios libres según la zona.</td>
    <td> 6</td>
    <td> Evangelista, Sergio</td>
    <td> Done</td>
  </tr>

  <tr>
    <td> TS-05 </td>
    <td> Servicio de ingreso de vehículos</td>
    <td> Como Developer, deseo un endpoint POST para registrar el evento de ingreso y cambiar el estado del espacio.</td>
    <td> 6</td>
    <td> Lucas, Alvar</td>
    <td> Done</td>
  </tr>

</table>

![Product Backlog 2.png](../assets/images/Product%20Backlog%202.png)

#### 5.2.2.4 Development Evidence for Sprint Review.

En el Sprint 2 se implementó la primera versión de la Frontend Web Application en el repositorio, con Vue 3, PrimeVue, Pinia, Vue Router, vue-i18n y axios, en JavaScript. El código se organiza por bounded context, y cada uno se divide en las capas domain, application, infrastructure y presentation. Arturo Saravia preparó la base del proyecto.

En el repositorio se aplicaron las correcciones de AV1, como por ejemplo que ahora maneja multiidioma.
![tb1 Landing Page - Inicio.png](../assets/images/tb1%20Landing%20Page%20-%20Inicio.png)
Lading page:
https://upc-pre-202620-1asi0730-8074-apexcode.github.io/easypark-landing/index.html?lang=es

#### 5.2.2.5 Execution Evidence for Sprint Review.

Al cierre del Sprint 2, la Frontend Web Application v1.0.0 se encuentra publicada en: https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp.

La aplicación ofrece una experiencia distinta para cada rol: el operador (administrador) accede a un panel de control donde visualiza reportes y analíticas, supervisa el monitoreo y las alertas, gestiona las instalaciones y registra los accesos; por su parte, el conductor (usuario) cuenta con funcionalidades para buscar estacionamiento, realizar reservaciones, recibir notificaciones, y administrar su perfil junto con sus vehículos registrados. Las vistas que siguen se capturaron con los datos de la API REST simulada (json-server) y en idioma español; la aplicación puede cambiar a inglés desde el selector de idioma gracias al soporte de internacionalización configurado.

#### 5.2.2.6 Services Documentation Evidence for Sprint Review.

Durante este Sprint la Single Page Application consume una API RESTful simulada con json-server, que expone sus recursos bajo el prefijo /api/v1/* siguiendo las convenciones REST. El acceso está protegido mediante un token Bearer emitido por el módulo Identity and Access Management (IAM) durante el inicio de sesión, el cual es adjuntado automáticamente a cada petición por un interceptor de Axios. A continuación se documentan los endpoints implementados y consumidos por los bounded contexts desarrollados en este Sprint:

| **Recurso/Endpoint** | **Bounded Context** | **Verbos HTTP** | **Propósito** |
| :--- | :--- | :--- | :--- |
| /api/v1/authentication/sign-in | IAM | POST | Valida las credenciales y emite el token de sesión del usuario. |
| /api/v1/authentication/sign-up | IAM | POST | Registra una nueva cuenta (conductor u operador). |
| /api/v1/authentication/password | IAM | PUT | Actualiza la contraseña de la cuenta autenticada. |
| /api/v1/profiles | Profiles and Vehicles | GET, POST, PUT | Consulta y gestiona el perfil del conductor u operador. |
| /api/v1/vehicles | Profiles and Vehicles | GET, POST, PUT | Registra y administra los vehículos asociados a un perfil. |

Los demás recursos (parking-facilities, reservations, access-movements, alerts, etc.) se encuentran preconfigurados en la API simulada como contrato de datos para los bounded contexts que se desarrollarán en los siguientes Sprints.

El recorrido de la aplicación es el siguiente:

1.  Sección de Acceso y registro digital ![EasyPark Admin Accesos y registro digital.png](../assets/images/EasyPark%20Admin%20Accesos%20y%20registro%20digital.png)
2.  Sección de registro de usuario ![EasyPark Admin Sign In.png](../assets/images/EasyPark%20Admin%20Sign%20In.png)
3.  Sección de Buscar estacionamiento ![EasyPark Admin Find Parking.png](../assets/images/EasyPark%20Admin%20Find%20Parking.png)
4.  Sección de reservaciones ![EasyPark Admin My reservations.png](../assets/images/EasyPark%20Admin%20My%20reservations.png)
5.  Sección de Notificaciones ![EasyPark Admin Notifications.png](../assets/images/EasyPark%20Admin%20Notifications.png)
6.  Sección de monitoreo y alertas ![EasyPark Admin Monitoreo y alertas.png](../assets/images/EasyPark%20Admin%20Monitoreo%20y%20alertas.png)
7.  Sección de Mi perfil tipo Admin ![EasyPark Admin Mi perfil.png](../assets/images/EasyPark%20Admin%20Mi%20perfil.png)
8.  Sección de Mi perfil tipo Usuario ![EasyPark User My profile.png](../assets/images/EasyPark%20User%20My%20profile.png)
9.  Sección de panel de control ![EasyPark Admin panel Control.png](../assets/images/EasyPark%20Admin%20panel%20Control.png)
10. Sección de Reportes y analítica ![EasyPark Admin Reportes y Analitica.png](../assets/images/EasyPark%20Admin%20Reportes%20y%20Analitica.png)
11. Sección de Registrar accesos ![EasyPark Admin Registrar acceso.png](../assets/images/EasyPark%20Admin%20Registrar%20acceso.png)
12. Sección de Instalaciones ![EasyPark Admin Mis instalaciones.png](../assets/images/EasyPark%20Admin%20Mis%20instalaciones.png)


#### 5.2.2.7 Software Deployment Evidence for Sprint Review.

Frontend Web Application: La aplicación se construye con Vite (npm run build), generando artefactos estáticos optimizados que pueden previsualizarse con npm run preview. El Landing Page del Sprint 1 continúa publicado y automatizado mediante GitHub Pages.

Para el consumo de datos durante este Sprint se utiliza una API REST simulada con json-server (npm run fake-api), que expone los endpoints bajo /api/v1/* e incorpora un middleware de autenticación que emite y valida el token de sesión del módulo IAM. Esto permite validar los flujos de registro, inicio de sesión, gestión de perfil y administración de vehículos de extremo a extremo sin depender aún de infraestructura en la nube.

El despliegue de un backend productivo con base de datos relacional y hosting en la nube está planificado para los siguientes Sprints, una vez que los bounded contexts restantes del equipo estén implementados.

Analíticos de contribución del repositorio con respecto al sprint 2:

![Contribution Sprint2.png](../assets/images/Contribution%20Sprint2.png)

#### 5.2.2.8 Team Collaboration Insights during Sprint.

El equipo mantuvo un ritmo de trabajo organizado, repartiendo la carga por bounded contexts: en este Sprint se completaron IAM y Profiles and Vehicles, mientras los restantes avanzan en paralelo.

* Se respetó una arquitectura basada en Domain-Driven Design, estructurando cada bounded context en las capas domain/model, application, infrastructure y presentation, lo que mantuvo límites claros entre módulos y evitó que un contexto accediera directamente a la lógica de otro.
* Se reutilizaron los tokens de diseño y el preset personalizado de PrimeVue en componentes reutilizables de Vue, lo que permitió construir las vistas del conductor (inicio de sesión, registro y perfil) manteniendo total consistencia visual con el Landing Page desarrollado en el Sprint 1.
* El soporte de internacionalización (español e inglés) y el layout compartido se mantuvieron centralizados para garantizar coherencia en toda la aplicación.

### 5.2.3 Sprint 3

En esta sección se detalla la evolución del proyecto durante el Sprint 3, que marca la transición de la API simulada con json-server hacia un RESTful API real desarrollado en ASP.NET Core 10 con persistencia en MySQL. El alcance comprende los servicios web de Identity and Access Management, Profiles and Vehicles, Parking Management, Reservations y Access Control, así como la incorporación de Monitoring & Alerts, Notifications y Analytics & Reporting. Incluye también la documentación con OpenAPI, la persistencia en MySQL, el despliegue de la aplicación y del backend, y su integración mediante la API.

#### 5.2.3.1 Sprint Planning 3

En esta sección se describen los acuerdos, antecedentes y objetivos establecidos durante la reunión de planificación del Sprint 3.

| Campo | Detalle |
|------|--------|
| **Sprint #** | Sprint 3 |
| **Sprint Planning Background** | La planificación partió del Sprint 2, cuando la aplicación web consumía datos simulados con json-server. Para el Sprint 3 se priorizó implementar el RESTful API en ASP.NET Core, almacenar los datos en MySQL, conectar el frontend a los nuevos servicios y preparar el despliegue y la documentación de la solución. |
| **Date** | 2026-10-20 |
| **Time** | 17:00 |
| **Location** | Reunión virtual |
| **Prepared By** | Martín Farro, Alexis Sebastián |
| **Attendees (Planning Meeting)** | Evangelista Ygnacio, Sergio Joaquin <br> Saravia Huaricancha, Arturo Axel <br> Negrón Muñoz, Cayo Manuel Stefano <br> Martín Farro, Alexis Sebastián <br> Lucas Córdova, Alvar |
| **Sprint 2 Review Summary** | Durante el Sprint 2 se implementó la primera versión de la Frontend Web Application (v1.0.0) con Vue 3, PrimeVue, Pinia, Vue Router y vue-i18n, organizada por bounded context. Se completaron los contextos Identity and Access Management y Profiles and Vehicles, y se aplicaron las correcciones de la AV1. La aplicación consumió una API simulada con json-server, por lo que los datos no persistían en una base de datos real. |
| **Sprint 2 Retrospective Summary** | El equipo mejoró en cuanto participación y hubo mejor comunicación entre los miembros. Se acordó que cada integrante mantenga sus bounded contexts en su propia rama, que se priorice el reemplazo de la API simulada por un RESTful API real y que las correcciones de la TB1 se resuelvan dentro del Sprint 3. |
| **Sprint Goal** | Our focus is on enabling drivers to search, reserve and cancel parking spaces and operators to register entries and exits using persistent information. <br> We believe it delivers consistent availability and reliable access records to drivers and parking operators. <br> This will be confirmed when a reservation is stored in MySQL and the space status changes consistently after vehicle entry and exit through the deployed API. |
| **Value Proposition – Visitors** | Acceso directo desde los botones del Landing Page hacia el registro y el inicio de sesión de la Web Application. |
| **Value Proposition – Users** | Reservas, ocupación e historial de ingresos y salidas que se conservan en una base de datos real, en lugar de datos simulados. |
| **Value Proposition – Developers** | Arquitectura en la nube (Firebase Hosting, contenedor Docker y MySQL remoto) con servicios documentados en OpenAPI. |
| **Sprint Completion Criteria** | Acceso desde el Landing Page al inicio de sesión, persistencia en MySQL en la nube, sin errores de CORS entre la Web Application y el API, y documentación OpenAPI accesible en producción. |
| **User Stories incluidas en el Sprint** | US-50: Acceder a la aplicación web (2) <br> TS-01: Servicio de búsqueda de estacionamientos (5) <br> TS-02: Servicio de detalle de estacionamiento (3) <br> TS-04: Servicio de tarifas (3) <br> US-04: Consultar tarifas (2) <br> US-05: Consultar ubicación (3) <br> TS-08: Servicio de creación de reservas (5) <br> US-17: Validar disponibilidad antes de reservar (3) <br> US-12: Consultar reserva activa (3) <br> TS-09: Servicio de consulta de reservas (3) <br> TS-10: Servicio de cancelación de reservas (5) <br> TS-06: Servicio de salida de vehículos (5) |
| **Sprint 3 Velocity** | 42 Story Points |
| **Sum of Story Points** | 42 Story Points |

#### 5.2.3.2 Aspect Leaders and Collaborators

Durante el Sprint 3, el desarrollo se repartió por módulos del backend y por tareas de integración. La siguiente distribución refleja la implementación registrada en GitHub; las asignaciones iniciales del tablero de Trello se conservan en el Sprint Backlog.

| Integrante | Usuario de GitHub | Responsabilidad principal | Colaboración e integración | Evidencia de commits |
| :--- | :--- | :--- | :--- | :--- |
| Sergio Evangelista | `Sergi9017` | Parking Management: sedes, espacios, servicios, repositorios y controladores | Integración de ramas, ajustes de configuración y URL de la API | `0dd56a4`, `0228484`, `0b3e4c8`, `826a0b3` |
| Stefano Negrón | `Fano1106` / `fano1106-n` | Infraestructura compartida, EF Core, MySQL y migraciones de quince tablas | Pruebas del núcleo compartido, entrevistas y evaluación heurística | `4d9bf0e`, `bd295cf`, `27aec3c`, `82fad59` |
| Alexis Martín | `axismf` | Monitoring & Alerts, Notifications y Analytics & Reporting | Pruebas, configuración de Docker/Render y documentación del informe | `85da43f`, `ee4511c`, `f7ac288`, `7c92df6` |
| Alvar Córdova | `AlvarLC` | IAM y Profiles and Vehicles | Pruebas, integración del frontend con API real y resolución de conflictos | `08e3800`, `4475679`, `412ff28`, `a8da93d` |
| Arturo Saravia | `thunder053` | Reservations y Access Control | Pruebas de integración, configuración de servicios y dependencias | `a853f2e`, `2947f22`, `2478752`, `defd344` |

Los commits de integración pueden incluir trabajo previo de otros integrantes. Por ello se distingue entre autor de un commit de fusión y autor de los cambios implementados. Las evidencias se detallan en 5.2.3.8.
#### 5.2.3.3 Sprint Backlog 3

Las historias del Sprint 3 se descomponen en tareas técnicas. Las horas, responsables y estados corresponden a la planificación del tablero de Trello; las personas que implementaron los servicios se identifican por los commits en las secciones 5.2.3.2 y 5.2.3.8. La asignación de una tarea no equivale necesariamente a la autoría de su código.

**URL del Board:** https://trello.com/b/KxGrDhN2/sprintseasypark
![Sprint 3 - Trello.png](../assets/images/Sprint%203%20-%20Trello.png)

| User Story ID | User Story Title | Story Points | Task ID | Task Title | Description | Estimation (Hours) | Assigned To | Status |
| :--- | :--- | :---: | :--- | :--- | :--- | :---: | :--- | :--- |
| US-50 | Acceder a la aplicación web | 2 | T3-01 | Endpoints de autenticación | Registro e inicio de sesión de cuentas con contraseñas con hash y emisión de JWT con rol. | 4 | Saravia, Arturo | Verificado |
| TS-01 | Servicio de búsqueda de estacionamientos | 5 | T3-02 | Endpoint de búsqueda | Consulta de estacionamientos con filtros por ubicación, disponibilidad y tarifa. | 6 | Evangelista, Sergio | Verificado |
| TS-02 | Servicio de detalle de estacionamiento | 3 | T3-03 | Endpoint de detalle | Consulta de un estacionamiento por su identificador, con respuesta 404 si no existe. | 4 | Evangelista, Sergio | Verificado |
| TS-04 / US-04 | Servicio de tarifas / Consultar tarifas | 5 | T3-04 | Consulta de tarifas | Exposición de la tarifa por hora de cada estacionamiento en los recursos del API. | 5 | Evangelista, Sergio | Verificado |
| US-05 | Consultar ubicación | 3 | T3-05 | Datos de ubicación | Dirección y coordenadas del estacionamiento disponibles para el mapa de la aplicación. | 4 | Negrón, Cayo | Verificado |
| TS-08 | Servicio de creación de reservas | 5 | T3-06 | Endpoint de creación de reservas | Comando de creación de reserva con asignación del espacio y persistencia. | 6 | Lucas, Alvar | Verificado |
| US-17 | Validar disponibilidad antes de reservar | 3 | T3-07 | Validación de disponibilidad | Regla de dominio que rechaza la reserva cuando no hay espacios libres. | 4 | Lucas, Alvar | Verificado |
| US-12 / TS-09 | Consultar reserva activa / Servicio de consulta de reservas | 6 | T3-08 | Consulta de reservas | Consulta de reservas por conductor y de la reserva vigente. | 7 | Martín, Alexis | Verificado |
| TS-10 | Servicio de cancelación de reservas | 5 | T3-09 | Cancelación de reservas | Cancelación de una reserva y liberación del espacio asociado. | 6 | Lucas, Alvar | Verificado |
| TS-06 | Servicio de salida de vehículos | 5 | T3-10 | Endpoint de salida | Registro de la salida, cierre de la permanencia y liberación del espacio. | 6 | Saravia, Arturo | Verificado |
| US-01, US-03, US-11, US-19, US-20, US-21, TS-03, TS-05 | Historias del Sprint 2 | — | T3-11 | Migración a la API real | Disponibilidad, ingreso y ocupación operando sobre el RESTful API en lugar de json-server (sin puntos nuevos). | 6 | Martín, Alexis | Verificado |
| (soporte) | Perfiles y vehículos | — | T3-12 | Endpoints de perfiles y vehículos | Recursos necesarios para asociar el vehículo a la reserva (sin puntos nuevos). | 5 | Saravia, Arturo | Verificado |
| (técnica) | Persistencia y documentación | — | T3-13 | MySQL, migraciones y OpenAPI | Contexto de datos con EF Core, migraciones por bounded context y documentación OpenAPI con Scalar. | 8 | Martín, Alexis | Verificado |
| (técnica) | Integración frontend | — | T3-14 | Conexión de la Web Application | Sustituir la URL de json-server por la del RESTful API y ajustar los assemblers. | 6 | Negrón, Cayo | Verificado |
| (técnica) | Integración Landing | — | T3-15 | Enlaces Landing → Web App | Apuntar los botones de acción del Landing Page a la Web Application. | 2 | Negrón, Cayo | Pendiente |
| (técnica) | Despliegue del API | — | T3-16 | Dockerización y despliegue del API | Dockerfile, variables de entorno y publicación del RESTful API conectado a MySQL en la nube. | 4 | Martín, Alexis | Done |
| (técnica) | Despliegue de la Web Application | — | T3-17 | Despliegue en Firebase Hosting | Build de Vite apuntando a la URL del API y publicacion de la Web Application en Firebase Hosting. | 3 | Negrón, Cayo | Done |
| | **Total** | **42** | | | | **86** | | |

**Estado técnico de las tareas en el AV2.** El estado de Trello lo registra el equipo; la siguiente tabla indica qué existe en el código entregado. *Implementado* significa que el código fuente está escrito y revisado estáticamente; **no** significa compilado, probado ni desplegado (ver 5.2.3.5 y 5.2.3.7).

| Task ID | Resultado en el código | Ubicación |
| :--- | :--- | :--- |
| T3-01 | Implementado: registro, inicio de sesión, cambio de contraseña, BCrypt y JWT con rol | `EasyPark.Platform/Iam` |
| T3-02 / T3-03 / T3-04 / T3-05 | Implementado: búsqueda con filtros (`q`, `maxHourlyRate`, `onlyAvailable`, distancia por `latitude`/`longitude`), detalle con 404, tarifa, dirección y coordenadas, disponibilidad calculada | `EasyPark.Platform/ParkingManagement` |
| T3-06 / T3-07 | Implementado: creación de reserva con asignación del espacio compatible, validación de disponibilidad y control de concurrencia | `EasyPark.Platform/Reservations` |
| T3-08 | Implementado: consulta por conductor, por vehículo, por estado y por id | `EasyPark.Platform/Reservations` |
| T3-09 | Implementado: cancelación con liberación del espacio y vencimiento automático de reservas sin ingreso | `EasyPark.Platform/Reservations` |
| T3-10 | Implementado: salida con cierre de permanencia, cobro y liberación del espacio (además del ingreso) | `EasyPark.Platform/AccessControl` |
| T3-11 / T3-14 | Implementado: la Web Application usa el RESTful API; las reglas de reserva y acceso se ejecutan en el servidor | `src/*/infrastructure`, `src/*/application` |
| T3-12 | Implementado: perfiles y vehículos con reglas de propiedad | `EasyPark.Platform/Profiles` |
| T3-13 | Implementado: EF Core + MySQL, migración inicial, OpenAPI (Swagger UI y vista Scalar) | `EasyPark.Platform/Shared`, `Program.cs` |
| T3-15 | Pendiente: los botones de inicio de sesión y registro de `index.html` llevan a secciones internas de la Landing Page y no a la Web Application | `easypark-landing/index.html` |
| T3-16 | Desplegado en Render: `/health/live` HTTP 200 y `/health/ready` HTTP 200 con `database: connected` | `easypark-backend` y Render |
| T3-17 | Desplegado en Firebase Hosting (42 archivos; `Deploy complete!`); prueba en navegador realizada | `easypark-webapp/firebase.json` y Firebase |

#### 5.2.3.4 Development Evidence for Sprint Review

En el Sprint 3 se implementó la primera versión de los Web Services de EasyPark, **EasyPark Platform**, en C# con ASP.NET Core 10. El código se organiza como un monolito modular con cinco módulos físicos por bounded context core y genérico —`Iam`, `Profiles`, `ParkingManagement`, `Reservations` y `AccessControl`— y un sexto módulo compartido `ExtendedFeatures` que agrupa los tres bounded contexts de soporte (Monitoring and Alerts, Notifications, Analytics and Reporting) y el almacén de sesiones de IAM. Un núcleo compartido (`Shared`) ofrece utilidades comunes (`DomainException`, `Guard`, `IBaseRepository`, `IUnitOfWork`, `AppDbContext`, middleware HTTP). Cada módulo se divide en las capas `Domain` (agregados, objetos de valor, comandos, consultas y contratos de repositorio), `Application` (servicios de comandos y consultas y fachada ACL), `Infrastructure` (configuración de Entity Framework Core y repositorios) e `Interfaces` (controladores REST, recursos y *assemblers*), siguiendo la estructura del proyecto de referencia del curso.

Principales decisiones de implementación:

- **Persistencia:** Entity Framework Core 10 con el proveedor `MySql.EntityFrameworkCore` sobre MySQL 8; quince tablas previstas por dos migraciones de EF Core: ocho iniciales (`20261025150000_InitialCreate`) y siete adicionales (`20261102000000_ExtendedFeatures`); columnas en `snake_case` (ver 4.8.2).
- **Seguridad:** contraseñas con BCrypt, JWT firmado (HS256) con los claims `sub`, `email` y `role`, autorización por rol (`DRIVER`, `OPERATOR_ADMIN`, `OPERATOR_STAFF`) y verificación de propiedad en cada caso de uso.
- **Reglas de negocio en el servidor:** la creación de una reserva asigna y bloquea el espacio en la misma transacción (control de concurrencia optimista en `parking_spots.version`); el registro de un ingreso o una salida valida la reserva, abre o cierra la permanencia, calcula el cobro y actualiza el espacio y la reserva en una sola transacción; las reservas sin ingreso vencen automáticamente.
- **Errores:** respuestas `application/problem+json` con un `code` estable que la Web Application traduce (por ejemplo `no-availability`).
- **Integración:** la Web Application dejó de modificar espacios y reservas desde el navegador y consume los nuevos comandos del API; los módulos de alertas, notificaciones y reportes también tienen implementación de API y frontend en el repositorio integrado; sus flujos completos quedan pendientes de validación funcional.
- **Pruebas:** proyecto `EasyPark.Platform.Tests` con pruebas de dominio y de integración (xUnit y `WebApplicationFactory`).

Repositorio del backend: https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend. Repositorio de la Web Application: https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp

En esta iteración la Web Application deja de depender de json-server para los contextos IAM, Profiles and Vehicles, Parking Management, Reservations y Access Control, y consume el RESTful API. Los datos que el usuario crea se guardan en MySQL.

1. Registro e inicio de sesión de un conductor. ![APP - Home.png](../assets/images/APP%20-%20Home.png)
2. Perfil del conductor y registro de su vehículo. ![APP - PROFILE.png](../assets/images/APP%20-%20PROFILE.png)
3. Búsqueda de estacionamientos con tarifa, ubicación y espacios disponibles. ![APP - Search.png](../assets/images/APP%20-%20Search.png)
4. Creación de una reserva. ![APP - Booking.png](../assets/images/APP%20-%20Booking.png)
5. Detalle de la sede para el operador.![APP - Facilities.png](../assets/images/APP%20-%20Facilities.png)
6. Registro del ingreso: espacio *Ocupado* y permanencia abierta. ![APP - Ocupancy.png](../assets/images/APP%20-%20Ocupancy.png)
7. Registro de la salida: permanencia cerrada con el importe cobrado. ![APP - Monitoring.png](../assets/images/APP%20-%20Monitoring.png)
8. Historial de reservas del conductor . ![APP - Bookings.png](../assets/images/APP%20-%20Bookings.png)

**Video de demostración:** aún no se ha incorporado el enlace de la grabación. Las capturas del sistema y las pruebas técnicas descritas en el informe no sustituyen la demostración de un recorrido completo.

#### 5.2.3.5 Execution Evidence for Sprint Review

En esta entrega se comprobaron la compilación del frontend y la conectividad del API desplegado; los recorridos funcionales se documentan separando resultados observados y pruebas aun no realizadas. Esta distincion impide presentar capturas de interfaz como pruebas de todo el ciclo de reserva.

| Prueba | Ejecucion / evidencia | Resultado |
| :--- | :--- | :--- |
| Compilación de la Web Application | `npm run build` (Vite 8.3.2) | Correcta; 974 modulos transformados |
| Pruebas de contrato API-only | `node --test tests/api-only-contract.test.mjs` | 4/4 correctas: sin json-server, reservas y accesos por API, URL de Render |
| Backend activo | `GET /health/live` | HTTP 200 |
| API y persistencia | `GET /health/ready` | HTTP 200; `{"status":"ready","database":"connected"}` |
| Documentación de servicios | `GET /swagger`, `GET /openapi/v1.json` | HTTP 200 en ambas rutas |
| CORS del frontend publico | Preflight `OPTIONS /api/v1/authentication/sign-in` desde `https://easypark-5ffb2.web.app` | HTTP 204 con `access-control-allow-origin` correcto |
| IAM y perfiles | Registro/inicio de sesion con cuentas nuevas de conductor y operador; consulta/edicion de perfil | Recorrido manual observado desde la Web Application |
| Parking Management | El operador creo la sede `Prueba1`; el conductor la visualizo primero sin espacios y despues con dos espacios libres | Intercambio de datos observado entre roles, con API y MySQL conectados |
| Reservas y control de acceso | Crear/cancelar reserva, entrada/salida, importe y liberacion del espacio | Pendiente de prueba funcional completa; no afirmar verificado |
| Alertas, notificaciones y reportes | Pantallas y servicios disponibles en codigo | Pendiente comprobar ciclo funcional y persistencia |
| Publicacion | `firebase deploy --only hosting --project easypark-5ffb2` | `Deploy complete!`; 42 archivos publicados |

Las imágenes del registro, perfil, búsqueda, instalaciones, reservas y monitoreo aparecen en el sección 5.2.3.4. Son evidencia visual de las pantallas del producto, pero no prueban por sí solas el funcionamiento completo del recorrido. Queda por incorporar la evidencia gráfica específica de `/health/ready` y del historial de despliegues en Firebase y Render. En las capturas deben ocultarse contraseñas, tokens y cadenas de conexión.

**Incidencias no cerradas:** el navegador muestra `Invalid PrimeUI License`, pese a que se incluyo una clave Community en el build; `npm audit` reporto siete vulnerabilidades de severidad alta. Se registran como pendientes para el siguiente ciclo, no como pruebas aprobadas.
#### 5.2.3.6 Services Documentation Evidence for Sprint Review

El contrato de los servicios se documenta con OpenAPI. El propio API genera el documento con Swashbuckle y lo publica en tres vistas:

- Swagger UI: https://easypark-backend-qheu.onrender.com/swagger/index.html
- Documento OpenAPI: https://easypark-backend-qheu.onrender.com/openapi/v1.json
- Vista Scalar del mismo documento: https://easypark-backend-qheu.onrender.com/scalar/v1

![swagger 1.png](../assets/images/swagger%201.png)
![swagger 2.png](../assets/images/swagger%202.png)
![swagger 3.png](../assets/images/swagger%203.png)
![Escalar Api.png](../assets/images/Escalar%20Api.png)

Todos los endpoints usan el prefijo `/api/v1`, JSON en camelCase e identificadores enteros, y requieren `Authorization: Bearer <token>` salvo `sign-up` y `sign-in`. La columna *Estado de pruebas* se completa con los códigos HTTP obtenidos al probar cada endpoint (guía en `docs/06-PRUEBAS.md`).

| Bounded Context | Endpoint | Verbo HTTP | Propósito | Parámetros / cuerpo principal | Respuesta | Estado de pruebas |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| IAM | `/api/v1/authentication/sign-up` | POST | Registra una cuenta `DRIVER` u `OPERATOR_ADMIN` | `email`, `password`, `role` | 201 · 400 · 409 | Endpoint documentado; prueba individual pendiente |
| IAM | `/api/v1/authentication/sign-in` | POST | Valida credenciales y emite el JWT | `email`, `password` | 200 `{id, email, role, token}` · 401 · 403 | Endpoint documentado; prueba individual pendiente |
| IAM | `/api/v1/authentication/password` | PUT | Cambia la contraseña de la cuenta autenticada | `currentPassword`, `newPassword` | 200 · 422 | Endpoint documentado; prueba individual pendiente |
| Profiles and Vehicles | `/api/v1/profiles` | GET, POST | Consulta (`?userAccountId=`) y crea el perfil propio | `firstName`, `lastName`, `phone`, `companyName`, `jobTitle` | 200 · 201 · 409 | Endpoint documentado; prueba individual pendiente |
| Profiles and Vehicles | `/api/v1/profiles/{id}` | GET, PUT | Detalle y actualización del perfil propio | — | 200 · 403 · 404 | Endpoint documentado; prueba individual pendiente |
| Profiles and Vehicles | `/api/v1/vehicles` | GET, POST | Lista por `profileId`, búsqueda por `plateNumber` y registro de vehículos | `plateNumber`, `vehicleType`, `color`, `isDefault` | 200 · 201 · 409 | Endpoint documentado; prueba individual pendiente |
| Profiles and Vehicles | `/api/v1/vehicles/{id}` | GET, PUT | Detalle, actualización, vehículo predeterminado y retiro del perfil | `profileId`, `vehicleType`, `color`, `isDefault` | 200 · 403 | Endpoint documentado; prueba individual pendiente |
| Parking Management | `/api/v1/parking-facilities` | GET, POST | Búsqueda (`q`, `maxHourlyRate`, `onlyAvailable`, `latitude`, `longitude`) y registro de estacionamientos | `name`, `address`, `latitude`, `longitude`, `hourlyRate`, `openTime`, `closeTime` | 200 · 201 · 403 | Endpoint documentado; prueba individual pendiente |
| Parking Management | `/api/v1/parking-facilities/{id}` | GET, PUT | Detalle con tarifa, ubicación y disponibilidad; actualización | — | 200 · 404 | Endpoint documentado; prueba individual pendiente |
| Parking Management | `/api/v1/parking-spots` | GET, POST | Espacios de una sede (`facilityId`) y registro de espacios | `facilityId`, `code`, `level`, `spotType` | 200 · 201 · 409 | Endpoint documentado; prueba individual pendiente |
| Parking Management | `/api/v1/parking-spots/{id}` | GET, PUT | Detalle, edición y cambio manual de estado | `code`, `level`, `spotType`, `status` | 200 · 409 | Endpoint documentado; prueba individual pendiente |
| Reservations | `/api/v1/reservations` | GET, POST | Consulta de reservas y creación con asignación de espacio | `vehicleId`, `parkingFacilityId`, `startAt`, `durationMinutes` | 200 · 201 · 409 | Endpoint documentado; prueba individual pendiente |
| Reservations | `/api/v1/reservations/{id}` | GET, PUT | Detalle y cancelación (`status: CANCELLED`) | `status` | 200 · 409 | Endpoint documentado; prueba individual pendiente |
| Reservations | `/api/v1/reservations/{id}/cancellation` | POST | Cancelación explícita | — | 200 · 409 | Endpoint documentado; prueba individual pendiente |
| Access Control | `/api/v1/access-movements` | GET, POST | Historial por sede y registro de ingreso/salida por placa | `parkingFacilityId`, `plateNumber`, `movementType`, `registrationMethod`, `reservationCode` | 200 · 201 (`COMPLETED`, `REJECTED`, `UNDER_REVIEW`) | Endpoint documentado; prueba individual pendiente |
| Access Control | `/api/v1/access-movements/{id}` | GET, PUT | Detalle y cierre de una revisión (`REJECTED`) | `status`, `note` | 200 · 409 | Endpoint documentado; prueba individual pendiente |
| Access Control | `/api/v1/parking-stays` | GET | Permanencias por sede (`parkingFacilityId`, `open`) | — | 200 | Endpoint documentado; prueba individual pendiente |
| Access Control | `/api/v1/parking-stays/{id}` | GET, PUT | Detalle y reasignación de espacio | `parkingSpotId` | 200 · 409 | Endpoint documentado; prueba individual pendiente |

#### 5.2.3.7 Software Deployment Evidence for Sprint Review

El equipo publico la Web Application en Firebase Hosting y la conecto al RESTful API de Render, con base de datos MySQL remota de Aiven. El enlace a Landing Page se conserva, pero sus botones de acceso deben verificarse directamente. La evidencia final incluye las comprobaciones de salud, CORS, Swagger y el despliegue de Vite en Firebase.

| Producto | Plataforma | Estado observado | URL |
| :--- | :--- | :--- | :--- |
| Landing Page | GitHub Pages | Publicada; los botones de acceso a la Web Application requieren actualización | https://upc-pre-202620-1asi0730-8074-apexcode.github.io/easypark-landing/ |
| Web Application | Firebase Hosting | Nueva compilación publicada; 42 archivos, `Deploy complete!` | https://easypark-5ffb2.web.app/ |
| RESTful Web Services | Render | HTTP 200 en `/health/live`, `/health/ready`, Swagger y OpenAPI; CORS validado | https://easypark-backend-qheu.onrender.com |
| Base de datos | Aiven MySQL | Conexion confirmada desde Render (`database: connected`); dos migraciones definen 15 tablas | No publicar credenciales |

En la defensa se deben mostrar capturas del panel de despliegue y el recorrido completo que pueda demostrarse; no se debe declarar que reservas, entradas, salidas o notificaciones están validadas hasta probarlas. El aviso de licencia PrimeUI sigue pendiente y no afecta la verificación de salud del API.
#### 5.2.3.8 Team Collaboration Insights during Sprint

El trabajo del Sprint 3 se puede seguir en los repositorios de GitHub del backend, la aplicación web y el informe. La figura muestra la actividad de contribución registrada por el equipo.

![Sprint 3 - Contributions.png](../assets/images/Sprint%203%20-%20Contributions.png)

A continuación se relacionan los principales aportes con commits específicos. La autoría corresponde al historial de Git y, en el caso de las fusiones, identifica la integración del trabajo sin atribuir al autor del merge todo el código incorporado.

| Integrante | Repositorio | Aporte documentado | Commits |
| :--- | :--- | :--- | :--- |
| Sergio Evangelista | Backend | Agregados y servicios de Parking Management, repositorios, recursos y controladores REST | [`0dd56a4`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/0dd56a4), [`361b527`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/361b527), [`0228484`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/0228484) |
| Sergio Evangelista | Backend y Web Application | Integración de funcionalidades, restauración del núcleo compartido y configuración del API | [`0b3e4c8`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/0b3e4c8), [`b3d2533`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/b3d2533), [`826a0b3`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/826a0b3) |
| Stefano Negrón | Backend | Estructura inicial, núcleo compartido, persistencia y migraciones para quince tablas | [`4d9bf0e`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/4d9bf0e), [`b016fca`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/b016fca), [`bd295cf`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/bd295cf) |
| Stefano Negrón | Backend e informe | Pruebas del núcleo compartido, evaluación heurística y registro de entrevistas | [`27aec3c`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/27aec3c), [`82fad59`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/82fad59), [`e5a9e08`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/e5a9e08) |
| Alexis Martín | Backend | Modelos, servicios REST y pruebas de monitoreo, alertas, notificaciones y reportes | [`85da43f`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/85da43f), [`ee4511c`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/ee4511c), [`b9cc923`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/b9cc923) |
| Alexis Martín | Backend e informe | Configuración de despliegue, documentación de servicios, esquema de datos y evidencias de Sprint 3 | [`f7ac288`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/f7ac288), [`3c9ac35`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/3c9ac35), [`7c92df6`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/7c92df6) |
| Alvar Córdova | Backend | Dominio IAM, autenticación JWT, perfiles, vehículos, persistencia y pruebas | [`daff530`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/daff530), [`08e3800`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/08e3800), [`4475679`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/4475679), [`c3e97d6`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/c3e97d6) |
| Alvar Córdova | Web Application | Integración API-only del frontend, pruebas de contrato y resolución de conflictos de integración | [`412ff28`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/412ff28), [`a5bf352`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/a5bf352), [`a8da93d`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/a8da93d) |
| Arturo Saravia | Backend | Dominio y API de Reservations y Access Control, persistencia de movimientos y permanencias | [`a853f2e`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/a853f2e), [`b3e5012`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/b3e5012), [`2947f22`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/2947f22) |
| Arturo Saravia | Backend | Pruebas de integración, comprobaciones del API y corrección de dependencias | [`2478752`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/2478752), [`9df8cd7`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/9df8cd7), [`defd344`](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/defd344) |

La distribución por componentes permitió desarrollar varios servicios de forma paralela. La integración posterior exigió conciliar contratos, dependencias y archivos compartidos; el historial de commits conserva esos cambios. Las tareas asignadas en Trello se revisan junto con estos registros para distinguir lo planificado de lo implementado.

### 5.2.4 Sprint 4

#### 5.2.4.1 Sprint Planning 4
Para el desarrollo del cuarto sprint, el equipo se enfoca en las épicas finales del sistema: Supervisión, Alertas, Notificaciones y Reportes / Analítica, consolidando los componentes avanzados del backend y su integración completa con la aplicación web.
| Campo | Detalle |
| :--- | :--- |
| **Sprint #** | Sprint 4 |
| **Sprint Planning Background** | Reunión de planificación técnica para definir los entregables de supervisión remota, alertas, analítica de reportes y notificaciones del sistema. |
| **Date** | 2026-11-25 |
| **Time** | 17:00 |
| **Location** | Reunión virtual |
| **Prepared By** | Martín Farro, Alexis Sebastián |
| **Attendees (Planning Meeting)** | Evangelista Ygnacio, Sergio Joaquin <br> Saravia Huaricancha, Arturo Axel <br> Negrón Muñoz, Cayo Manuel Stefano <br> Martín Farro, Alexis Sebastián <br> Lucas Córdova, Alvar |
| **Sprint 3 Review Summary** | Durante el Sprint 3 se realizó con éxito la transición desde la API simulada (`json-server`) hacia el RESTful API real desarrollado en ASP.NET Core 10 con persistencia en MySQL 8, abarcando los bounded contexts de IAM, Profiles and Vehicles, Parking Management, Reservations y Access Control. |
| **Sprint 3 Retrospective Summary** | El equipo mantuvo una sólida colaboración mediante GitFlow y la separación por bounded contexts. Como áreas de mejora, se priorizó optimizar el rendimiento de las transacciones concurrentes en reservas y asegurar la cobertura completa de pruebas unitarias y de integración antes del despliegue final. |
| **Sprint Goal** | Our focus is on providing parking operators with occupancy monitoring, alert resolution and reports, and drivers with reservation and access notifications. <br> We believe it delivers timely operational visibility to parking operators and clearer reservation and access status to drivers. <br> This will be confirmed when an operator consults occupancy, resolves an alert and generates a report, and a driver receives reservation and access notifications in a documented end-to-end scenario. |
| **Sprint 1 Velocity** | 10 Story Points |
| **Sprint 2 Velocity** | 32 Story Points |
| **Sprint 3 Velocity** | 42 Story Points |
| **Sprint 4 Velocity** | Capacidad acordada no consignada en el registro de planificación; no se infiere a partir del alcance. |
| **Sum of Story Points** | 39 Story Points (11 User Stories distintas del Product Backlog) |

---
#### 5.2.4.2 Aspect Leaders and Collaborators
Matriz de liderazgo y colaboración (LACX) para el Sprint 4:

| Team Member (Last Name, First Name) | GitHub Username | Monitoring and Alerts | Notifications | Analytics and Reporting | Access Control / Supervisión | Profile / Reservations |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| Evangelista Ygnacio, Sergio Joaquin | Sergi9017 | C | C | L | C | C |
| Saravia Huaricancha, Arturo Axel | thunder053 | C | C | C | C | L |
| Negrón Muñoz, Cayo Manuel Stefano | fano1106-n | C | L | C | C | C |
| Martín Farro, Alexis Sebastián | axismf | L | C | C | C | C |
| Lucas Córdova, Alvar | Alvarl | C | C | C | L | C |
#### 5.2.4.3 Sprint Backlog 4
El backlog del Sprint 4 cubre las tareas técnicas y de desarrollo para las epics finales de supervisión, alertas, notificaciones y analítica.

**Trello Link:** [Tablero Sprints_EasyPark](https://trello.com/b/KxGrDhN2/sprintseasypark)
![Sprint 4 - Capture - Trello.png](../assets/images/Sprint%204%20-%20Capture%20-%20Trello.png)

| User Story ID | User Story Title | Work-Item / Task ID | Work-Item / Task Title | Description | Estimation (Hours) | Assigned To | Status |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: |
| US-29 | Recibir alerta por permanencia | T4-01 | Lógica y alertas de permanencia | Generar alertas automáticas en backend cuando un vehículo excede el tiempo contratado o de tolerancia. | 5 | Alexis Martín | Done (backend) |
| US-30 / US-31 | Consultar y resolver alertas | T4-02 | Módulo de gestión de alertas | Endpoints REST para listar alertas activas por sede y permitir al operador marcarlas como resueltas. | 6 | Alvar Córdova | Done (backend) |
| US-35 | Supervisar estacionamiento remotamente | T4-03 | Dashboard de supervisión remota | Implementar vistas y endpoints para supervisar el estado actual de los espacios y sectores en tiempo real. | 6 | Alvar Córdova | To-Review (interfaz) |
| US-36 / US-37 | Notificaciones de tiempo restante y vencimiento | T4-04 | Servicio de notificaciones | Desarrollar el servicio backend para programar y enviar avisos de tiempo restante y vencimiento de reserva. | 6 | Alexis Martín | To-Review (tiempo restante) |
| US-32 / US-33 | Reportes de ocupación y movimientos | T4-05 | Módulo de analítica y reportes | Crear endpoints y componentes gráficos para consultar reportes históricos de ocupación y flujos de vehículos. | 7 | Sergio Evangelista | To-Review (interfaz) |
| US-18 | Consultar datos de la reserva | T4-06 | Detalle ampliado de reserva | Exponer información detallada y estados históricos de las reservas para el panel del conductor. | 4 | Arturo Saravia | To-Review (detalle en la interfaz) |
| US-38 / US-40 | Confirmación de ingreso y recordatorio | T4-07 | Integración de avisos operativos | Automatizar avisos de confirmación al registrar ingresos y recordatorios previos a la hora de reserva. | 5 | Cayo Negrón | To-Review (recordatorio previo) |
Los estados del backlog distinguen la implementación documentada y la validación del backend de la comprobación integral de la interfaz. Los estados de cierre se sustentan en las [evidencias técnicas del Sprint 4](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/tree/main/docs/evidencias/sprint4); los requisitos parcialmente verificados no se contabilizan como historias terminadas.

**Interpretación de los estados:** Done (backend) corresponde al alcance técnico del Work-Item, sustentado en las pruebas del servicio; To-Review identifica una implementación o un contrato que todavía requiere comprobar los criterios de aceptación de la interfaz o el aviso específico. No equivale a una certificación de todas las User Stories del Sprint.

#### 5.2.4.4 Development Evidence for Sprint Review

En el Sprint 4 se consolidó y extendió la plataforma de Web Services de EasyPark (**EasyPark Platform**), desarrollada en C# con ASP.NET Core 10. El código se organiza bajo una arquitectura de monolito modular que inició en el ciclo anterior con cinco *bounded contexts* —`Iam`, `Profiles`, `ParkingManagement`, `Reservations` y `AccessControl`— y se extendió en esta iteración incorporando los tres contextos restantes: **`MonitoringAlerts`**, **`Notifications`** y **`AnalyticsReporting`**, además del núcleo transversal compartido (`Shared`).

La organización del backend aplica las siguientes responsabilidades de capa, con componentes compartidos en los módulos transversales:
* **Domain:** Agregados, entidades, objetos de valor, comandos, consultas y contratos de repositorio.
* **Application:** Servicios de aplicación (comandos y consultas) y fachadas Anti-Corruption Layer (ACL) para la comunicación desacoplada entre contextos.
* **Infrastructure:** Configuración de persistencia con Entity Framework Core 10 sobre MySQL 8 y repositorios concretos.
* **Interfaces:** Controladores REST (`/api/v1/*`), recursos (DTOs) y *assemblers* de transformación.

**Principales implementaciones del Sprint 4:**
* **Monitoreo y Alertas (`MonitoringAlerts`):** Reglas automáticas de detección de excedencia de tiempo de permanencia y endpoints para listar y resolver alertas operativas por sede.
* **Notificaciones (`Notifications`):** Notificaciones automáticas de reserva confirmada, cancelada y vencida, de ingresos y salidas y de alertas; los avisos de tiempo restante y recordatorio previo se mantienen en el alcance por comprobar según sus criterios de aceptación.
* **Reportes y Analítica (`AnalyticsReporting`):** Consultas y métricas de ocupación por estacionamiento, movimientos, estancias e ingresos, calculadas a partir de los datos persistidos.
* **Internacionalización y Seguridad:** Soporte de mensajes de error estandarizados bajo RFC 7807 (`application/problem+json`) con localización mediante cabecera `Accept-Language` (`es` / `en`) y autenticación Bearer JWT.
![Sprint 4 - Capture - Database Connected .jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Database%20Connected%20.jpeg)
![Sprint 4 - Capture - Easypark API.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Easypark%20API.jpeg)

El backend agrupa las capacidades de Monitoring and Alerts, Notifications y Analytics and Reporting en `ExtendedFeatures`. Los ocho límites conceptuales del dominio no implican ocho proyectos ni ocho servicios desplegados. La estructura física se describe en el Capítulo IV y en el [repositorio del backend](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend).

<!-- tb2-product-commits:start -->
**Historial de implementación de los productos del Sprint 4**

La tabla identifica los commits de los repositorios de producto en las ramas consultadas. La rama indica dónde se encuentra integrado el cambio, no la rama feature en la que se originó.

| Repository | Branch | Commit Id | Commit Message | Commit Message Body | Committed on (Date) |
| --- | --- | --- | --- | --- | --- |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [4f8b05cb](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/4f8b05cbab8aa3e2f9fa6e3f32876dc7a821f3f1) | fix(webapp): restore PrimeUI license option | PrimeVue 5 always verifies a license, so removing the option made the 'Invalid PrimeUI License' banner appear. Read the key again from VITE_PRIME_UI_LICENSE_KEY, to be set in an untracked .env.local. | 2026-12-02 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing) | `main` (contiene el commit) | [79259857](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing/commit/792598578241c43be43f534e4a474e12875a74e1) | feat(js): update product video URL for autoplay | — | 2026-12-02 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [e3fb5f69](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/e3fb5f69d19e03bcd6049c407050f6944ff00534) | docs(webapp): rewrite README for API-only real backend | Remove the obsolete json-server / fake-api instructions, document the real backend configuration, all bounded contexts and the Firebase deployment. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [a499f0f5](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/a499f0f54f60b1bbd3268bfd33e7bbe0b40abcb5) | feat(map): integrate real OpenStreetMap map with geolocation | Add a reusable FacilityMap component built on Leaflet + OpenStreetMap (no API key required) and use it in the driver search (home) and the parking detail view, replacing the previous simulated gradient maps. Includes a 'locate me' control using the browser Geolocation API. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [a1ff8151](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/a1ff8151f9a31d1c2f9a9578e1a164af48a469dc) | fix(a11y): label search inputs and sync html lang with locale | Add accessible labels to the facility and access search inputs, hide their decorative icons from assistive tech, and keep the document lang attribute in sync with the active locale. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [62acb70c](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/62acb70c9584e34d718b39aa6fbc2b8e4c718e36) | fix(webapp): remove invalid PrimeUI license and login 'or' divider | Drop the license option from the PrimeVue config (all components used are free core, so the empty key in production triggered the 'Invalid PrimeUI License' banner) and remove the unused license env var. Remove the meaningless 'or' divider that sat between the login form and the sign-up link with no alternative sign-in method. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [5cb4f4f6](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/5cb4f4f61b757ee429f7a72cbe2139df9f46eea8) | i18n(locales): add map, legal, footer and sign-up terms strings | Add English and Spanish strings for the map, legal pages, footer and sign-up terms notice, and remove the obsolete login divider key. Both locales stay at full parity. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [54c8a8d6](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/54c8a8d66a519fa3c0b52fe7193d6405bef26406) | chore(deps): fix npm audit vulnerabilities and add leaflet | Run npm audit fix (7 high severity vulnerabilities to 0) and add leaflet for the real map integration. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp) | `main` (contiene el commit) | [0f8b3379](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/0f8b3379915c69a482f0a4b0ef22bc7b9f01810e) | feat(legal): add terms of service and privacy policy pages | Add a shared legal document view with public routes for terms and privacy, a site footer linking to them, and an acceptance notice with links on the sign-up form. | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend) | `main` (contiene el commit) | [a58c3d69](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/a58c3d6900c7c9d05978e157a55bce9129dbb0aa) | feat(sprint4): alertas y notificaciones automáticas, i18n es/en, documentación Scalar, dependencias seguras y evidencias | — | 2026-11-30 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing) | `main` (contiene el commit) | [e6877fac](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing/commit/e6877fac2a9060ee57a2758f925742394a2a3f12) | feat(js): update product video URL for autoplay | — | 2026-11-14 |
| [upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing) | `main` (contiene el commit) | [0d01b70b](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing/commit/0d01b70b42e0f821d69874ccce32b4ea4ae5a145) | feat(js): add team video URL for autoplay | — | 2026-11-14 |
<!-- tb2-product-commits:end -->

#### 5.2.4.5 Execution Evidence for Sprint Review

Durante el Sprint 4 se integraron los servicios del RESTful API en ASP.NET Core 10 con la Web Application en Vue 3. Las capturas representan vistas de los productos publicados y la verificación técnica del backend se sustenta en las pruebas automatizadas y los recorridos registrados con MySQL. La validación de cada criterio de aceptación en la interfaz se considera por separado.

**Capturas del producto y funcionalidades representadas:**
1. **Inicio de Sesión y Roles (`IAM`):** Autenticación unificada con redirección automática según rol (`Driver` o `Administrator`) y soporte bilingüe (ES/EN).
   ![Sprint 4 - Capture - Sign in.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Sign%20in.jpeg)
2. **Búsqueda y Detalle de Estacionamientos (`ParkingManagement`):** Visualización interactiva en mapa (Leaflet / OpenStreetMap) con filtrado por zona, disponibilidad y tarifas por hora, además de vista comparativa de sedes (*EasyPark Barranco*, *Miraflores*, *San Isidro*).
   ![Sprint 4 - Capture - Buscar Estacionamientos.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Buscar%20Estacionamientos.jpeg)
   ![Sprint 4 - Capture -  Find Parking .jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20%20Find%20Parking%20.jpeg)
   ![Sprint 4 - Capture - Parking Details.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Parking%20Details.jpeg)
3. **Centro de Notificaciones del Conductor (`Notifications`):** Bandeja de notificaciones con conteo de mensajes recibidos/no leídos y categorización por eventos (*Reserva confirmada*, *Recordatorio*, *Tiempo restante*, *Reserva vencida*, *Confirmación de ingreso/salida* y *Alerta de permanencia*).
   ![Sprint 4 - Capture - Notifications.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Notifications.jpeg)
4. **Panel de Control Administrativo (`AnalyticsReporting` & `MonitoringAlerts`):** Dashboard ejecutivo en tiempo real que muestra ocupación total, ingresos del día, alertas activas, espacios libres y desglose de ocupación por zona.
   ![Sprint 4 - Capture - Panel de control.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Panel%20de%20control.jpeg)
5. **Políticas de Privacidad y Cumplimiento:** Vista legal integrada con detalles sobre tratamiento de datos, geolocalización y cifrado de credenciales.
   ![Sprint 4 - Capture - Privacy Policy.jpeg](../assets/images/Sprint%204%20-%20Capture%20-%20Privacy%20Policy.jpeg)

**Resultados registrados de verificación técnica del backend.** Los registros del Sprint 4 corresponden a pruebas automatizadas y a un entorno de ejecución con MySQL. No se extrapolan estos resultados a todas las interacciones de la interfaz ni a una prueba independiente en Render.

| Verificación | Resultado registrado | Evidencia |
| --- | --- | --- |
| Pruebas unitarias y de integración | 79/79 aprobadas | [pruebas-automatizadas.txt](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/evidencias/sprint4/pruebas-automatizadas.txt) |
| Recorrido E2E con MySQL 8 | 46 comprobaciones aprobadas | [e2e-mysql-flujo-completo.txt](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/evidencias/sprint4/e2e-mysql-flujo-completo.txt) |
| Persistencia tras reinicio | 9/9 comprobaciones aprobadas | [e2e-mysql-persistencia-reinicio.txt](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/evidencias/sprint4/e2e-mysql-persistencia-reinicio.txt) |
| Migraciones | 2 migraciones; 15 tablas de negocio y una de historial | [validación-migraciones.txt](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/evidencias/sprint4/validacion-migraciones.txt) |
| Auditoría NuGet | 0 paquetes vulnerables reportados tras correcciones | [dependencias-vulnerables.txt](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/evidencias/sprint4/dependencias-vulnerables.txt) |

La [memoria de evidencias del Sprint 4](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/tree/main/docs/evidencias/sprint4) registra la corrección de dos vulnerabilidades altas de dependencias, la validación de las migraciones, el aislamiento de usuarios por propiedad y rol, y la evaluación automática de alertas. La [revisión de dependencias](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/SECURITY-DEPENDENCIES.md) detalla las actualizaciones efectuadas.

#### 5.2.4.6 Services Documentation Evidence for Sprint Review
El contrato completo de los ocho *bounded contexts* se encuentra documentado mediante OpenAPI 3.0.4 y publicado interactivamente a través de **Scalar** en producción:

* **Documentación Interactiva Scalar:** `https://easypark-backend-qheu.onrender.com/scalar/v1`
* **Health Check de Base de Datos:** `https://easypark-backend-qheu.onrender.com/health/ready` (Respuesta de disponibilidad esperada: `{"status":"ready","database":"connected"}`)

| Bounded Context | Endpoint Base | Verbos HTTP | Propósito y Acciones Implementadas |
| :--- | :--- | :--- | :--- |
| **IAM & Sessions** | `/api/v1/authentication` | POST, PUT | Registro, inicio de sesión con emisión de JWT y gestión de sesiones/contraseñas. |
| **Profiles and Vehicles** | `/api/v1/profiles`, `/api/v1/vehicles` | GET, POST, PUT | Gestión del perfil de conductor/operador y administración de vehículos por placa. |
| **Parking Management** | `/api/v1/parking-facilities`, `/api/v1/parking-spots` | GET, POST, PUT | Búsqueda georreferenciada, detalle de sedes, tarifas y gestión de espacios. |
| **Reservations** | `/api/v1/reservations` | GET, POST, PUT | Creación de reservas con bloqueo de espacio, consulta activa y cancelación. |
| **Access Control** | `/api/v1/access-movements`, `/api/v1/parking-stays` | GET, POST, PUT | Registro de ingresos/salidas por placa, gestión de estancias y reasignación de espacios. |
| **Monitoring and Alerts** | `/api/v1/alert-rules`, `/api/v1/alerts` | GET, POST, PUT | Consulta de alertas activas por sede y resolución de incidencias de permanencia. |
| **Notifications** | `/api/v1/notifications`, `/api/v1/notification-templates` | GET, POST, PUT | Listado de notificaciones del usuario, filtrado por no leídas y marcado como leído. |
| **Analytics and Reporting** | `/api/v1/occupancy-metrics`, `/api/v1/reports` | GET, POST, PUT | Métricas consolidadas de ocupación en tiempo real, ingresos y reportes operativos. |

El [inventario de 61 operaciones HTTP](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/API-ENDPOINTS.md) identifica métodos, rutas, autenticación y resultados. La renovación de sesión utiliza `/api/v1/sessions/refresh`. Los registros de acceso devuelven un movimiento persistido cuyo `status` determina si se autorizó, rechazó o envió a revisión el acceso; HTTP 201 no implica necesariamente ingreso autorizado.

<!-- tb2-api-contracts:start -->
**Sintaxis, parámetros y resultados de las operaciones**

Las 61 operaciones siguientes corresponden al inventario de contratos de los ocho contextos, según la documentación técnica del repositorio y el registro E2E con MySQL. Los ejemplos describen resultados documentados; el inventario íntegro de operaciones, esquemas de cuerpo y códigos de respuesta se encuentra en OpenAPI y en API-ENDPOINTS.md.

| Bounded Context | HTTP y sintaxis de llamada | Parámetros y cuerpo | Autenticación | Acción | Responses | Ejemplo / significado del response |
| --- | --- | --- | --- | --- | --- | --- |
| IAM | POST /api/v1/authentication/sign-in | JSON: email, password | Sin JWT inicial | Autenticación | 200; 401; 403 | 200: token de acceso; 401: credenciales incorrectas |
| IAM | POST /api/v1/sessions/refresh | Refresh token según esquema OpenAPI | Sin JWT inicial | Rotación de sesión | 200; 401 | 200: nuevos tokens; 401: reutilización rechazada |
| Profiles and Vehicles | GET /api/v1/profiles | userAccountId (opcional) | Bearer JWT | Perfil propio | 200 | 200: lista del perfil de la cuenta autenticada |
| Profiles and Vehicles | GET /api/v1/vehicles | profileId o plateNumber | Bearer JWT | Vehículos autorizados | 200 | 200: lista filtrada por perfil o placa |
| Parking Management | GET /api/v1/parking-facilities?q=...&onlyAvailable=true | q, maxHourlyRate, onlyAvailable, latitude, longitude (opcionales) | Bearer JWT | Búsqueda de sedes | 200 | 200: sedes visibles al rol con disponibilidad |
| Parking Management | GET /api/v1/parking-spots?facilityId={id} | facilityId (opcional) | Bearer JWT | Estado de espacios | 200 | 200: lista de espacios y estados |
| Reservations | POST /api/v1/reservations | JSON según esquema OpenAPI de creación | Bearer JWT | Crear reserva | 201; 409 | 201 CONFIRMED; 409 no-availability |
| Reservations | POST /api/v1/reservations/{id}/cancellation | id (ruta) | Bearer JWT | Cancelar reserva | 200; 409 | 200: estado CANCELLED si procede |
| Access Control | POST /api/v1/access-movements | JSON según esquema OpenAPI; placa y tipo de movimiento | Bearer JWT | Registrar acceso | 201 | 201: COMPLETED, REJECTED o UNDER_REVIEW |
| Access Control | GET /api/v1/parking-stays?open=true | open (opcional) | Bearer JWT | Consultar permanencias | 200 | 200: permanencias visibles del operador |
| Monitoring and Alerts | GET /api/v1/alerts?status=ACTIVE | parkingFacilityId, status (opcionales) | Bearer JWT | Consultar alertas | 200 | 200: lista de alertas filtradas |
| Monitoring and Alerts | POST /api/v1/alerts/evaluation?parkingFacilityId={id} | parkingFacilityId | Bearer JWT | Evaluar reglas | 200 | 200: cantidad de alertas emitidas y resueltas |
| Notifications | GET /api/v1/notifications?status=SENT | status (opcional) | Bearer JWT | Bandeja del usuario | 200 | 200: notificaciones de la cuenta |
| Notifications | PUT /api/v1/notifications/{id} | id; estado READ según esquema | Bearer JWT | Marcar como leída | 200 | 200: notificación actualizada |
| Analytics and Reporting | POST /api/v1/occupancy-metrics | JSON según esquema de métrica | Bearer JWT | Calcular ocupación | 201/200 según contrato | Métrica calculada desde MySQL |
| Analytics and Reporting | POST /api/v1/reports | JSON según esquema; periodo máximo 366 días | Bearer JWT | Generar reporte | 201/200 según contrato | Totales de movimientos, estancias e ingresos |
| IAM | PUT /api/v1/authentication/password | JSON de cambio de contraseña | Bearer JWT | Cambia la contraseña de la cuenta autenticada | 200, 400, 401, 422 | Cambia la contraseña de la cuenta autenticada |
| IAM | POST /api/v1/authentication/sign-up | JSON: email, password, role según contrato | Sin JWT inicial | Registra DRIVER u OPERATOR_ADMIN | 201, 400, 409 | Registra DRIVER u OPERATOR_ADMIN |
| IAM Sessions | GET /api/v1/sessions | Sin parámetros adicionales | Bearer JWT | Sesiones activas sin el valor del token | Según OpenAPI | Sesiones activas sin el valor del token |
| IAM Sessions | POST /api/v1/sessions | Cuerpo según contrato | Bearer JWT | Emite refresh token mostrado una sola vez | Según OpenAPI | Emite refresh token mostrado una sola vez |
| IAM Sessions | POST /api/v1/sessions/revoke | Refresh token según esquema | Bearer JWT | Revoca sesión de la cuenta autenticada | 204 | Revoca sesión de la cuenta autenticada |
| IAM Sessions | DELETE /api/v1/sessions/{id} | id (ruta) | Bearer JWT | Revoca la sesión por identificador | 204 | Revoca la sesión por identificador |
| Profiles and Vehicles | POST /api/v1/profiles | JSON de perfil | Bearer JWT | Crea el perfil de la cuenta autenticada | 409 profile-exists; otros según OpenAPI | Crea el perfil de la cuenta autenticada |
| Profiles and Vehicles | GET /api/v1/profiles/{id} | id (ruta) | Bearer JWT | Devuelve el perfil autorizado | 404 si no pertenece a la cuenta; otros según OpenAPI | Devuelve el perfil autorizado |
| Profiles and Vehicles | PUT /api/v1/profiles/{id} | id; JSON de actualización | Bearer JWT | Actualiza el perfil propio | Según OpenAPI | Actualiza el perfil propio |
| Profiles and Vehicles | POST /api/v1/vehicles | JSON de registro de vehículo | Bearer JWT | Registra un vehículo y valida placa y tipo | 201, 400, 409 | Registra un vehículo y valida placa y tipo |
| Profiles and Vehicles | GET /api/v1/vehicles/{id} | id (ruta) | Bearer JWT | Devuelve el vehículo permitido por el rol | Según OpenAPI | Devuelve el vehículo permitido por el rol |
| Profiles and Vehicles | PUT /api/v1/vehicles/{id} | id; JSON: tipo, marca, modelo, color o indicador predeterminado | Bearer JWT | Actualiza datos editables del vehículo; no modifica la placa | Según OpenAPI | Actualiza datos editables del vehículo; no modifica la placa |
| Parking Management | POST /api/v1/parking-facilities | JSON: nombre, dirección, ubicación, tarifa y horario | Bearer JWT | Crea estacionamiento del operador | Según OpenAPI | Crea estacionamiento del operador |
| Parking Management | GET /api/v1/parking-facilities/{id} | id (ruta) | Bearer JWT | Devuelve la sede y su disponibilidad según el rol | Según OpenAPI | Devuelve la sede y su disponibilidad según el rol |
| Parking Management | PUT /api/v1/parking-facilities/{id} | id; JSON de actualización, incluido estado | Bearer JWT | Actualiza la sede del operador | Según OpenAPI | Actualiza la sede del operador |
| Parking Management | POST /api/v1/parking-spots | JSON de espacio asociado a una sede | Bearer JWT | Crea espacio del operador | 409 code-taken; otros según OpenAPI | Crea espacio del operador |
| Parking Management | GET /api/v1/parking-spots/{id} | id (ruta) | Bearer JWT | Devuelve espacio con estado AVAILABLE, RESERVED, OCCUPIED u OUT_OF_SERVICE | Según OpenAPI | Devuelve espacio con estado AVAILABLE, RESERVED, OCCUPIED u OUT_OF_SERVICE |
| Parking Management | PUT /api/v1/parking-spots/{id} | id; JSON: código, nivel, tipo o estado | Bearer JWT | Actualiza espacio respetando las restricciones de ocupación | 409 spot-in-use; otros según OpenAPI | Actualiza espacio respetando las restricciones de ocupación |
| Reservations | GET /api/v1/reservations | Sin parámetros adicionales | Bearer JWT | Lista reservas del conductor o de las sedes del operador | Según OpenAPI | Lista reservas del conductor o de las sedes del operador |
| Reservations | GET /api/v1/reservations/{id} | id (ruta) | Bearer JWT | Devuelve una reserva autorizada | Según OpenAPI | Devuelve una reserva autorizada |
| Reservations | PUT /api/v1/reservations/{id} | id; JSON status CANCELLED o estado actual | Bearer JWT | Cancela y libera espacio o mantiene estado de forma idempotente | 409 para cambio no permitido; otros según OpenAPI | Cancela y libera espacio o mantiene estado de forma idempotente |
| Access Control | GET /api/v1/access-movements | Filtro por estacionamiento según contrato | Bearer JWT | Lista movimientos de las sedes del operador | Según OpenAPI | Lista movimientos de las sedes del operador |
| Access Control | GET /api/v1/access-movements/{id} | id (ruta) | Bearer JWT | Devuelve un movimiento autorizado | 404 si no existe o pertenece a otro operador; otros según OpenAPI | Devuelve un movimiento autorizado |
| Access Control | PUT /api/v1/access-movements/{id} | id; JSON status REJECTED para movimiento UNDER_REVIEW | Bearer JWT | Cierra movimiento en revisión | Según OpenAPI | Cierra movimiento en revisión |
| Access Control | GET /api/v1/parking-stays/{id} | id (ruta) | Bearer JWT | Devuelve permanencia, entrada, salida, espacio y monto | Según OpenAPI | Devuelve permanencia, entrada, salida, espacio y monto |
| Access Control | PUT /api/v1/parking-stays/{id} | id; espacio disponible según esquema | Bearer JWT | Reasigna permanencia abierta a otro espacio de la misma sede | Según OpenAPI | Reasigna permanencia abierta a otro espacio de la misma sede |
| Monitoring and Alerts | GET /api/v1/alert-rules | Filtro por estacionamiento según esquema | Bearer JWT | Lista reglas de sedes del operador | Según OpenAPI | Lista reglas de sedes del operador |
| Monitoring and Alerts | POST /api/v1/alert-rules | JSON de regla por sede | Bearer JWT | Crea regla de alerta | 409 si ya existe mismo tipo; otros según OpenAPI | Crea regla de alerta |
| Monitoring and Alerts | GET /api/v1/alert-rules/{id} | id (ruta) | Bearer JWT | Devuelve una regla autorizada | 403 si pertenece a otro operador; otros según OpenAPI | Devuelve una regla autorizada |
| Monitoring and Alerts | PUT /api/v1/alert-rules/{id} | id; JSON: tipo, severidad, umbral o enabled | Bearer JWT | Actualiza regla sin cambiar la sede | Según OpenAPI | Actualiza regla sin cambiar la sede |
| Monitoring and Alerts | POST /api/v1/alerts | JSON de alerta manual; estancia y movimiento si corresponden | Bearer JWT | Registra alerta vinculada a la sede autorizada | Según OpenAPI | Registra alerta vinculada a la sede autorizada |
| Monitoring and Alerts | GET /api/v1/alerts/{id} | id (ruta) | Bearer JWT | Devuelve alerta de las sedes del operador | Según OpenAPI | Devuelve alerta de las sedes del operador |
| Monitoring and Alerts | PUT /api/v1/alerts/{id} | id; JSON status RESOLVED o nota | Bearer JWT | Resuelve alerta o actualiza nota | 409 si se intenta reabrir; otros según OpenAPI | Resuelve alerta o actualiza nota |
| Notifications | GET /api/v1/notification-templates | Sin parámetros adicionales | Bearer JWT | Lista plantillas por tipo e idioma | Según OpenAPI | Lista plantillas por tipo e idioma |
| Notifications | POST /api/v1/notification-templates | JSON de plantilla | Bearer JWT | Crea plantilla como OPERATOR_ADMIN | 409 si tipo e idioma ya existen; otros según OpenAPI | Crea plantilla como OPERATOR_ADMIN |
| Notifications | GET /api/v1/notification-templates/{id} | id (ruta) | Bearer JWT | Devuelve una plantilla | Según OpenAPI | Devuelve una plantilla |
| Notifications | PUT /api/v1/notification-templates/{id} | id; JSON de plantilla | Bearer JWT | Actualiza plantilla como OPERATOR_ADMIN | 409 si tipo e idioma ya existen; otros según OpenAPI | Actualiza plantilla como OPERATOR_ADMIN |
| Notifications | POST /api/v1/notifications | JSON de destinatario y referencias autorizadas | Bearer JWT | Envía notificación manual a destinatario permitido | Según OpenAPI | Envía notificación manual a destinatario permitido |
| Notifications | GET /api/v1/notifications/{id} | id (ruta) | Bearer JWT | Devuelve una notificación propia | 404 para cuenta ajena; otros según OpenAPI | Devuelve una notificación propia |
| Analytics and Reporting | GET /api/v1/occupancy-metrics | Sin parámetros adicionales | Bearer JWT | Lista métricas de las sedes del operador | Según OpenAPI | Lista métricas de las sedes del operador |
| Analytics and Reporting | GET /api/v1/occupancy-metrics/{id} | id (ruta) | Bearer JWT | Devuelve una métrica de ocupación | Según OpenAPI | Devuelve una métrica de ocupación |
| Analytics and Reporting | PUT /api/v1/occupancy-metrics/{id} | id; actualización según esquema | Bearer JWT | Recalcula la métrica con datos actuales | Según OpenAPI | Recalcula la métrica con datos actuales |
| Analytics and Reporting | GET /api/v1/reports | Sin parámetros adicionales | Bearer JWT | Lista reportes de las sedes del operador | Según OpenAPI | Lista reportes de las sedes del operador |
| Analytics and Reporting | GET /api/v1/reports/{id} | id (ruta) | Bearer JWT | Devuelve un reporte | Según OpenAPI | Devuelve un reporte |
| Analytics and Reporting | PUT /api/v1/reports/{id} | id; tipo o periodo según contrato | Bearer JWT | Recalcula reporte con el tipo o periodo actualizado | Según OpenAPI | Recalcula reporte con el tipo o periodo actualizado |

**Ejemplo de llamada:** `GET /api/v1/parking-facilities?onlyAvailable=true` con encabezados `Authorization: Bearer <access_token>` y `Accept-Language: es`. Scalar permite proporcionar el token y ejecutar la operación desde su referencia interactiva.

**Ejemplo de respuesta de error (documentado en el README del backend):**

```json
{"status":409,"title":"Conflicto","detail":"El espacio seleccionado no está disponible.","code":"no-availability","traceId":"0HN..."}
```

El código 409 expresa una restricción del dominio y la propiedad `code` permite localizar el mensaje sin depender del idioma. El [registro E2E](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/evidencias/sprint4/e2e-mysql-flujo-completo.txt) documenta, entre otros resultados, una reserva confirmada por 6.00 PEN y el rechazo de una segunda reserva incompatible. El ejemplo JSON es ilustrativo; las respuestas concretas dependen de los datos y del estado del sistema.

**Documentación y cambios:** [repositorio del backend](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend), [API-ENDPOINTS.md](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/API-ENDPOINTS.md), [OpenAPI](https://easypark-backend-qheu.onrender.com/openapi/v1.json), [Scalar](https://easypark-backend-qheu.onrender.com/scalar/v1), [a58c3d69](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commit/a58c3d6900c7c9d05978e157a55bce9129dbb0aa) y [4ea1c5ca](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/4ea1c5cad5b1d108ca3f46481972aeb7b4cc4075). Las capturas de la referencia de servicios y conexión con MySQL se registran en 5.2.4.4.
<!-- tb2-api-contracts:end -->

#### 5.2.4.7 Software Deployment Evidence for Sprint Review
La solución se publica mediante GitHub Pages, Firebase Hosting, Render y MySQL administrado. Las direcciones registradas y el procedimiento de verificación se detallan a continuación; el estado de los recorridos autenticados se evalúa por separado:

| Producto | Plataforma Cloud | Estado | URL de Producción |
| :--- | :--- | :--- | :--- |
| **Landing Page** | GitHub Pages | URL de publicación registrada | `https://upc-pre-202620-1asi0730-8074-apexcode.github.io/easypark-landing/index.html?lang=es` |
| **Web Application (Frontend)** | Firebase Hosting | URL de publicación registrada | `https://easypark-5ffb2.web.app/` |
| **RESTful Web Services (Backend)** | Render (Docker Web Service) | URL de publicación registrada | `https://easypark-backend-qheu.onrender.com/scalar/v1`|
| **Base de Datos Relacional** | Aiven for MySQL 8 | Conexión registrada en las evidencias del equipo | Instancia remota con TLS; comprobación mediante `/health/ready`|

<!-- tb2-deployment:start -->
**Procedimiento de publicación y verificación del Sprint 4**

1. **Landing Page — GitHub Pages.** Publicar el contenido estático del repositorio `easypark-landing` en GitHub Pages. El archivo `assets/js/main.js` configura la URL de Firebase y las rutas de inicio de sesión, registro y búsqueda, y crea un iframe de YouTube para cada video cuando se activa su botón. Comprobar los enlaces desde el navegador y la versión móvil. [Repositorio de la Landing Page](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing).
2. **Web Application — Firebase Hosting.** Configurar `VITE_EASYPARK_API_URL` con el RESTful API de Render, instalar dependencias mediante `npm ci`, generar `dist/` mediante `npm run build` y publicar con `firebase deploy --only hosting`. `firebase.json` conserva la resolución de rutas de la SPA. [Documentación del frontend](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/blob/main/README.md).
3. **Web Services — Render.** Configurar un Web Service Docker desde `render.yaml` o `Dockerfile`. Mantener las credenciales de conexión y el secreto JWT como variables privadas; establecer el origen CORS exacto de Firebase, habilitar migraciones y evaluar las reglas de alertas. La base MySQL administrada utiliza TLS. [Guía de despliegue del backend](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/blob/main/docs/DEPLOYMENT.md).
4. **Verificación posterior.** Consultar `/health/ready`, `/scalar/v1` y `/openapi/v1.json`; ejecutar las pruebas del backend y verificar en el navegador el inicio de sesión y el consumo del RESTful API sin errores CORS. Las evidencias de las pruebas con MySQL y del esquema migrado se enlazan desde 5.2.4.5. Las capturas de la API y la conexión de base de datos ya se incluyen en 5.2.4.4.

**Comprobación HTTP del entorno publicado — 2026-12-02**

| Servicio | HTTP | Alcance del resultado |
| --- | --- | --- |
| Landing Page | 200 | Respuesta HTTP; no confirma interacción autenticada |
| Web Application | 200 | Respuesta HTTP; no confirma interacción autenticada |
| MySQL readiness | 503 | No se obtuvo una respuesta satisfactoria |
| OpenAPI | 503 | No se obtuvo una respuesta satisfactoria |
| Scalar | 503 | No se obtuvo una respuesta satisfactoria |
| Landing JavaScript | 200 | CTA y configuraciones de videos presentes |

Estas comprobaciones no crean reservas ni modifican información del entorno publicado.
<!-- tb2-deployment:end -->

#### 5.2.4.8 Team Collaboration Insights during Sprint

La elaboración del informe durante el cierre del proyecto se
sustenta en el historial de cambios del repositorio. Los registros
permiten identificar la autoría de las modificaciones y mantener
la trazabilidad de las contribuciones documentales.

| Autor Git | Contribución registrada | Commit |
| --- | --- | --- |
| AlvarLC | docs(report): substantiate final conclusions and technical bibliography | [0202756](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/0202756) |
| AlvarLC | docs(report): update cover version history and cumulative outcome evidence | [3eae847](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/3eae847) |
| AlvarLC | docs(chapter5): document Sprint 4 traceability and API contracts | [031174f](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/031174f) |
| AlvarLC | docs(chapter4): align architecture and database narrative with source | [82c0b43](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/82c0b43) |
| AlvarLC | docs(chapter3): consolidate user stories and preserve acceptance criteria | [aeddced](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/aeddced) |
| AlvarLC | docs(chapter2): substantiate competitive analysis and domain vocabulary | [3295336](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/3295336) |
| AlvarLC | docs(chapter1): clarify validation indicators and product scope | [f4c19fe](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/f4c19fe) |
| Alexis Martín (axismf) | docs(chapter5): add recording links for Fabio Calderón and Esteban Chávez | [6cb63a6](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/6cb63a6) |
| Alexis Martín (axismf) | docs(db): rewrite section 4.8 and regenerate ER diagrams from backend code | [289595c](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/289595c) |
| Stefano Negron | docs(cap5): add Sprint 4, captures | [cf57f49](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/cf57f49) |
| Stefano Negron | docs(cap5): add interview links | [aed47f2](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/aed47f2) |
| Alexis Martín (axismf) | docs(arch): add Structurizr DSL source and fix OpenAPI generator attribution | [4ea1c5c](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/4ea1c5c) |
| Alexis Martín (axismf) | docs(ddd): align sections 4.6 and 4.7 with backend implementation. | [2aa5b02](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/2aa5b02) |
| Alexis Martín (axismf) | docs(cap2): rewrite ubiquitous language with backend terminology. | [f328975](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/f328975) |
| Sergi9017 | docs(chapter5): update interview records with additional details and links | [50b50dd](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-report/commit/50b50dd) |

<!-- tb2-product-collaboration:start -->
**Colaboración en los repositorios de producto**

Los cambios de implementación se identifican en los historiales de Landing Page, Web Application y RESTful API. El cuadro contabiliza únicamente los commits identificados en las referencias consultadas, sin confundir actividad del informe con implementación del producto. Los registros no representan una medición de esfuerzo ni de cumplimiento por sí solos.

| Integrante o autor Git | Landing Page | Web Application | RESTful API | Total identificado |
| --- | --- | --- | --- | --- |
| Sergio Evangelista | 3 | 0 | 1 | 4 |
| Stefano Negrón | 0 | 0 | 0 | 0 |
| Alexis Martín | 0 | 0 | 0 | 0 |
| Alvar Córdova | 0 | 0 | 0 | 0 |
| Arturo Saravia | 0 | 8 | 0 | 8 |

| Repositorio | Historial | GitHub Insights |
| --- | --- | --- |
| easypark-backend | [Commits](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/commits/main/) | [Contributors](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-backend/graphs/contributors) |
| easypark-webapp | [Commits](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commits/main/) | [Contributors](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/graphs/contributors) |
| easypark-landing | [Commits](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing/commits/main/) | [Contributors](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-landing/graphs/contributors) |

Los commits individuales de implementación se detallan en 5.2.4.4. La contribución al informe se presenta en Project Report Collaboration Insights y en el Student Outcome.
<!-- tb2-product-collaboration:end -->

## 5.3. Validation Interviews

### 5.3.1. Diseño de Entrevistas

**Objetivo.** Validar con usuarios de los dos segmentos que los flujos implementados en la Web Application conectada al RESTful API resuelven los problemas identificados en el capítulo II, y detectar problemas de usabilidad antes del siguiente sprint.

**Participantes.** Al menos tres personas por segmento (conductores; administradores o personal operativo de estacionamientos), distintas de los integrantes del equipo. **Formato:** sesión de 20 a 30 minutos, presencial o por videollamada grabada con consentimiento. El entrevistado usa la versión desplegada de la Web Application con una cuenta de prueba; el entrevistador no guía los clics salvo que la persona quede bloqueada.

**Guion — Segmento 1: Conductores**

1. Presentación del objetivo y consentimiento para grabar.
2. Datos generales: edad aproximada, distrito, frecuencia con la que estaciona en Lima, cómo busca estacionamiento hoy.
3. Tarea 1: registrarse e iniciar sesión.
4. Tarea 2: completar el perfil y registrar su vehículo.
5. Tarea 3: buscar un estacionamiento, revisar tarifa y disponibilidad, y reservar para dentro de una hora.
6. Tarea 4: encontrar la reserva y su código; cancelarla.
7. Preguntas: ¿qué tan claro fue el importe estimado?, ¿confiaría en que el espacio estará disponible?, ¿qué información le faltó?, ¿qué cambiaría?
8. Valoración de 1 a 5 de la facilidad de uso de cada tarea.

**Guion — Segmento 2: Administradores y personal operativo**

1. Presentación y consentimiento.
2. Datos generales: tipo y tamaño del estacionamiento, cómo registra hoy ingresos y salidas.
3. Tarea 1: iniciar sesión, registrar una sede con su tarifa y horario, y crear espacios.
4. Tarea 2: identificar un espacio reservado.
5. Tarea 3: registrar el ingreso de un vehículo con reserva y luego su salida; revisar el importe.
6. Tarea 4: marcar un espacio fuera de servicio y devolverlo al servicio; reasignar una permanencia.
7. Preguntas: ¿el registro por placa es más rápido que su método actual?, ¿qué datos necesita ver en el panel?, ¿qué haría si una placa no está registrada?
8. Valoración de 1 a 5 de cada tarea.

**Registro.** Por cada entrevista se anotan: tiempo empleado por tarea, errores, comentarios textuales relevantes y las valoraciones.

### 5.3.2. Registro de Entrevistas

Este registro reúne las entrevistas realizadas a conductores y administradores de estacionamientos. Se presentan los datos de cada sesión y los comentarios que quedaron documentados.

| N.° | Segmento | Entrevistado | Edad | Distrito | Fecha | Inicio en video | Duración | Entrevistador | Grabación | Resumen de hallazgos |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Conductor | Kevin Romero | 31 años (Needfinding) |  | 11/11/2026 |  | 16:00 | Cayo Negrón | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202517482_upc_edu_pe/IQAU0rr3_NMfQLXwkFhqMo2bAf_GDlOUefnQ_6A-3Sla8jM?e=arNOci | El entrevistado manifestó una percepción positiva sobre la interfaz del sistema, comentó que le pareció muy intuitiva y fácil de usar, que los indicadores son accesibles y que los colores le son pertinentes para identificar el estado de las reservas. Destacó la utilidad de los filtros e indicadores. Como aspecto de mejora indicó que se podrían usar iconos o imagenes para que sea mas visual la interfaz. |
| 2 | Conductor | Joaquín |  |  | 12/11/2026 |  | 10:15 | Alexis Martín | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202517482_upc_edu_pe/IQDFnilZmph_RpoyGrvCHnDRAZxf2P12wXY72nYMzcOgHgA?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=bzvCd1 |  |
| 3 | Conductor | Fabio Calderón |  |  | 13/11/2026 |  | 4:23 | Sergio Evangelista | https://lix.li/dKnLQ | El entrevistado Fabio Calderón evalúa EasyPark de forma mayormente positiva. Le parece clara la información de precio, disponibilidad y horario, y sencillo el flujo de reserva (fecha, hora de inicio, duración y vehículo registrado). Destaca que las notificaciones de “My Reservations” avisan bien cuando el tiempo está por vencer o ya venció. Comenta que suele demorar unos 15 minutos buscando estacionamiento en zonas concurridas dando vueltas, por lo que valora que la app muestre el precio y un indicador de espacios disponibles como información esencial. Los indicadores de espacios libres le ayudan a decidir rápido, y los textos, tarifas y botones le resultan fáciles de leer. Como mejora, sugiere agregar filtros por costo o disponibilidad y una mejor gestión de los estacionamientos cercanos a su localidad. |
| 4 | Conductor | Esteban Chávez | 20 años (Needfinding) |  | 13/11/2026 |  | 4:36 | Sergio Evangelista | https://lix.li/p1cxn | El entrevistado Esteban Chávez comparte una perspectiva mayormente positiva sobre EasyPark. Encuentra los indicadores de espacios disponibles bastante intuitivos para identificar rápidamente dónde estacionar, y considera que los textos, tarifas y botones principales se entienden bien siempre que sean visibles. Actualmente enfrenta bastante demora al buscar estacionamiento, teniendo que esperar un tiempo considerable hasta encontrar un espacio, por lo que para confiar en la app necesita ver principalmente si hay espacios disponibles y dónde está ubicado el estacionamiento. Como mejora, propone agregar un filtro para ordenar los estacionamientos por precio, distancia y disponibilidad, mostrar el tiempo aproximado para llegar al lugar, y mantener un diseño sencillo con información importante y botones fáciles de identificar. |
| 5 | Administrador / operador | Arístides Aguirre | 61 años (Needfinding) |  | 11/11/2026 |  | 18:34 | Cayo Negrón | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202517482_upc_edu_pe/IQDo_p-m0c4_Sqfwvmg9CWymAWCQW1XzMuK18SMc969yjPA?e=uDsgWc | El entrevistado indicó que el dashboard permite identificar rápidamente los espacios libres y ocupados que pueda tener su establecimiento, señaló que la información presentada es clara y no genera sobrecarga visual de manera que no resulta complicada de entender. |
| 6 | Administrador / operador | Uziel |  |  | 12/11/2026 |  | 13:00 | Arturo Saravia | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202312447_upc_edu_pe/IQDbI5UQgKyxS5anr2PcOXBcAespTfCwwlYeBZXwOzmPvfo?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=Mgj6hA |  |
| 7 | Administrador / operador | Diego Coartas |  |  | 12/11/2026 |  | 10:38 | Arturo Saravia | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202312447_upc_edu_pe/IQD8251027PKTaTYs2rQPy_jAXnGg-O3oCyeju70hK4w9jw?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=Is9gFR |  |
| 8 | Administrador / operador | Diego Coartas |  |  | 12/11/2026 |  | 9:00 | Alexis Martín | https://upcedupe-my.sharepoint.com/:v:/g/personal/u202517482_upc_edu_pe/IQAsyd3U-pDITIPEYZlC1OseASN4LXRnkA1mKIXptAPFyy0?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=67Hj4Q |  |


El registro contiene ocho sesiones documentadas: cuatro correspondientes a conductores y cuatro al segmento de administradores u operadores. Dos registros corresponden al mismo nombre de entrevistado, por lo que el número de sesiones no equivale al número de participantes únicos. Los comentarios documentados valoran la claridad de las tarifas, la disponibilidad de espacios y la facilidad de uso de las pantallas. Entre las mejoras sugeridas figuran reforzar los elementos visuales y facilitar la comparación por precio, distancia y disponibilidad. El análisis se basa en los comentarios registrados durante las sesiones de validación.
![VI - KEVIN.png](../assets/images/VI%20-%20KEVIN.png)
![VI - ARISTIDES.png](../assets/images/VI%20-%20ARISTIDES.png)
![VI - ARTURO - DIEGO.png](../assets/images/VI%20-%20ARTURO%20-%20DIEGO.png)
![VI - ARTURO - UZIEL.png](../assets/images/VI%20-%20ARTURO%20-%20UZIEL.png)

### 5.3.3. Evaluaciones según heurísticas

<!-- tb2-heuristics -->

**UX Heuristics & Principles Evaluation — Usability, Inclusive Design, Information Architecture**

**Carrera:** Ingeniería de Software · **Curso:** Aplicaciones Web · **Sección:** 8074 · **Auditor:** ApexCode · **Producto:** EasyPark Web Application.

La sesión de validación registrada el 12/11/2026 se complementa con la revisión documental de cambios de accesibilidad del 30/11/2026. Se distinguen los problemas observados o comentarios de usuarios de los hallazgos históricos respaldados por el código.

**Tareas evaluadas:** registro e inicio de sesión, perfil y vehículos, búsqueda y reserva, cancelación, gestión de sedes y espacios, registro de ingreso y salida. La revisión documental de accesibilidad considera las etiquetas de búsqueda y el idioma del documento.

**Escala de severidad (Anexo D):** 1 = superficial; 2 = menor; 3 = mayor; 4 = muy grave, impide continuar.

| # | Problema | Escala de severidad | Heurística / principio |
| --- | --- | --- | --- |
| 1 | Acción de reserva poco visible | 2 | Usability: reconocimiento antes que recuerdo; eficiencia de uso |
| 2 | Separador sin modalidad alternativa de inicio de sesión | 1 | Usability: consistencia y estándares |
| 3 | Estados de reserva poco diferenciados mediante elementos visuales | 1 | Usability: reconocimiento antes que recuerdo |
| 4 | Información de llegada y comparación de sedes | 2 | Information Architecture: findability y utilidad |
| 5 | Campos de búsqueda sin una etiqueta accesible adecuada (hallazgo histórico) | 2 | Inclusive Design: proporcionar experiencias comparables |
| 6 | Idioma del documento no sincronizado con la interfaz (hallazgo histórico) | 2 | Inclusive Design: proporcionar experiencias comparables |

**Descripción de problemas**

**Problema #1: Acción de reserva poco visible**

**Severidad:** 2. **Heurística o principio:** Usability: reconocimiento antes que recuerdo; eficiencia de uso.

**Problema:** En la búsqueda de estacionamientos, la acción principal puede requerir un esfuerzo adicional para identificar el siguiente paso.

**Recomendación:** Presentar una acción de reserva identificable y con estado de foco.

**Evidencia:** Hallazgo registrado el 12/11/2026.

**Problema #2: Separador sin modalidad alternativa de inicio de sesión**

**Severidad:** 1. **Heurística o principio:** Usability: consistencia y estándares.

**Problema:** La pantalla mostraba el separador «or» sin ofrecer una segunda modalidad de autenticación.

**Recomendación:** Retirar el separador cuando no existe otro mecanismo de inicio de sesión.

**Evidencia:** Hallazgo registrado el 12/11/2026; [5cb4f4f6](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/5cb4f4f61b757ee429f7a72cbe2139df9f46eea8) registra la eliminación de una clave de traducción obsoleta, no prueba por sí solo el cambio visual.

**Problema #3: Estados de reserva poco diferenciados mediante elementos visuales**

**Severidad:** 1. **Heurística o principio:** Usability: reconocimiento antes que recuerdo.

**Problema:** Kevin Romero sugirió reforzar los indicadores y estados mediante iconos o imágenes para facilitar la lectura. Se trata de una oportunidad de mejora documentada, no de una prueba de incumplimiento de WCAG.

**Recomendación:** Acompañar los estados con texto e iconos consistentes, sin depender exclusivamente del color.

**Evidencia:** Entrevista de validación de Kevin Romero.

**Problema #4: Información de llegada y comparación de sedes**

**Severidad:** 2. **Heurística o principio:** Information Architecture: findability y utilidad.

**Problema:** Esteban Chávez solicitó conocer el tiempo aproximado de llegada y facilitar la comparación por precio, distancia y disponibilidad.

**Recomendación:** Organizar los criterios de comparación y presentar distancia e información de llegada cuando estén disponibles.

**Evidencia:** Entrevista de validación de Esteban Chávez.

**Problema #5: Campos de búsqueda sin una etiqueta accesible adecuada (hallazgo histórico)**

**Severidad:** 2. **Heurística o principio:** Inclusive Design: proporcionar experiencias comparables.

**Problema:** El cambio del 30/11 incorpora nombres accesibles a los campos de búsqueda de estacionamientos y accesos y oculta los iconos decorativos a tecnologías de asistencia.

**Recomendación:** Conservar las etiquetas y comprobar la navegación con teclado y lector de pantalla.

**Evidencia:** Corrección registrada en [a1ff8151](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/a1ff8151f9a31d1c2f9a9578e1a164af48a469dc); no constituye una prueba de lector de pantalla ejecutada.

**Problema #6: Idioma del documento no sincronizado con la interfaz (hallazgo histórico)**

**Severidad:** 2. **Heurística o principio:** Inclusive Design: proporcionar experiencias comparables.

**Problema:** El cambio del 30/11 sincroniza el atributo `lang` del documento con el idioma activo.

**Recomendación:** Mantener sincronizado el idioma y comprobar la lectura de mensajes en ambos idiomas.

**Evidencia:** Corrección registrada en [a1ff8151](https://github.com/upc-pre-202620-1asi0730-8074-ApexCode/easypark-webapp/commit/a1ff8151f9a31d1c2f9a9578e1a164af48a469dc).

## 5.4. Video About-the-Product



El material audiovisual presenta la propuesta de valor de EasyPark para conductores y operadores de estacionamientos. La publicación se orienta a los visitantes de la Landing Page y a los usuarios de la aplicación.

**YouTube:** [Video About-the-Product](https://www.youtube.com/watch?v=Lp8mRXcFZK4).

## 5.5. Video About-the-Team



El material audiovisual tiene como propósito presentar el proceso de colaboración del equipo ApexCode, la distribución de responsabilidades y los aprendizajes del desarrollo de EasyPark.

**YouTube:** [Video About-the-Team](https://youtu.be/QKnrOvBO4II).

