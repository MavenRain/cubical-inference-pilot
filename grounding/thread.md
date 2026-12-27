### Did the importer upgrade change the order of the two tag fields?

My regression test checks the second tag. I have three exports and lost the run labels. One is the old importer, another is the upgraded importer and one is from an unrelated job. Both importers saw the same two rows in the same order. Which exports can we compare?

Paste 1
```csv
tag,tag
cedar,lilac
lilac,cedar
```

Paste 2
```csv
tag,tag
lilac,cedar
cedar,lilac
```

Paste 3
```csv
tag,tag
lilac,cedar
cedar,lilac
```
