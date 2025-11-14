# Directrices de Desarrollo para Claude Code - Panel de Gestión

Este documento define las reglas, patrones y tecnologías utilizadas en este proyecto. Úsalo como guía para generar código consistente y de alta calidad.

## 🎯 Principios Fundamentales

- **Mantén la coherencia**: Sigue siempre los patrones existentes en el código
- **No añadas comentarios** a menos que se solicite explícitamente
- **Prefiere editar archivos existentes** antes que crear nuevos
- **Nunca crees documentación** (*.md) a menos que se solicite

## 📋 Configuración del Proyecto

- **Lenguaje:** Ruby 3.4.4
- **Framework:** Ruby on Rails 8
- **Base de Datos:** MySQL
- **Testing:** RSpec con FactoryBot
- **Despliegue:** Docker + Kubernetes
- **Borrado Lógico:** Gema `Discard` obligatoria en todos los modelos

## 🏗️ Arquitectura MVC + Servicios y Decorators

### Controladores (Controllers)
- **Una sola responsabilidad**: Recibir petición → Llamar servicio → Responder
- **Prohibido ActiveRecord directo**: Nunca uses `User.find`, `product.save`, etc.
- **Variables para vistas**: Siempre usar decorators de Draper (`@user = Users::UserShowDecorator.decorate(user)`)
- **Autorización**: Usar Pundit con `authorize @record`

```ruby
class UsersController < ApplicationController
  def show
    user = ::Base::Find.execute(klass: User, id: params[:id])
    authorize user
    @user = Users::UserShowDecorator.decorate(user)
  end

  def create
    authorize User
    user = ::Users::Create.execute(user_params)
    if user.valid?
      @user = Users::UserShowDecorator.decorate(user)
      redirect_to admin_user_path(user), notice: 'Usuario creado exitosamente.'
    else
      @flash_notification = user.errors.full_messages
      render :new
    end
  end
end
```

### Servicios (Service Objects)
- **Heredar de BaseService**: Todos los servicios extienden `BaseService`
- **Servicios de búsqueda**: Heredar de `Base::Search`
- **Una responsabilidad por servicio**: Cada servicio hace una cosa
- **Composición**: Los servicios pueden llamar a otros servicios
- **Sin métodos privados por defecto**: El código debe estar directamente en `service_execute` sin métodos auxiliares
- **Extracción a nuevo servicio**: Solo crear métodos privados si:
  - La lógica se usa en múltiples lugares del proyecto (crear servicio nuevo)
  - La lógica es demasiado larga/compleja (valorar servicio nuevo)

```ruby
class BaseService
  def self.execute(*args, **kwargs, &block)
    new(*args, **kwargs, &block).execute
  end

  def execute
    service_execute
  end

  def service_execute
    raise 'Must be implemented by subclasses'
  end
end

module Users
  class Create < BaseService
    def initialize(name:, surname:, email:, password:, password_confirmation:)
      @name = name
      @surname = surname
      @email = email
      @password = password
      @password_confirmation = password_confirmation
    end

    def service_execute
      User.create!(
        name: @name,
        surname: @surname,
        email: @email,
        password: @password,
        password_confirmation: @password_confirmation
      )
    end
  end
end
```

### Modelos (Models)
- **Modelos delgados**: Solo validaciones, asociaciones, scopes y métodos sin parámetros
- **Borrado lógico obligatorio**: `include Discard::Model` y `default_scope -> { kept }`
- **Si necesita parámetros externos**: Debe ser un servicio

```ruby
class User < ApplicationRecord
  include Discard::Model
  default_scope -> { kept }
  
  rolify
  devise :database_authenticatable, :confirmable, :recoverable, 
         :rememberable, :trackable, :registerable

  validates_presence_of :name, :surname, :email, :locale
  validates_uniqueness_of :email
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, confirmation: true

  def active_for_authentication?
    super && has_role?(:admin) && enabled?
  end

  def full_name
    "#{name} #{surname}".strip
  end
end
```

### Vistas (Views)
- **Vistas tontas**: Solo renderizar, sin lógica
- **Información via decorators**: Todas las variables `@` son decorators

### Decorators (Draper)
- **Lógica de presentación**: Formateo, combinación de campos, HTML simple
- **Un decorator por modelo principal**

```ruby
class Users::UserShowDecorator < Draper::Decorator
  delegate_all
  delegate :to_key, :to_param, :persisted?, :model_name, to: :object

  def telephone
    object.telephone || "N/A"
  end

  def available_roles
    Role.all
  end
end
```

## 🔐 Autenticación y Autorización

- **Autenticación**: Devise
- **Roles**: Rolify (`user.add_role(:admin)`)
- **Permisos**: Pundit (`authorize @record`, `policy(@record).action?`)
- **Políticas**: Crear en `app/policies/`

## 📦 Gemas Principales

```ruby
gem 'devise'     # Autenticación
gem 'pundit'     # Autorización
gem 'rolify'     # Gestión de roles
gem 'draper'     # Decorators
gem 'discard'    # Borrado lógico
gem 'rails-i18n' # Internacionalización
```

## 🧪 Testing con RSpec

```ruby
# spec/models/user_spec.rb - Validaciones y métodos
# spec/services/users/create_spec.rb - Lógica de negocio
# spec/requests/users_spec.rb - Integración HTTP
# spec/factories/users.rb - FactoryBot para datos
```

## 🎛️ Comandos de Desarrollo

Ejecutar siempre tras cambios significativos:
```bash
bundle exec rspec        # Tests
bundle exec rubocop      # Linter
rails db:migrate        # Migraciones
```

## 🚀 Futuras Extensiones

- **API**: Grape + grape-swagger
- **Documentación API**: Swagger automático
- **Respuestas API**: Decorators via grape-entity

## 🎯 Reglas de Implementación

1. **Busca patrones existentes** antes de crear nuevos
2. **Sigue las convenciones** del proyecto (nombres, estructura)
3. **Usa las librerías** ya incluidas en el Gemfile
4. **Mantén la consistencia** en el estilo de código
5. **Nunca hardcodees** valores de configuración
6. **Implementa tests** para nueva funcionalidad
7. **Valida entrada** de usuarios en servicios
8. **Gestiona errores** apropiadamente

---
*Generado para Claude Code - Mantén este archivo actualizado con cambios arquitectónicos*