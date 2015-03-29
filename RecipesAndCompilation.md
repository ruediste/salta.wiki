_how Salta creates construction recipes and compiles them_

### Recipes and Compilation

To achieve short startup times, Salta builds the object graph lazily, just as needed. To achieve hight performance, byte code is generated to perform object instantiation. This led to the following stages of initialization:

1. Configuration: During the configuration phase, the `configure()` method of all modules is executed. Bindings are collected, `@Provides` methods of modules

**WORK IN PROGRESS**