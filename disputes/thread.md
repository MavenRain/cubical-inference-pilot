### Upgrading the CSV importer might have swapped my tag values

The two tag columns have identical headers. The order matters to our import tests. I ran the old and upgraded importers on the same two rows, but an unrelated export got mixed in with the results. Can you tell which outputs belong to the upgrade comparison?

Paste 1
```csv
tag,tag
denim,apricot
apricot,denim
```

Paste 2
```csv
tag,tag
apricot,denim
denim,apricot
```

Paste 3
```csv
tag,tag
denim,apricot
apricot,denim
```
