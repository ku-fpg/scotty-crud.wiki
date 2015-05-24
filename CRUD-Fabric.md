The idea here is we have different types of portals, and automatically manage permissions.

   | Behavior | Operations | Example
---|--------|------------|---------
**Q** | A query / function `Value -> IO Value`. | POST      | Login credentials
E | A modifiable JSON record.               | PUT / GET | HW submission
B | Internal Behavior                       | GET       | Summation of submissions

**Q** should be done via JSON-RPC.

**E** is our basic idiom. Think of it like updating a file, though we should use a DB, via an abstraction.

**B** is a virtual Behavior, that depends on other behavior. A example would be what I student sees if a homework is graded. Should this be pull or push based?

Also: An external behavior can read a portal, and push the results back to a (different) portal.


