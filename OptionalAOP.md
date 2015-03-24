_Building Salta without AOP support_
### Optional AOP
Salta 1.0 was available in a single version that included AOP.

In Salta 2.0 and later, AOP is optional. If your platform doesn't support bytecode generation, you can download a version of Salta that doesn't include AOP support. This is most useful for mobile platforms like [Android](http://code.google.com/android/). This version also lacks **fast reflection** and **line numbers in error messages**. For this reason, we recommend Salta+AOP even in applications that don't use method interceptors.

#### Feature Comparison

|   | *Salta 1.0* | *Salta 2.0 no AOP* | *Salta 2.0* | *[GIN](http://code.google.com/p/google-gin)* |
|---|-------------|--------------------|-------------|----------------------------------------------|
| Library size | 544KB | 430KB | 652KB | 0KB (code gen) |
| High performance | ✔ | ✔ | ✔ | ✔ |
| Binding EDSL | ✔ | ✔ | ✔ | ✔ |
| Scopes | ✔ | ✔ | ✔ | ✔ |
| Typesafe | ✔ | ✔ | ✔ | ✔ |
| Fast reflection | ✔ ([cglib](http://cglib.sourceforge.net/)) | | ✔ ([cglib](http://cglib.sourceforge.net/)) | ✔ (code gen) |
| Line numbers in error messages  | ✔ |  | ✔ |  |
| Method interceptors  | ✔ | | ✔ ||  |
| Provider Methods |  | ✔ | ✔ | ✔ |
| Binding overrides |  | ✔ | ✔ |  |
| Tool-friendly SPI |  | ✔ | ✔ |  |
| Child Injectors |  | ✔ | ✔ |  |
| Servlet Support | Scopes Only | ✔ | ✔ |  |
| Error Reporting | Good | Better | Best | Best |

#### Building Salta without AOP
Salta has an ant task that creates a modified copy of the Salta source-tree. The copy uses the [munge](http://publicobject.com/2009/02/preprocessing-java-with-munge.html) preprocessor to remove all bytecode-dependent APIs. Use the following commands to build Salta without AOP support:
```bash
ant no_aop
cd build/no_aop/
ant dist 
```

Building with Maven automatically generates a no_aop artifact.