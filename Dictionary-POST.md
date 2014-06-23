###### Request

    POST /users HTTP/1.1
    User-Agent: curl/7.30.0
    Host: backbonejs-beginner.herokuapp.com
    Accept: */*
    Content-Type: application/json
    Content-Length: 52
    
    {"lastname":"Lloyd","age":99,"firstname":"Harold"}

###### Response

    HTTP/1.1 200 OK
    Access-Control-Allow-Headers: X-Requested-With, X-HTTP-Method-Override, Content-Type, Accep
    Access-Control-Allow-Methods: POST, GET, PUT, DELETE, OPTIONS
    Access-Control-Allow-Origin: *
    Content-Type: application/json
    Date: Mon, 23 Jun 2014 21:53:18 GMT
    X-Powered-By: Express
    Content-Length: 78
    Connection: Close
    
    {"firstname":"Harold","lastname":"Lloyd","age":99,"id":"hwsbmevyd3icbu56gey6"}
