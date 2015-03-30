_how Salta creates construction recipes and compiles them_

### Recipes and Compilation

To achieve short startup times, Salta builds the object graph lazily, just as needed. To achieve hight performance, byte code is generated to perform object instantiation. This leads to the following steps to create instances:

1. **Configuration:** During the configuration phase, the `configure()` method of all modules is executed. The Bindings specified using the `bind()` method or `@Provides` methods are collected. But the classes bound are not yet examinated. Just enough information is captured to quickly determine which binding or rule has to be used for a given `CoreDependencyKey`.
1. **Determine Availability:** To support optional injection points it has to be possible to just determine if a matching instance is available. Bindings and most creation rules can just look at the key to answer this. Typical JIT binding rules need also to check if an injectable constructor exists.
1. **Recipe Creation:** Once it becomes clear that an instance needs to be constructed for an injection point, a compilation recipe is created. The heavy lifting should occur while creating the recipe, since a recipe is typically compiled many times for different injection points. The recipe should contain a very concrete definition of the bytecode to be generated
1. **Compilation:** Finally, a recipe is compiled to a dynamically created class, which is instantiated once and used to create instances.
