The idea here is we have different types of portals, and automatically manage permissions.

Behavior | Operations | Example
---------|------------|---------
A query / function `Value -> IO Value`. | POST      | Login credentials
A modifiable JSON record.               | PUT / GET | HW submission
Internal Behavior                       | GET       | Summation of submissions

An external behavior can read a portal, and push the results back to a (different) portal.
