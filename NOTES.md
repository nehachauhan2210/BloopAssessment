# Task 1.4 - Written Explanation

## Why AsyncNotifierProvider?
We use `AsyncNotifierProvider` instead of `FutureProvider` because it allows for explicit state management and manual mutations. Unlike `FutureProvider`, which is primarily designed for one-shot asynchronous values, `AsyncNotifier` provides a way to define a logic-heavy state (like our cache-first strategy) and exposes side-effect methods like `refresh()` or `update()` directly within the notifier class. This makes the code more encapsulated and maintainable as the complexity of the data layer grows.

## Benefits of Cache-First Strategy
From the user's perspective, a cache-first strategy prevents the "blank screen" or "loading spinner" experience every time the app is opened. By immediately emitting cached data, the UI is instantly populated with content the user has seen before, providing a perceived performance boost. It ensures the app remains functional in offline scenarios and only updates the UI once fresh data is fetched in the background, minimizing disruptive layout shifts.
