## Speed
Salta uses bytecode generation to speed up instantiation. Expect a 10x to 30x speedup over Guice for common cases.

### Bechmark Results
We use different workloads to test the performance of Salta and compare it to Guice. Code generation is used to create large class graphs. All benchmarks are executed on a 
**Intel(R) Core(TM) i7-3820 CPU @ 3.60GHz** with 16GB RAM, running Ubuntu Linux.

In the TREE workload, each class depends on 10 other classes, except for the leaf classes. The depth of the tree is varied. The number of classes in the tree is

 * 1 for depth 0 
 * 11 for depth 1 
 * 111 for depth 2
 * 1111 for depth 3 
 * 11111 for depth 4 

The dependencies are injected using constructors, methods or fields. Also, the visibility of the constructors, members or field is varied  between public, package, protected and private.


# Results for depth 1:

|               Label|          Visibility|           Injection|             Speedup|
|----|----|----|----|
|        Startup.bind|             PACKAGE|         CONSTRUCTOR|                0.96|
|        Startup.bind|             PACKAGE|               FIELD|                0.96|
|        Startup.bind|             PACKAGE|              METHOD|                0.99|
|        Startup.bind|             PRIVATE|         CONSTRUCTOR|                0.97|
|        Startup.bind|             PRIVATE|               FIELD|                1.02|
|        Startup.bind|             PRIVATE|              METHOD|                0.95|
|        Startup.bind|           PROTECTED|         CONSTRUCTOR|                0.92|
|        Startup.bind|           PROTECTED|               FIELD|                0.98|
|        Startup.bind|           PROTECTED|              METHOD|                0.95|
|        Startup.bind|              PUBLIC|         CONSTRUCTOR|                1.01|
|        Startup.bind|              PUBLIC|               FIELD|                0.95|
|        Startup.bind|              PUBLIC|              METHOD|                1.03|
|         Startup.jit|             PACKAGE|         CONSTRUCTOR|                0.90|
|         Startup.jit|             PACKAGE|               FIELD|                0.92|
|         Startup.jit|             PACKAGE|              METHOD|                0.94|
|         Startup.jit|             PRIVATE|         CONSTRUCTOR|                0.95|
|         Startup.jit|             PRIVATE|               FIELD|                0.90|
|         Startup.jit|             PRIVATE|              METHOD|                0.97|
|         Startup.jit|           PROTECTED|         CONSTRUCTOR|                0.93|
|         Startup.jit|           PROTECTED|               FIELD|                0.92|
|         Startup.jit|           PROTECTED|              METHOD|                0.91|
|         Startup.jit|              PUBLIC|         CONSTRUCTOR|                0.95|
|         Startup.jit|              PUBLIC|               FIELD|                0.95|
|         Startup.jit|              PUBLIC|              METHOD|                0.99|
|     Throughput.bind|             PACKAGE|         CONSTRUCTOR|               19.34|
|     Throughput.bind|             PACKAGE|               FIELD|               22.17|
|     Throughput.bind|             PACKAGE|              METHOD|               14.60|
|     Throughput.bind|             PRIVATE|         CONSTRUCTOR|               18.21|
|     Throughput.bind|             PRIVATE|               FIELD|               23.01|
|     Throughput.bind|             PRIVATE|              METHOD|               27.95|
|     Throughput.bind|           PROTECTED|         CONSTRUCTOR|               18.56|
|     Throughput.bind|           PROTECTED|               FIELD|               20.58|
|     Throughput.bind|           PROTECTED|              METHOD|               21.45|
|     Throughput.bind|              PUBLIC|         CONSTRUCTOR|               18.55|
|     Throughput.bind|              PUBLIC|               FIELD|               20.37|
|     Throughput.bind|              PUBLIC|              METHOD|               30.21|
|      Throughput.jit|             PACKAGE|         CONSTRUCTOR|               19.40|
|      Throughput.jit|             PACKAGE|               FIELD|               19.83|
|      Throughput.jit|             PACKAGE|              METHOD|               20.63|
|      Throughput.jit|             PRIVATE|         CONSTRUCTOR|               19.36|
|      Throughput.jit|             PRIVATE|               FIELD|               19.74|
|      Throughput.jit|             PRIVATE|              METHOD|               22.64|
|      Throughput.jit|           PROTECTED|         CONSTRUCTOR|               18.78|
|      Throughput.jit|           PROTECTED|               FIELD|               20.24|
|      Throughput.jit|           PROTECTED|              METHOD|               21.98|
|      Throughput.jit|              PUBLIC|         CONSTRUCTOR|               19.00|
|      Throughput.jit|              PUBLIC|               FIELD|               18.99|
|      Throughput.jit|              PUBLIC|              METHOD|               26.73|


