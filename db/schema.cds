namespace demo.localized;

using { cuid } from '@sap/cds/common';

entity Products : cuid {
   name : localized String(80);
}

// internally
/*
entity Products.texts {
   key locale : sap.common.Locale;
   key ID : UUID;
}

extend entity Products with{
   texts : Composition of many Products.texts on texts.ID=ID;
   localized: Association to Products.texts on localized.ID = ID and localized.locale = $user.locale
}*/