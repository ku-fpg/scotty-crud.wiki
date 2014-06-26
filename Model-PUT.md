###### Request

    PUT /users/1 HTTP/1.1
    User-Agent: curl/7.30.0
    Host: backbonejs-beginner.herokuapp.com
    Accept: */*
    Content-Type: application/json
    Content-Length: 61
    
    {"lastname":"Lloyd","age":22,"firstname":"Harold","id":"1"}

###### Response

    HTTP/1.1 200 OK
    Transfer-Encoding: chunked
    Date: Thu, 26 Jun 2014 22:08:22 GMT
    Server: Warp/3.0.0.2
    Content-Type: application/json
    Access-Control-Allow-Origin: *
    Access-Control-Allow-Methods: POST, GET, PUT, DELETE, OPTIONS
    Access-Control-Allow-Headers: X-Requested-With, Content-Type, Accep
    
    03B
    {"lastname":"Lloyd","age":22,"firstname":"Harold","id":"1"}