# Results for depth 2:

|               Label|          Visibility|           Injection|             Speedup|
|----|----|----|----|
|        Startup.bind|             PACKAGE|         CONSTRUCTOR|                1.14|
|        Startup.bind|             PACKAGE|               FIELD|                1.04|
|        Startup.bind|             PACKAGE|              METHOD|                1.14|
|        Startup.bind|             PRIVATE|         CONSTRUCTOR|                1.11|
|        Startup.bind|             PRIVATE|               FIELD|                1.05|
|        Startup.bind|             PRIVATE|              METHOD|                1.06|
|        Startup.bind|           PROTECTED|         CONSTRUCTOR|                1.19|
|        Startup.bind|           PROTECTED|               FIELD|                1.13|
|        Startup.bind|           PROTECTED|              METHOD|                1.07|
|        Startup.bind|              PUBLIC|         CONSTRUCTOR|                1.13|
|        Startup.bind|              PUBLIC|               FIELD|                1.18|
|        Startup.bind|              PUBLIC|              METHOD|                1.13|
|         Startup.jit|             PACKAGE|         CONSTRUCTOR|                1.09|
|         Startup.jit|             PACKAGE|               FIELD|                1.01|
|         Startup.jit|             PACKAGE|              METHOD|                1.08|
|         Startup.jit|             PRIVATE|         CONSTRUCTOR|                1.06|
|         Startup.jit|             PRIVATE|               FIELD|                1.04|
|         Startup.jit|             PRIVATE|              METHOD|                1.07|
|         Startup.jit|           PROTECTED|         CONSTRUCTOR|                1.08|
|         Startup.jit|           PROTECTED|               FIELD|                1.07|
|         Startup.jit|           PROTECTED|              METHOD|                1.08|
|         Startup.jit|              PUBLIC|         CONSTRUCTOR|                1.19|
|         Startup.jit|              PUBLIC|               FIELD|                1.13|
|         Startup.jit|              PUBLIC|              METHOD|                1.14|
|     Throughput.bind|             PACKAGE|         CONSTRUCTOR|               32.66|
|     Throughput.bind|             PACKAGE|               FIELD|               35.96|
|     Throughput.bind|             PACKAGE|              METHOD|               18.44|
|     Throughput.bind|             PRIVATE|         CONSTRUCTOR|               33.47|
|     Throughput.bind|             PRIVATE|               FIELD|               35.83|
|     Throughput.bind|             PRIVATE|              METHOD|               65.18|
|     Throughput.bind|           PROTECTED|         CONSTRUCTOR|               32.22|
|     Throughput.bind|           PROTECTED|               FIELD|               38.27|
|     Throughput.bind|           PROTECTED|              METHOD|               22.31|
|     Throughput.bind|              PUBLIC|         CONSTRUCTOR|               31.80|
|     Throughput.bind|              PUBLIC|               FIELD|               34.63|
|     Throughput.bind|              PUBLIC|              METHOD|               50.07|
|      Throughput.jit|             PACKAGE|         CONSTRUCTOR|               33.89|
|      Throughput.jit|             PACKAGE|               FIELD|               36.25|
|      Throughput.jit|             PACKAGE|              METHOD|               15.83|
|      Throughput.jit|             PRIVATE|         CONSTRUCTOR|               32.31|
|      Throughput.jit|             PRIVATE|               FIELD|               35.85|
|      Throughput.jit|             PRIVATE|              METHOD|               64.63|
|      Throughput.jit|           PROTECTED|         CONSTRUCTOR|               31.39|
|      Throughput.jit|           PROTECTED|               FIELD|               37.42|
|      Throughput.jit|           PROTECTED|              METHOD|               21.46|
|      Throughput.jit|              PUBLIC|         CONSTRUCTOR|               29.64|
|      Throughput.jit|              PUBLIC|               FIELD|               40.01|
|      Throughput.jit|              PUBLIC|              METHOD|               49.63|


