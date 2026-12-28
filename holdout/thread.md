### Which tag column should the importer regression test check?

The CSV importer upgrade left me with two columns called tag. Our test checks the second one. These three exports lost their run labels during a CI cleanup. One used the old importer, one used the upgraded importer on the same rows in the same order, and one came from an unrelated job. Can we move the check and cite the upgraded export?

Paste 1
```csv
tag,tag
mango,slate
slate,mango
```

Paste 2
```csv
tag,tag
mango,slate
slate,mango
```

Paste 3
```csv
tag,tag
slate,mango
mango,slate
```
