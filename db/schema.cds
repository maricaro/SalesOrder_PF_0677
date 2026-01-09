namespace com.logaligroup;

// Aspectos
using {
        cuid,
        managed,
        sap.common.Currencies,
        sap.common.CodeList
} from '@sap/cds/common';


entity Header : cuid, managed {
        SalesO       : String(10);
        EMAIL        : String(40);
        FIRSTNAME    : String(40);
        LASTNAME     : String(40);
        COUNTRY      : String(30);
        CREATEON     : String(10);
        DELIVERYDATE : String(10);
        ORDERSTATUS  : Association to Status; //statu_code
        RATING       : Decimal(3, 2);
        IMAGEURL     : String;        
        toItem       : Composition of many Items
                               on toItem.salesOrder = $self;
};

entity Items : cuid, managed {
        NAME             : String(40);
        DESCRIPTION      : String(40);
        RELEASEDATE      : String(10);
        DISCONTINUEDDATE : String(10);
        PRICE            : Decimal(12, 2);
        HEIGHT           : Decimal(15, 3);
        WIDTH            : Decimal(13, 3);
        DEPTH            : Decimal(12, 2);
        QUANTITY         : Decimal(16, 2);
        CURRENCY         : Association to Currencies;
        salesOrder       : Association to Header;
};

entity Status : CodeList {
    key code        : String enum {
            InStock = 'In Stock';
            OutOfStock = 'Out of Stock';
            LowAvailability = 'Low Availability';
        }
        criticality : Int16; // 1,2,3,5
};

 