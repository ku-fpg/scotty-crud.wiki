The idea here is we have different types of portals, and automatically manage permissions.

   | Behavior | Operations | Example
---|--------|------------|---------
Q | A query / function `Value -> IO Value`. | POST      | Login credentials
E | A modifiable JSON record.               | PUT / GET | HW submission
B | Internal Behavior                       | GET       | Summation of submissions

An external behavior can read a portal, and push the results back to a (different) portal.

Perhasp