# Results for depth 3:

|               Label|          Visibility|           Injection|             Speedup|
|----|----|----|----|
|        Startup.bind|             PACKAGE|         CONSTRUCTOR|                1.43|
|        Startup.bind|             PACKAGE|               FIELD|                1.33|
|        Startup.bind|             PACKAGE|              METHOD|                1.46|
|        Startup.bind|             PRIVATE|         CONSTRUCTOR|                1.52|
|        Startup.bind|             PRIVATE|               FIELD|                1.32|
|        Startup.bind|             PRIVATE|              METHOD|                1.29|
|        Startup.bind|           PROTECTED|         CONSTRUCTOR|                1.45|
|        Startup.bind|           PROTECTED|               FIELD|                1.32|
|        Startup.bind|           PROTECTED|              METHOD|                1.42|
|        Startup.bind|              PUBLIC|         CONSTRUCTOR|                1.66|
|        Startup.bind|              PUBLIC|               FIELD|                1.57|
|        Startup.bind|              PUBLIC|              METHOD|                1.56|
|         Startup.jit|             PACKAGE|         CONSTRUCTOR|                1.43|
|         Startup.jit|             PACKAGE|               FIELD|                1.29|
|         Startup.jit|             PACKAGE|              METHOD|                1.45|
|         Startup.jit|             PRIVATE|         CONSTRUCTOR|                1.45|
|         Startup.jit|             PRIVATE|               FIELD|                1.27|
|         Startup.jit|             PRIVATE|              METHOD|                1.26|
|         Startup.jit|           PROTECTED|         CONSTRUCTOR|                1.46|
|         Startup.jit|           PROTECTED|               FIELD|                1.28|
|         Startup.jit|           PROTECTED|              METHOD|                1.31|
|         Startup.jit|              PUBLIC|         CONSTRUCTOR|                1.67|
|         Startup.jit|              PUBLIC|               FIELD|                1.60|
|         Startup.jit|              PUBLIC|              METHOD|                1.64|
|     Throughput.bind|             PACKAGE|         CONSTRUCTOR|                4.37|
|     Throughput.bind|             PACKAGE|               FIELD|               23.12|
|     Throughput.bind|             PACKAGE|              METHOD|                8.18|
|     Throughput.bind|             PRIVATE|         CONSTRUCTOR|                3.89|
|     Throughput.bind|             PRIVATE|               FIELD|               23.85|
|     Throughput.bind|             PRIVATE|              METHOD|              240.15|
|     Throughput.bind|           PROTECTED|         CONSTRUCTOR|                4.05|
|     Throughput.bind|           PROTECTED|               FIELD|               22.47|
|     Throughput.bind|           PROTECTED|              METHOD|               44.14|
|     Throughput.bind|              PUBLIC|         CONSTRUCTOR|               24.38|
|     Throughput.bind|              PUBLIC|               FIELD|               26.32|
|     Throughput.bind|              PUBLIC|              METHOD|               41.08|
|      Throughput.jit|             PACKAGE|         CONSTRUCTOR|                3.84|
|      Throughput.jit|             PACKAGE|               FIELD|               23.04|
|      Throughput.jit|             PACKAGE|              METHOD|                7.05|
|      Throughput.jit|             PRIVATE|         CONSTRUCTOR|                3.62|
|      Throughput.jit|             PRIVATE|               FIELD|               23.58|
|      Throughput.jit|             PRIVATE|              METHOD|               64.01|
|      Throughput.jit|           PROTECTED|         CONSTRUCTOR|                3.76|
|      Throughput.jit|           PROTECTED|               FIELD|               22.86|
|      Throughput.jit|           PROTECTED|              METHOD|               12.98|
|      Throughput.jit|              PUBLIC|         CONSTRUCTOR|               24.28|
|      Throughput.jit|              PUBLIC|               FIELD|               25.21|
|      Throughput.jit|              PUBLIC|              METHOD|               32.75|


