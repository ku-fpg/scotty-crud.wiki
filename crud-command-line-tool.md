There are various tools provided, via the `crud` command.
The rule is we read where possible from stdin, unless
we plan to update a file.

## crud server

Serve up db.json as a RESTful CRUD on URL path /db.json, port 3000, using scotty.

    crud [--read-only] server 3000 db.json [db2.json ...]

## crud compress

You can act on stdin, and output to stdout.

    crud compress < input.json > compressed-output.json

or you can compress in-place.

    crud compress db.json

## crud table

This displays a db in tabular form, sending the output to stdout.

    crud table < input.json | less

## crud update

This updates the db with input from a list of deltas. If the join option is used, 
then we join the old and new row, rather than just replace the old row.

     crud [--join] update db.json < delta.json


