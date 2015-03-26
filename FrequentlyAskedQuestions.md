### Frequently Asked Questions

##### How do I inject configuration parameters?
You need a binding annotation to identify your parameter. Create an annotation class that defines the parameter:
```java
/**
 * Annotates the URL of the foo server.
 */
@Retention(RetentionPolicy.RUNTIME)
@Target({ElementType.FIELD, ElementType.PARAMETER})
@BindingAnnotation
public @interface FooServerAddress {}
```
Bind the annotation to its value in your module:
```java
public class FooModule extends AbstractModule {
  private final String fooServerAddress;

  /**
   * @param fooServerAddress the URL of the foo server.
   */
  public FooModule(String fooServerAddress) {
    this.fooServerAddress = fooServerAddress;
  }

  @Override public void configure() {
    bindConstant().annotatedWith(FooServerAddress.class).to(fooServerAddress);
    ...
  }
}
```
Finally, inject it into your class:
```java
public class FooClient {

  @Inject
  FooClient(@FooServerAddress String fooServerAddress) {
    ...
  }
```
You may save some keystrokes by using Salta's built-in `@Named` binding annotation rather than creating your own.

##### How do I load configuration properties?
Use [Names.bindProperties()](http://google.github.io/guice/api-docs/latest/javadoc/com/google/inject/name/Names.html#bindProperties(com.google.inject.Binder,%20java.util.Properties)) to create bindings for each of the properties in a configuration file.

##### How do I pass a parameter when creating an object via Salta?
You can't directly pass a parameter into an injected value. But you can use Salta to create a `Factory`, and use that factory to create your object.
```java
public class Thing {
  // note: no @Inject annotation here
  private Thing(A a, B b) {
    ...
  }

  public static class Factory {
    @Inject
    public Factory(A a) { ... }
    public Thing make(B b) { ... }
  }
}
```

```java
public class Example {
  @Inject
  public Example(Thing.Factory factory) { ... }
}
```
See [[AssistedInject]], which can be used to remove the factory boilerplate.

##### How can I inject an inner class?
Salta doesn't support this.  However, you can inject a _nested_ class (sometimes called a "static inner class"):
```java
class Outer {
  static class Nested {
    ...
  }
}
```

##### How to inject class with generic type?
You may need to inject a class with a parameterized type, like `List<String>`:
```java
class Example {
  @Inject
  void setList(List<String> list) {
    ...
  }
}
```
You can use a [TypeToken](http://docs.guava-libraries.googlecode.com/git/javadoc/com/google/common/reflect/TypeToken.html) to create the binding. `TypeToken` is a special class that allows you to specify a full parameterized type.
```java
  @Override public void configure() {
    bind(new TypeToken<List<String>>() {}).toInstance(new ArrayList<String>());
  }
```

Alternately, you can use an @Provides method.
```java
 @Provides List<String> providesListOfString() {
   return new ArrayList<String>();
 }
```

##### How can I inject optional parameters into a constructor?
Simply annotate the parameter with `@InjectionOptional`

##### How do I inject a method interceptor?
In order to inject dependencies in an AOP `MethodInterceptor`, use `requestInjection()` alongside the standard `bindInterceptor()` call.
```java
public class NotOnWeekendsModule extends AbstractModule {
  protected void configure() {
    MethodInterceptor interceptor = new WeekendBlocker();
    requestInjection(interceptor);
    bindInterceptor(any(), annotatedWith(NotOnWeekends.class), interceptor);
  }
}
```

Another option is to use Binder.getProvider and pass the dependency in the constructor of the interceptor.
```java
public class NotOnWeekendsModule extends AbstractModule {
  protected void configure() {
    bindInterceptor(any(),
                    annotatedWith(NotOnWeekends.class),
                    new WeekendBlocker(getProvider(Calendar.class)));
  }
}
```

##### How can I get other questions answered?
Please post your question on [Stack Overflow](http://stackoverflow.com/)