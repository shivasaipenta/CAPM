namespace pocap.db;

using {pocapp.common as c} from './common';
using {cuid,Currency} from '@sap/cds/common';

context master {

    entity businesspartner {
        key NODE_KEY     : c.Guid @(title:'{i18n>NODE_KEY}');
            BP_ROLE      : String(2) @(title:'{i18n>BP_ROLE}');
            EMAIL        : c.email @(title:'{i18n>EMAIL}');
            MOBILE       : c.phoneNumber @(title:'{i18n>MOBILE}');
            FAX          : String(32) @(title:'{i18n>FAX}');
            WEB          : String(111) @(title:'{i18n>WEB}');
            BP_ID        : String(32) @(title:'{i18n>BP_ID}');
            COMPANY_NAME : String(250) @(title:'{i18n>COMPANY_NAME}');
            ADDRESS_GUID : Association to address @(title:'{i18n>ADDRESS_GUID}');
    }

    entity address {
        key NODE_KEY        : c.Guid @(title:'{i18n>NODE_KEY}');
            CITY            : String(111) @(title:'{i18n>CITY}');
            POSTAL          : String(12) @(title:'{i18n>POSTAL}');
            BUILDING        : String(111) @(title:'{i18n>BUILDING}');
            STREET          : String(44) @(title:'{i18n>STREET}');
            COUNTRY         : String(44) @(title:'{i18n>COUNTRY}');
            ADDRESS_TYPE    : String(44) @(title:'{i18n>ADDRESS_TYPE}');
            VAL_START       : Date @(title:'{i18n>VAL_START}');
            VAL_END         : Date @(title:'{i18n>VAL_END}');
            LATITUDE        : Decimal @(title:'{i18n>LATITUDE}');
            LONGITUDE       : Decimal @(title:'{i18n>LONGITUDE}');
            businesspartner : Association to one businesspartner
                                  on businesspartner.ADDRESS_GUID = $self
                                  @(title:'{i18n>businesspartner}');
    }

    entity product {
        key NODE_KEY       : c.Guid @(title:'{i18n>NODE_KEY}');
            PRODUCT_ID     : String(28) @(title:'{i18n>PRODUCT_ID}');
            TYPE_CODE      : String(2) @(title:'{i18n>TYPE_CODE}');
            CATEGORY       : String(32) @(title:'{i18n>CATEGORY}');
            DESCRIPTION    : String(255) @(title:'{i18n>DESCRIPTION}');
            TAX_TARIF_CODE : Integer @(title:'{i18n>TAX_TARIF_CODE}');
            MEASURE_UNIT   : String(2) @(title:'{i18n>MEASURE_UNIT}');
            WEIGHT_MEASURE : Decimal(5, 2) @(title:'{i18n>WEIGHT_MEASURE}');
            WEIGHT_UNIT    : String(2) @(title:'{i18n>WEIGHT_UNIT}');
            CURRENCY_CODE  : String(4) @(title:'{i18n>CURRENCY_CODE}');
            PRICE          : Decimal(15, 2) @(title:'{i18n>PRICE}');
            WIDTH          : Decimal(5, 2) @(title:'{i18n>WIDTH}');
            DEPTH          : Decimal(5, 2) @(title:'{i18n>DEPTH}');
            HEIGHT         : Decimal(5, 2) @(title:'{i18n>HEIGHT}');
            DIM_UNIT       : String(2) @(title:'{i18n>DIM_UNIT}');
            SUPPLIER_GUID  : Association to master.businesspartner @(title:'{i18n>SUPPLIER_GUID}');
    }

    entity employees : cuid {
        nameFirst     : String(40) @(title:'{i18n>nameFirst}');
        nameMiddle    : String(40) @(title:'{i18n>nameMiddle}');
        nameLast      : String(40) @(title:'{i18n>nameLast}');
        nameInitials  : String(40) @(title:'{i18n>nameInitials}');
        gender        : c.Gender  @(title:'{i18n>gender}');
        language      : String(2) @(title:'{i18n>language}');
        phone         : c.phoneNumber @(title:'{i18n>phone}');
        email         : c.email @(title:'{i18n>email}');
        Currency      : Currency @(title:'{i18n>Currency}');
        loginName     : String(15) @(title:'{i18n>loginName}');
        salaryAmount  : c.amountT @(title:'{i18n>salaryAmount}');
        accountNumber : String(16) @(title:'{i18n>accountNumber}');
        bankId        : String(12) @(title:'{i18n>bankId}');
        bankName      : String(64) @(title:'{i18n>bankName}');
    }

    entity student {
        key id : String(32) @(title:'{i18n>id}');
            name : String(40) @(title:'{i18n>name}');
            class : Int16 @(title:'{i18n>class}');
    }

}

context transaction {

    entity purchaseorder : c.Amount {
        key NODE_KEY         : c.Guid @(title:'{i18n>NODE_KEY}');
            PO_ID            : String(40) @(title:'{i18n>PO_ID}');
            PARTNER_GUID     : Association to master.businesspartner @(title:'{i18n>PARTNER_GUID}');
            LIFECYCLE_STATUS : String(1) @(title:'{i18n>LIFECYCLE_STATUS}');
            OVERALL_STATUS   : String(1) @(title:'{i18n>OVERALL_STATUS}');
            ITEMS            : Composition of many purchaseitems on ITEMS.PARENT_KEY = $self @(title:'{i18n>ITEMS}');
    }

    entity purchaseitems : c.Amount {
        key NODE_KEY     : c.Guid @(title:'{i18n>NODE_KEY}');
            PARENT_KEY   : Association to purchaseorder @(title:'{i18n>PARENT_KEY}');
            PO_ITEMS_POS : Int16 @(title:'{i18n>PO_ITEMS_POS}');
            PRODUCT_GUID : Association to master.product @(title:'{i18n>PRODUCT_GUID}');
    }

}