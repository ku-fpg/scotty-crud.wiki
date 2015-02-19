JSON CRUD is a trivial file format, especially for this Haskell package.
There are variants of this format. It a representation of rows of named columns,
with each row having a unique **id**, called "id". There are three variants.

 * [Normalized DB format] List of rows with unique tags.
 * [DB format] List of rows with unique tags, in an temporal order (later records overwrite earlier ones) + delete operations.
 * [Tag Delta DB format] List of rows with unique tags, with a minimal number of columns per row.


## JSON CRUD DB format

The file format is a flat file of JSON records,
with changes appended to the end of the file only. There is always an "id" field in a record,
and later records (as per the "id" value) overwrite earlier records.

    {"id":"ABCD","firstname":"Roger","lastname":"Rabbit","age":21} 

These JSON records/rows are stored on individual lines in the file, for readability only.
Note that the list of records is not a JSON array, because we support appending to a file.

There are two other kinds of records in the file: delete records and shutdown records.
 
    { "delete":"<ID>" }  -- deletes the <ID>
    { "shutdown":"<message>" } -- informational only; no semantics

A compressed/normalized DB file will never contain any deletes or shutdowns.

## JSON normalized DB format

A list of JSON records, every record has a unique id tag.

If you compare two DB's, or compress a DB, you output the result in JOSN normalized DB format.

## JSON minimal difference format

A list of minimal JSON records, every record has a unique id tag, and **only** the columns that have changed
for each individual row.



