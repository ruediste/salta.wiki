_Salta's Extenstion points for authors of frameworks, extensions and plugins_

Salta has been designed form the ground up to be very flexible. It is split into a core module, a standard module and multiple API modules. The core and the standard module are packaged together in the `salta-core` jar. These two modules do not provide an API intended to be widely used from an application. However, applications are free to use the core and the standard module to customize dependency injection. Details see below.

The main API visible to applications resides in API modules. Currently there is `salta-jsr330` and `salta-guice`. `Salta-jsr330` utilizes the javax.inject annotations and provides a Guice like configuration DSL. `Salta-guice` duplicates most of the Guice API and is intended as drop-in replacement for Guice. However, the SPI is missing, so you have to reimplement you guice customizations using Salta.

### Core Module
The Core module defines the central concepts of the injection framework. It ensures predictable injection and provides the compilation infrastructure. There is no configuration DSL.

 * **Core Dependency Key:**
A dependency key represents a dependency which should be constructed. This can be an injection point (constructor or method parameter, field) or a programmatic lookup (Injector.getInstance(...)). 

 * **Creation Rules:**
Creation Rules allow to create dependency key specific instances. The created instances can not take part in scoping.

 * **Static Bindings:**
If no creation rule has been found for a key, the static bindings are evaluated. First, each binding is matched against the key. If multiple bindings match, and error is raised. If a single binding is found, it is asked to create an instance. At this time the binding does not have access to the key anymore, thus the created instance can not be injection point specific.

 * **JIT Binding Key:**
If no static binding is found, a JIT binding key is constructed from the dependency key using the JIT binding key rules. This key is then matched against the JIT binding rules. The first matching rule creates a JIT binding. The JIT binding is stored using the JIT binding key and used if the same key is requested afterwards.

    This scheme for JIT bindings is somewhat complicated, but it enables to achieve predictable bindings while allowing to share JIT bindings between different injection points:

    It is trivially clear that the JIT binding beeing constructed does not depend on the JIT bindings already created. They are simply not used in the algorithm. Sharing between injection points is possible by making sure the injection points map to the same JIT binding key.

 * **Recipes and Compilation:**
Creation rules, static bindings and JIT bindings all produce recipes which are then compiled to byte code. 

 * **Scopes:** Scopes are used to reuse a single instance multiple times, or to inject a different instance in different threads. Only instances provided by bindings can be scoped, since the binding is used to identify the instance to be injected. Scoping happens after the instance creation
 
 * **Locking:**
Salta uses coarse grained locking to control concurrency. The recipe lock is acquired whenever a new dependency key is processed and held during binding matching, recipe creation and compilation. It should be used as well if scopes need synchronization.

 * **Circular Dependencies:**
Salta does not support circular dependencies. There is simply no way to make them work in a predictable way. Where should cycles be broken? If you encounter a circular dependency, use a provider to resolve it.

### Standard Module
The standard module contains common code to implement a guice-like dependency injection framework on top of the core module. It provides fine grained customization points and organizes the cooperation between different modules. 

Care has been taken not to include any API components typically used directly by an application. Providing the API is the responsibility of the API modules.

 * **Standard Instance Construction:** The standard module splits instance construction into the following steps: instantiation, members injection, initialization and enhancement. Each of these aspects can be configured using rules or factories in the `StandardInjectorConfiguration`. This allows for a very fine grained customization of each of these aspects.

 * **Modules:** Modules group bindings and configuration options together. They are used to configure salta.
 
 * **Binding DSL:** An implementation of the Guice binding DSL is provided using the standard JRE functional interfaces. This implementation is typically wrapped by the API module for easy API implementation.

### Examples

Log a warning for each static injection in your Modules:
```java
  public void warnOfStaticInjections(Module... modules) { 
    for (Element element : Elements.getElements(modules)) { 
      element.acceptVisitor(new DefaultElementVisitor<Void>() { 
        @Override 
        public Void visit(StaticInjectionRequest element) { 
          logger.warning("Static injection is fragile! Please fix " 
              + element.getType().getName() + " at " + element.getSource()); 
          return null; 
        } 
      }); 
    } 
  } 
```