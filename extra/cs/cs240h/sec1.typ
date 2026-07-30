#import "preamble.typ": *

= Exceptions

The `error` function can be used to throw errors. In the `IO` monad `catch` can be used to catch them as well, for example
```haskell
tryEval :: a -> IO( Maybe a )
tryEval x = (return (Just a)) `catch` \(SomeException _) -> return Nothing
```
The `Either a b` type can instead simulate exceptions in pure code, where `b` represents a successful computation and `a` an exception message. Its monad implementation allows chaining of possibly failing computations similar to the Maybe monad.

== Concurrency

There are several useful functions for using threads.

```haskell
forkIO :: IO () -> IO ThreadId    -- creates a new thread
throwTo :: Exception e => ThreadId -> e -> IO ()
killThread :: ThreadId -> IO ()   -- = flip throwTo ThreadKilled
threadDelay :: Int -> IO ()       -- sleeps for # of µsec
myThreadId :: IO ThreadId
```

The `MVar` type lets threads share data between each other.

```haskell
newMVar :: a -> IO (MVar a)

takeMVar :: MVar a -> IO a -- empties the MVar
putMVar :: MVar a -> a -> IO ()
```
If an `MVar` is empty when `takeMVar` is called or full when `putMVar` is called, the thread will sleep until the action is possible.

By default, all Haskell threads run in a single OS thread, but with the `-threaded` GHC argument they run on seperate threads instead. Bound threads are bound to OS threads, and unbound can share multiple threads so are faster. `runInUnboundThreads` can be used to guarentee the performacne increase, however blocking unbound threads can block the entire program.

To avoid race conditions, the `mask` function can be used.
```haskell
mask :: ((forall a. IO a -> IO a) -> IO b) -> IO b
```
`mask $ \f -> b` runs action `b` whilst blocking any thread that attempst to raise an error in the current thread, whilst running an action through `f` can temporarily unmask exceptions.

The `backet` function simplifies its use. It runs the first argument masked, then runs the final argument and runs the middle argument either at the end or after an exception.
```haskell
bracket :: IO a -> (a -> IO b) -> (a -> IO c) -> IO c
```


