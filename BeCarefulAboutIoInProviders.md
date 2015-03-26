### Be careful about I/O in Providers
The `Provider` interface is convenient for the caller, but it lacks semantics:
  * **Provider doesn't declare checked exceptions.** If you're writing code that needs to recover from specific types of failures, you can't catch `TransactionRolledbackException`. It will be wrapped in a `SaltaException`
  * **Provider doesn't support a timeout.**
  * **Provider doesn't define a retry-strategy.** When a value is unavailable, calling `get()` multiple times may cause multiple failed provisions.
