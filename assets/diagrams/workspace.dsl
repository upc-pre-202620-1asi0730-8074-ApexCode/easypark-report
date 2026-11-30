workspace "EasyPark" "Modelo C4 (Context, Containers y Components) del sistema EasyPark, derivado del Domain-Driven Design descrito en el capitulo 4 del informe." {

    !identifiers hierarchical

    model {

        // ================================================================
        // Personas
        // ================================================================
        conductor      = person "Conductor"                         "Busca, compara y reserva espacios, y consulta sus avisos."
        administrador  = person "Administrador de estacionamiento"  "Registra zonas y espacios, supervisa la ocupacion y consulta reportes."
        operativo      = person "Personal operativo"                "Registra ingresos y salidas, y atiende alertas en sitio."
        visitante      = person "Visitante"                         "Conductor o administrador que aun no utiliza EasyPark."

        // ================================================================
        // Sistemas externos
        // ================================================================
        sensoresIot = softwareSystem "Sensores IoT de ocupacion" "Deteccion automatica del estado de los espacios. Integracion opcional." {
            tags "External" "Optional"
        }
        mapas = softwareSystem "Servicio de Mapas y Geolocalizacion" "Geocodificacion de direcciones, mapa de resultados y calculo de distancia al destino." {
            tags "External"
        }
        correo = softwareSystem "Servicio de Correo Transaccional" "Entrega de confirmaciones, recordatorios y avisos de vencimiento." {
            tags "External"
        }

        // ================================================================
        // Sistema EasyPark
        // ================================================================
        easypark = softwareSystem "EasyPark" "Centraliza la busqueda, la reserva y el control de disponibilidad de estacionamientos pequenos y medianos." {

            // ------------------------------------------------------------
            // Container: Landing Page
            // ------------------------------------------------------------
            landing = container "Landing Page" "Sitio informativo con la propuesta de valor, los planes y las preguntas frecuentes; sus call-to-action derivan a cada segmento objetivo." "HTML5, CSS3 y JavaScript" {

                navGlobal         = component "Navegacion global"                "Barra fija con anclas a las secciones y botones de inicio de sesion y registro." "HTML + CSS + JavaScript"
                secciones         = component "Secciones por segmento"           "Bloques para conductores y para administradores."                                "HTML + CSS"
                flujoReserva      = component "Funcionalidades y flujo de reserva" "Capacidades del producto y los cuatro pasos del flujo de reserva."            "HTML + CSS"
                i18n              = component "Modulo de internacionalizacion"   "Alterna los textos entre es_419 y en_US y fija el atributo lang."                "JavaScript"
                planes            = component "Planes y preguntas frecuentes"    "Comparativo de planes y acordeon de preguntas frecuentes."                       "HTML + CSS"
                hero              = component "Hero y call-to-action"            "Propuesta de valor, metricas de respaldo y los botones Buscar estacionamiento y Soy administrador." "HTML + CSS"
                contacto          = component "Formulario de contacto"           "Captura y valida nombre, correo y mensaje."                                      "HTML + JavaScript"
            }

            // ------------------------------------------------------------
            // Container: Web Application
            // ------------------------------------------------------------
            webapp = container "Web Application" "Aplicacion de pagina unica que resuelve los modulos de conductor y de administrador segun el rol autenticado." "Vue 3, PrimeVue, Pinia y Vue Router" {

                appShell          = component "App Shell y Router"       "Diseno base y guards por rol que enrutan a cada modulo del segmento." "Vue 3 + Vue Router"
                authModule        = component "Modulo de Autenticacion"  "Inicio de sesion, registro de conductor y de administrador, y gestion del token."      "Vue 3"

                // Modulos del segmento conductor
                perfilConductor   = component "Perfil"                   "Datos del conductor, vehiculos y placa por defecto." "Vue 3 (segmento conductor)"
                busqueda          = component "Busqueda y Detalle"       "Busqueda por direccion, mapa de resultados y detalle de sede." "Vue 3 (segmento conductor)"
                reservar          = component "Reservar"                 "Flujo de reserva en cuatro pasos y codigo QR de confirmacion." "Vue 3 (segmento conductor)"
                misReservas       = component "Mis Reservas"             "Reservas vigentes, canceladas y por confirmar del conductor." "Vue 3 (segmento conductor)"

                // Modulos del segmento administrador
                dashboard         = component "Dashboard"                "Indicadores de ocupacion y de reservas de la sede."       "Vue 3 (segmento administrador)"
                zonas             = component "Zonas y Espacios"         "Gestion de sedes, espacios y configuracion de tarifas."   "Vue 3 (segmento administrador)"
                ocupacion         = component "Ocupacion"                "Vista en tiempo real del estado de los espacios."         "Vue 3 (segmento administrador)"
                puntoControl      = component "Punto de Control"         "Registro de ingresos y salidas en el acceso."             "Vue 3 (segmento administrador)"
                alertas           = component "Alertas"                  "Alertas activas y reglas por sede."                       "Vue 3 (segmento administrador)"
                reportes          = component "Reportes"                 "Generacion y exportacion de reportes por periodo."        "Vue 3 (segmento administrador)"

                // Servicios transversales
                clienteHttp       = component "Cliente HTTP"             "Adjunta el token JWT, normaliza errores y centraliza la comunicacion con el RESTful API." "Axios"
                almacenSesion     = component "Almacen de sesiones"      "Guarda el token, el rol y el estado de autenticacion compartido por los modulos."         "Pinia"
                bibliotecaUi      = component "Biblioteca de componentes UI" "Componentes visuales reutilizables (botones, tablas, formularios, dialogos)."         "PrimeVue + PrimeFlex + PrimeIcons"
            }

            // ------------------------------------------------------------
            // Container: RESTful API
            // ------------------------------------------------------------
            api = container "RESTful API" "Expone la logica de los ocho bounded contexts como servicios REST documentados con OpenAPI y protegidos con JWT." "ASP.NET Core 10, C# 14 y Entity Framework Core" {

                // Capa de presentacion
                middlewareSeguridad     = component "Middleware de Seguridad"           "Autentica y autoriza cada solicitud antes de que llegue a los controllers; valida el JWT y resuelve el usuario y su rol." "ASP.NET Core + JWT"

                iamController           = component "Identity and Access Controller"    "Expone registro, inicio de sesion y renovacion de token."   "ASP.NET Core Controller"
                profilesController      = component "Profiles Controller"               "Expone perfiles y vehiculos del conductor."                  "ASP.NET Core Controller"
                parkingController       = component "Parking Controller"                "Expone sedes, espacios y configuracion de tarifas."          "ASP.NET Core Controller"
                reservationsController  = component "Reservations Controller"           "Expone el ciclo de vida de reservas y su confirmacion."      "ASP.NET Core Controller"
                accessController        = component "Access Controller"                 "Expone movimientos y permanencias en el punto de control."   "ASP.NET Core Controller"
                monitoringController    = component "Monitoring Controller"             "Expone alertas activas y reglas de alerta por sede."         "ASP.NET Core Controller"
                analyticsController     = component "Analytics Controller"              "Expone reportes y metricas de ocupacion consolidadas."       "ASP.NET Core Controller"
                notificationsController = component "Notifications Controller"          "Expone notificaciones y plantillas multilingues."            "ASP.NET Core Controller"

                // Capa de aplicacion
                serviciosAplicacion     = component "Servicios de Aplicacion" "Orquestan comandos y consultas, coordinan Anti-Corruption Layers y aplican reglas transaccionales entre bounded contexts." "Application/Internal/CommandServices y QueryServices"
                motorPoliticas          = component "Motor de Politicas y Alertas" "Evalua reglas de disponibilidad, concurrencia y umbrales que disparan alertas."                                      "Application/Internal"

                // Capa de dominio
                modeloDominio           = component "Modelo de Dominio" "Agregados, entidades, objetos de valor, enumeraciones e interfaces de repositorio; concentra invariantes del negocio."          "Domain/Model + Domain/Repositories"

                // Capa de infraestructura
                repositorios            = component "Repositorios y Unidad de Trabajo" "Implementa IBaseRepository e IUnitOfWork con Entity Framework Core sobre MySQL." "Infrastructure/Persistence/EFC"
                geolocationGateway      = component "Pasarela de Geolocalizacion"     "Integra el Servicio de Mapas para resolver direcciones y distancias."           "Infrastructure/External"
                emailGateway            = component "Pasarela de Correo"              "Integra el Servicio de Correo Transaccional para despachar notificaciones."      "Infrastructure/External"
            }

            // ------------------------------------------------------------
            // Container: Base de Datos
            // ------------------------------------------------------------
            db = container "Base de Datos" "Persiste cuentas, perfiles, vehiculos, sedes, espacios, reservas, movimientos, alertas y notificaciones." "MySQL 8" {
                tags "Database"
            }
        }

        // ================================================================
        // Relaciones a nivel de contexto
        // ================================================================
        conductor     -> easypark "Busca, reserva y consulta avisos"                    "HTTPS"
        administrador -> easypark "Administra zonas y espacios, supervisa y exporta reportes" "HTTPS"
        operativo     -> easypark "Registra ingresos y salidas"                         "HTTPS"
        visitante     -> easypark "Navega entre secciones"                              "HTTPS"
        sensoresIot   -> easypark "Reporta el estado de ocupacion"                      "MQTT/HTTPS"
        easypark      -> mapas    "Solicita geocodificacion y distancias"               "API RESTful/HTTPS"
        easypark      -> correo   "Envia correos transaccionales"                       "API RESTful/HTTPS"

        // ================================================================
        // Relaciones a nivel de contenedor
        // ================================================================
        conductor     -> easypark.landing "Visita el sitio informativo"                 "HTTPS"
        visitante     -> easypark.landing "Navega entre secciones"                      "HTTPS"
        administrador -> easypark.landing "Consulta planes y beneficios"                "HTTPS"

        conductor     -> easypark.webapp "Busca, reserva y consulta avisos"             "HTTPS"
        administrador -> easypark.webapp "Registra zonas, supervisa y exporta reportes" "HTTPS"
        operativo     -> easypark.webapp "Registra accesos"                             "HTTPS"

        easypark.landing -> easypark.webapp "Deriva mediante los call-to-action de cada segmento" "HTTPS"
        easypark.webapp  -> easypark.api    "Consume los servicios de negocio"                     "JSON/HTTPS"
        sensoresIot      -> easypark.api    "Publica el estado de ocupacion"                       "MQTT/HTTPS"
        easypark.api     -> easypark.db     "Lee y escribe"                                        "EF Core / MySQL"
        easypark.api     -> mapas           "Geocodifica y calcula distancias"                     "API RESTful/HTTPS"
        easypark.api     -> correo          "Envia correos transaccionales"                        "API RESTful/HTTPS"

        // ================================================================
        // Relaciones a nivel de componente - Landing Page
        // ================================================================
        visitante -> easypark.landing.navGlobal "Navega entre secciones" "HTTPS"

        easypark.landing.navGlobal    -> easypark.landing.secciones        "Desplaza hacia"
        easypark.landing.secciones    -> easypark.landing.flujoReserva     "Desplaza hacia"
        easypark.landing.flujoReserva -> easypark.landing.planes           "Desplaza hacia"
        easypark.landing.planes       -> easypark.landing.contacto         "Desplaza hacia"
        easypark.landing.navGlobal    -> easypark.landing.hero             "Lee la propuesta de valor"
        easypark.landing.i18n         -> easypark.landing.secciones        "Traduce los textos de"

        easypark.landing.hero     -> easypark.webapp "Deriva a iniciar sesion o registro"                "HTTPS"
        easypark.landing.planes   -> easypark.webapp "Deriva al registro del plan elegido"               "HTTPS"
        easypark.landing.contacto -> easypark.webapp "Deriva al conductor o administrador al panel"      "HTTPS"

        // ================================================================
        // Relaciones a nivel de componente - Web Application
        // ================================================================
        conductor     -> easypark.webapp.appShell "Accede a la aplicacion" "HTTPS"
        administrador -> easypark.webapp.appShell "Accede al panel administrador" "HTTPS"
        operativo     -> easypark.webapp.appShell "Accede al punto de control"    "HTTPS"

        easypark.webapp.appShell -> easypark.webapp.authModule      "Activa autenticacion y aplica guards"
        easypark.webapp.appShell -> easypark.webapp.perfilConductor "Ruta al segmento conductor"
        easypark.webapp.appShell -> easypark.webapp.busqueda        "Ruta al segmento conductor"
        easypark.webapp.appShell -> easypark.webapp.reservar        "Ruta al segmento conductor"
        easypark.webapp.appShell -> easypark.webapp.misReservas     "Ruta al segmento conductor"
        easypark.webapp.appShell -> easypark.webapp.dashboard       "Ruta al segmento administrador"
        easypark.webapp.appShell -> easypark.webapp.zonas           "Ruta al segmento administrador"
        easypark.webapp.appShell -> easypark.webapp.ocupacion       "Ruta al segmento administrador"
        easypark.webapp.appShell -> easypark.webapp.puntoControl    "Ruta al segmento administrador"
        easypark.webapp.appShell -> easypark.webapp.alertas         "Ruta al segmento administrador"
        easypark.webapp.appShell -> easypark.webapp.reportes        "Ruta al segmento administrador"

        easypark.webapp.authModule      -> easypark.webapp.almacenSesion "Persiste la sesion autenticada"
        easypark.webapp.perfilConductor -> easypark.webapp.clienteHttp   "Consulta y actualiza"
        easypark.webapp.busqueda        -> easypark.webapp.clienteHttp   "Consulta sedes y espacios"
        easypark.webapp.reservar        -> easypark.webapp.clienteHttp   "Crea y confirma reservas"
        easypark.webapp.misReservas     -> easypark.webapp.clienteHttp   "Consulta y cancela reservas"
        easypark.webapp.dashboard       -> easypark.webapp.clienteHttp   "Consulta indicadores"
        easypark.webapp.zonas           -> easypark.webapp.clienteHttp   "Gestiona sedes y espacios"
        easypark.webapp.ocupacion       -> easypark.webapp.clienteHttp   "Consulta estado de espacios"
        easypark.webapp.puntoControl    -> easypark.webapp.clienteHttp   "Registra movimientos"
        easypark.webapp.alertas         -> easypark.webapp.clienteHttp   "Consulta y resuelve alertas"
        easypark.webapp.reportes        -> easypark.webapp.clienteHttp   "Genera reportes"

        easypark.webapp.almacenSesion -> easypark.webapp.clienteHttp "Inyecta el token JWT"
        easypark.webapp.clienteHttp   -> easypark.api                "Llama a los servicios REST" "JSON/HTTPS"

        easypark.webapp.perfilConductor -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.busqueda        -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.reservar        -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.misReservas     -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.dashboard       -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.zonas           -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.ocupacion       -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.puntoControl    -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.alertas         -> easypark.webapp.bibliotecaUi "Compone con"
        easypark.webapp.reportes        -> easypark.webapp.bibliotecaUi "Compone con"

        // ================================================================
        // Relaciones a nivel de componente - RESTful API
        // ================================================================
        easypark.webapp -> easypark.api.middlewareSeguridad "Envia solicitudes autenticadas" "JSON/HTTPS"
        sensoresIot     -> easypark.api.middlewareSeguridad "Publica el estado de ocupacion" "MQTT/HTTPS"

        easypark.api.middlewareSeguridad -> easypark.api.iamController           "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.profilesController      "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.parkingController       "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.reservationsController  "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.accessController        "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.monitoringController    "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.analyticsController     "Deriva la solicitud autorizada"
        easypark.api.middlewareSeguridad -> easypark.api.notificationsController "Deriva la solicitud autorizada"

        easypark.api.iamController           -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.profilesController      -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.parkingController       -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.reservationsController  -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.accessController        -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.monitoringController    -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.analyticsController     -> easypark.api.serviciosAplicacion "Orquesta"
        easypark.api.notificationsController -> easypark.api.serviciosAplicacion "Orquesta"

        easypark.api.serviciosAplicacion -> easypark.api.modeloDominio      "Opera agregados"
        easypark.api.serviciosAplicacion -> easypark.api.motorPoliticas     "Delega reglas de disponibilidad y alertas"
        easypark.api.serviciosAplicacion -> easypark.api.repositorios       "Lee y escribe"
        easypark.api.serviciosAplicacion -> easypark.api.geolocationGateway "Consulta ubicaciones"
        easypark.api.serviciosAplicacion -> easypark.api.emailGateway       "Dispara correos"
        easypark.api.motorPoliticas      -> easypark.api.repositorios       "Lee estado"

        easypark.api.repositorios       -> easypark.db "Persiste y consulta" "EF Core"
        easypark.api.geolocationGateway -> mapas       "Geocodifica y calcula distancias" "API RESTful/HTTPS"
        easypark.api.emailGateway       -> correo      "Envia correos transaccionales"    "API RESTful/HTTPS"
    }

    views {

        systemContext easypark "SystemContext" "System Context View: EasyPark - Diagrama de Contexto (C4, nivel 1) del sistema EasyPark." {
            include *
            autoLayout tb
        }

        container easypark "Containers" "Container View: EasyPark - Diagrama de Contenedores (C4, nivel 2) del sistema EasyPark." {
            include *
            autoLayout tb
        }

        component easypark.landing "ComponentsLanding" "Component View: EasyPark - Landing Page - Diagrama de Componentes (C4, nivel 3)." {
            include *
            autoLayout tb
        }

        component easypark.webapp "ComponentsWebApp" "Component View: EasyPark - Web Application - Diagrama de Componentes (C4, nivel 3)." {
            include *
            autoLayout tb
        }

        component easypark.api "ComponentsApi" "Component View: EasyPark - RESTful API - Diagrama de Componentes (C4, nivel 3)." {
            include *
            autoLayout tb
        }

        styles {
            element "Person" {
                shape person
                background #1168bd
                color      #ffffff
            }
            element "Software System" {
                background #1168bd
                color      #ffffff
            }
            element "External" {
                background #999999
                color      #ffffff
            }
            element "Container" {
                background #438dd5
                color      #ffffff
            }
            element "Component" {
                background #85bbf0
                color      #000000
            }
            element "Database" {
                shape      cylinder
                background #1168bd
                color      #ffffff
            }
        }
    }
}
