using CatalogService as service from '../../srv/cat-service';
annotate service.PODetails with @(
   
    UI.SelectionFields : [ 'PO_ID' , 'PARTNER_GUID_NODE_KEY' ,  'LIFECYCLE_STATUS' , 'OVERALL_STATUS' , 'CURRENCY_code' ,   'GROSS_AMOUNT' , 'NET_AMOUNT' , 'TAX_AMOUNT' ],

    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            // Label : 'NODE_KEY',
            Value : NODE_KEY,
        },
        {
            $Type : 'UI.DataField',
            // Label : 'CURRENCY_code',
            Value : CURRENCY_code,
        },
        {
            $Type:'UI.DataFieldForAction',
            Label : 'Increase Price',
            Action : 'CatalogService.increasedPrice',
            Inline: true
        },
        {
            $Type : 'UI.DataField',
            // Label : 'GROSS_AMOUNT',
            Value : GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            // Label : 'NET_AMOUNT',
            Value : NET_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            // Label : 'TAX_AMOUNT',
            Value : TAX_AMOUNT,
        },
        // {
        //     $Type : 'UI.DataField',
        //     // Label : 'LIFECYCLE_STATUS',
        //     Value : LIFECYCLE_STATUS,
        //     Criticality : LSCriticality
        // },
        // {
        //     $Type : 'UI.DataField',
        //     // Label : 'OVERALL_STATUS',
        //     // Value : Overall_status ,
        //     // Criticality : OSCriticality
        // },
         {  
            $Type : 'UI.DataField',
            // Label : 'PARTNER_GUID_NODE_KEY',
            Value : PARTNER_GUID_NODE_KEY,}   
    ],

    UI.HeaderInfo : {
        TypeName : 'Purchase Order',
        TypeNamePlural : 'Purchase Orders',
        Title : { $Type : 'UI.DataField', Value : PO_ID },
        Description : { $Type : 'UI.DataField', Value : PARTNER_GUID.COMPANY_NAME },
        TypeImageUrl : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSD6zmCH6U9VG5hMaCnMRk7XBbNHMuyPMmucF6RaUdE6w&s=10',
    },


    UI.Facets : [
        {
            $Type : 'UI.CollectionFacet',
            Label : 'General Information',
            Facets : [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'More Details',
                    Target : '@UI.FieldGroup#MoreDetails',
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Price Details',
                    Target : '@UI.FieldGroup#PriceDetails'
                }
            ],
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Purchase Items',
            Target: 'ITEMS/@UI.LineItem'
        }
    ],

    UI.FieldGroup #MoreDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : PO_ID,
            },
            {
                $Type : 'UI.DataField',
                Value : PARTNER_GUID_NODE_KEY,
            },
            // {
            //     $Type : 'UI.DataField',
            //     Value : LIFECYCLE_STATUS,
            //     Criticality : LSCriticality
            // },
            // {
            //     $Type : 'UI.DataField',
            //     Value : OVERALL_STATUS,
            //     Criticality : OSCriticality,
            // },
        ],
    },

UI.FieldGroup #PriceDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : GROSS_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Value : NET_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Value : TAX_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Value : CURRENCY,
            }
            
        ],
    },
);

annotate CatalogService.POItems with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : PO_ITEMS_POS,
        },
        {
            $Type : 'UI.DataField',
            Value : PRODUCT_GUID_NODE_KEY,
        },
        {
            $Type : 'UI.DataField',
            Value : PRODUCT_GUID.DESCRIPTION,
        },
        {
            $Type : 'UI.DataField',
            Value : GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : CURRENCY_code,
        }
    ],

    UI.HeaderInfo : {
        TypeName : 'Purchase Item',
        TypeNamePlural : 'Purchase Items',
        Title : { $Type : 'UI.DataField', Value : PO_ITEMS_POS },
        Description : { $Type : 'UI.DataField', Value : PRODUCT_GUID.DESCRIPTION },
        TypeImageUrl : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSD6zmCH6U9VG5hMaCnMRk7XBbNHMuyPMmucF6RaUdE6w&s=10',
    },

    UI.Facets: [
        {
            $Type : 'UI.CollectionFacet',
            Label : 'General Information',
            Facets : [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'More Details',
                    Target : '@UI.FieldGroup#MoreDetails',
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Price Details',
                    Target : '@UI.FieldGroup#PriceDetails'
                }
            ],
        }
    ],

    UI.FieldGroup #MoreDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : PO_ITEMS_POS,
            },
            {
                $Type : 'UI.DataField',
                Value : PRODUCT_GUID_NODE_KEY,
            },
            {
                $Type : 'UI.DataField',
                Value : PRODUCT_GUID.DESCRIPTION,
            }
        ],
    },
    
    UI.FieldGroup #PriceDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : GROSS_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Value : CURRENCY_code,
            }
        ],
    },
);