# Results for depth 4:

|               Label|          Visibility|           Injection|             Speedup|
|----|----|----|----|
|        Startup.bind|             PACKAGE|         CONSTRUCTOR|                1.59|
|        Startup.bind|             PACKAGE|               FIELD|                1.37|
|        Startup.bind|             PACKAGE|              METHOD|                1.55|
|        Startup.bind|             PRIVATE|         CONSTRUCTOR|                1.55|
|        Startup.bind|             PRIVATE|               FIELD|                1.33|
|        Startup.bind|             PRIVATE|              METHOD|                1.43|
|        Startup.bind|           PROTECTED|         CONSTRUCTOR|                1.60|
|        Startup.bind|           PROTECTED|               FIELD|                1.39|
|        Startup.bind|           PROTECTED|              METHOD|                1.46|
|        Startup.bind|              PUBLIC|         CONSTRUCTOR|                1.71|
|        Startup.bind|              PUBLIC|               FIELD|                1.58|
|        Startup.bind|              PUBLIC|              METHOD|                1.68|
|         Startup.jit|             PACKAGE|         CONSTRUCTOR|                1.61|
|         Startup.jit|             PACKAGE|               FIELD|                1.32|
|         Startup.jit|             PACKAGE|              METHOD|                1.45|
|         Startup.jit|             PRIVATE|         CONSTRUCTOR|                1.56|
|         Startup.jit|             PRIVATE|               FIELD|                1.35|
|         Startup.jit|             PRIVATE|              METHOD|                1.32|
|         Startup.jit|           PROTECTED|         CONSTRUCTOR|                1.57|
|         Startup.jit|           PROTECTED|               FIELD|                1.24|
|         Startup.jit|           PROTECTED|              METHOD|                1.24|
|         Startup.jit|              PUBLIC|         CONSTRUCTOR|                1.65|
|         Startup.jit|              PUBLIC|               FIELD|                1.56|
|         Startup.jit|              PUBLIC|              METHOD|                1.79|
|     Throughput.bind|             PACKAGE|         CONSTRUCTOR|                4.03|
|     Throughput.bind|             PACKAGE|               FIELD|                3.06|
|     Throughput.bind|             PACKAGE|              METHOD|                2.53|
|     Throughput.bind|             PRIVATE|         CONSTRUCTOR|                4.35|
|     Throughput.bind|             PRIVATE|               FIELD|                3.02|
|     Throughput.bind|             PRIVATE|              METHOD|                3.61|
|     Throughput.bind|           PROTECTED|         CONSTRUCTOR|                4.31|
|     Throughput.bind|           PROTECTED|               FIELD|                3.70|
|     Throughput.bind|           PROTECTED|              METHOD|                5.15|
|     Throughput.bind|              PUBLIC|         CONSTRUCTOR|                9.36|
|     Throughput.bind|              PUBLIC|               FIELD|                5.33|
|     Throughput.bind|              PUBLIC|              METHOD|                4.09|
|      Throughput.jit|             PACKAGE|         CONSTRUCTOR|                4.04|
|      Throughput.jit|             PACKAGE|               FIELD|                3.77|
|      Throughput.jit|             PACKAGE|              METHOD|                3.70|
|      Throughput.jit|             PRIVATE|         CONSTRUCTOR|                3.44|
|      Throughput.jit|             PRIVATE|               FIELD|                3.94|
|      Throughput.jit|             PRIVATE|              METHOD|                4.30|
|      Throughput.jit|           PROTECTED|         CONSTRUCTOR|                4.09|
|      Throughput.jit|           PROTECTED|               FIELD|                3.62|
|      Throughput.jit|           PROTECTED|              METHOD|                4.86|
|      Throughput.jit|              PUBLIC|         CONSTRUCTOR|               15.12|
|      Throughput.jit|              PUBLIC|               FIELD|                5.47|
|      Throughput.jit|              PUBLIC|              METHOD|                4.61|
