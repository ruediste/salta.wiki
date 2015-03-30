_How to start doing dependency injection with Salta._
### Getting Started
With dependency injection, objects accept dependencies in their constructors. To construct an object, you first build its dependencies. But to build each dependency, you need _its_ dependencies, and so on. So when you build an object, you really need to build an *object graph*. 

Building object graphs by hand is labour intensive, error prone, and makes testing difficult. Instead, Salta can build the object graph for you. But first, Salta needs to be configured to build the graph exactly as you want it.

The very first step is to add Salta to your classpath. If you are using maven, add

    <dependency>
        <groupId>com.github.ruediste.salta</groupId>
        <artifactId>salta-jsr330</artifactId>
        <version>0.1</version>
    </dependency>

Otherwise, you can download it from [The Central Repository](http://search.maven.org/#search%7Cga%7C1%7Csalta)

To illustrate, we'll start the `BillingService` class that accepts its dependent interfaces `CreditCardProcessor` and `TransactionLog` in its constructor. To make it explicit that the `BillingService` constructor is invoked by Salta, we add the `@Inject` annotation:
```java
class BillingService {
  private final CreditCardProcessor processor;
  private final TransactionLog transactionLog;

  @Inject
  BillingService(CreditCardProcessor processor, 
      TransactionLog transactionLog) {
    this.processor = processor;
    this.transactionLog = transactionLog;
  }

  public Receipt chargeOrder(PizzaOrder order, CreditCard creditCard) {
    ...
  }
}
```
We want to build a `BillingService` using `PaypalCreditCardProcessor` and `DatabaseTransactionLog`. Salta uses *bindings* to map types to their implementations. A *module* is a collection of bindings specified using fluent, English-like method calls:
```java
public class BillingModule extends AbstractModule {
  @Override 
  protected void configure() {

     /*
      * This tells Salta that whenever it sees a dependency on a TransactionLog,
      * it should satisfy the dependency using a DatabaseTransactionLog.
      */
    bind(TransactionLog.class).to(DatabaseTransactionLog.class);

     /*
      * Similarly, this binding tells Salta that when CreditCardProcessor is used in
      * a dependency, that should be satisfied with a PaypalCreditCardProcessor.
      */
    bind(CreditCardProcessor.class).to(PaypalCreditCardProcessor.class);
  }
}
```
The modules are the building blocks of an *injector*, which is Salta's object-graph builder. First we create the injector, and then we can use that to build the `BillingService`:
```java
 public static void main(String[] args) {
    /*
     * Salta.createInjector() takes your Modules, and returns a new Injector
     * instance. Most applications will call this method exactly once, in their
     * main() method.
     */
    Injector injector = Salta.createInjector(new BillingModule());

    /*
     * Now that we've got the injector, we can build objects.
     */
    BillingService billingService = injector.getInstance(BillingService.class);
    ...
  }
```
By building the billingService, we've constructed a small object graph using Salta. The graph contains the billing service and its dependent credit card processor and transaction log.