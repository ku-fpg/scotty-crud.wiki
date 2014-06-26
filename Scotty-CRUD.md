scotty-crud provided a RESTful API for a collection. It is intended as a web server for [backbonejs]
(http://backbonejs.org/). Here is the supported RESTful API. **URL** is the URL root of the resource,
and **ID** is a server-generated unique tag for the resources in the collection resource. There are
no nested resources, as suggested by backbonejs. Instead, think of each collection resource as a DB table,
and each model resource as a DB row in a specific DB table.

#### See also

 * http://www.restapitutorial.com/lessons/httpmethods.html
 * http://backbonetutorials.com/
 * https://github.com/tfredrich/RestApiTutorial.com/raw/master/media/RESTful%20Best%20Practices-v1_2.pdf

### CRUD Operations

Operation  | HTTP                   | Transcript           | Notes
---------- | ---------------------- | -------------------- | ----
Create	   | POST /**URL**          | [[Dictionary POST]]  | Request Body is the JSON object; returns with new `id`.
Read 	   | GET /**URL**           | [[Dictionary GET]] | Gets list of complete `Collection`, in JSON format
  	   | GET /**URL**/**ID**    | [[Model GET]] | Gets value of **ID**'s `Model`, in JSON format
Update     | PUT /**URL**/**ID**    | [[Model PUT]] | Update a named `Model`, inside the URL `Collection`
Delete     | DELETE /**URL**/**ID** | [[Model DELETE]] | Remove named `Model` from the URL `Collection`

There are also other operations, which admin in nature. To summarize:

URL             | GET | POST | PUT | DELETE | OPTIONS | HEADER |
--------------- | --- | ---- | --- | ------ | ------- | -------| 
/**URL**        | :white_check_mark: | :white_check_mark: | - | - | :white_check_mark: | :white_check_mark: |
/**URL**/**ID** | :white_check_mark: | - | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: |

There are also pre-flight checks if you are x-domain

Operation  | HTTP                    | Transcript           | Notes
---------- | ----------------------- | -------------------- | ----
Pre-flight | OPTIONS /**URL**        | [[Dictionary OPTIONS ]]  | Request permissions to use x-domain |
           | OPTIONS /**URL**/**ID** | [[Model OPTIONS ]]  | Request permissions to use x-domain |

--------------------

Other
-----

 * Do we need to support the OPTIONS request? 
 * What about the HEADER request?
