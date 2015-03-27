_support for injection points with other annotations_
_
### Custom Injection Points
In addition to the standard `@Inject`-driven injections, Salta includes hooks for custom injection points. This enables Salta to host other frameworks that have their own injection semantics or annotations. Most developers won't use custom injections directly; but they may see their use in extensions and third-party libraries.

In salta, a `MembersInjector` is responsible for identifying typically fields or methods which need to be set or invoked during instance creation. 