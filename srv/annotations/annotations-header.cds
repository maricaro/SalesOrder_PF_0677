using {Header as service} from '../service'; 

// Titulos
annotate service.Header with {
    SalesO      @title : 'Sales Order';
    FIRSTNAME   @title : 'First Name';
    LASTNAME    @title : 'Last Name';
    EMAIL       @title : 'Email';
    COUNTRY     @title : 'Country';    
    ORDERSTATUS @title : 'Order Status';
    RATING      @title: 'Rating';
    
}

//annotate service.Products with {
//    supplier    @Common: {
//        Text           : supplier.supplierName,
//    };
//};

annotate service.Header with @(

// Header Info
 UI.HeaderInfo                     : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Sales Order',
        TypeNamePlural: 'Sales Orders',
        Title         : {
            $Type: 'UI.DataField',
            Value: FIRSTNAME
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: SalesO
        }
    },

// Filtros - Selection Fields
    UI.SelectionFields                : [
        SalesO,
        COUNTRY,
        CREATEON,
        ORDERSTATUS_code        
    ],

// Line ITEM
 UI.LineItem : [
    {
        $Type : 'UI.DataField',
        Value : SalesO
    },        
    {
        $Type : 'UI.DataField',
        Value : FIRSTNAME,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '10rem'
            }             
    },    
    {
        $Type : 'UI.DataField',
        Value : LASTNAME,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '10rem'
            }             
    },   
    {
        $Type : 'UI.DataField',
        Value : EMAIL,        
    },    
    {
        $Type : 'UI.DataField',
        Value : COUNTRY,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '10rem'
            }             
    },       
       {
        $Type       : 'UI.DataField',
        Value       : ORDERSTATUS.name,
        Criticality : ORDERSTATUS.criticality
    }, 
    {
        $Type  : 'UI.DataFieldForAnnotation',
        Target : @UI.DataPoint,
        Label  : 'Average Rating',
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '10rem'
            }             
    },                         
 ],

    UI.DataPoint                      : {
        $Type        : 'UI.DataPointType',
        Value        : RATING,
        Visualization: #Rating,
        Title        : 'Star Ratings'
    },
) ;

