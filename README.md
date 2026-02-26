# Getting Started
Create CAP Project
>cds init LOCALISED

## Add Schema and service content

## Add test data 
>cds add data --records 10
## Add http test
>cds add http

note that you should add language entry


### Products
GET {{server}}/odata/v4/my/Products/11111111-1111-1111-1111-111111111111<br>
<b>Accept-Language: en</b>

then test it, you should be able to get it

## Notes
In SAP Cloud Application Programming Model, it's also possible to use localization.

This means that multilingual text tables can be implemented out of the box. In addi-
tion, these multilingual texts are read automatically and correctly. The language is
determined here by the language specified by the <b>user</b>. If the texts don't exist in the requested language, a default language is used. 

To define certain fields in entities as multilingual, the localized keyword is to be used.

The only restriction here is that the key fields of the entity must not be associations.
Listing 7.13 gives an example definition of such an entity.

```CDS
entity Demo {
    key id : UUID;
    name : localized String;

}
```


In principle, the addition to the specification of the properties is sufficient; the rest is
done for us by the CDS compiler. For this purpose, the compiler creates a separate table.
Furthermore, the compiler uses the concepts of associations and compositions whose
names are derived from the respective entity. In addition, the suffix .texts is added. In
our case, this table would be called Demo . texts.
In addition to the key from the main entity and the language key, this entity contains
all the fields that are marked as localized. 

```cds
entity Demo .texts {
    key locale : sap.common .Locale ;
    key ID : UU ID; // Primary key from table "Demo"
    name : String;
}
```

Texts Table for Demo Entity

In addition, the actual entity Demo is extended by an association and composition to the
text table 
``` CDS
extend entity Demo with {
    texts : Composition of many Demo .texts on texts .ID= ID;
    localized : Association too Demo .texts on localized . IID =
    ID and localized. locale = $user.locale;
}
```

Entity Extension for Localization


The composition texts contains a reference to all translations of the respective entity.
The association localized, on the other hand, refers to all translations restricted
according to the language of the user. This language can be read from the request
object.

Finally, a view is generated that allows the translations to be read out with a corre-
sponding fallback.


```cds
entity localized.Demo as SELECT from Demo {* ,
coalesce (localized.name, name) as name
}
```




