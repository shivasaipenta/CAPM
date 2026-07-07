namespace pocapp.common;

using { Currency } from '@sap/cds/common';

type Guid: String(32);
type phoneNumber: String(30);
type email: String(255);

type Gender: String(1) enum {
    male = 'M';
    female = 'F';
    undiclosed = 'U';
}

type amountT: Decimal(10,2) @(
    Semantics.amount.currencyCode: 'CURRENCY',
    sap.unit : 'CURRENCY'
);

aspect Amount {
    CURRENCY     : Currency @Common.Label: '{i18n>CURRENCY}';
    GROSS_AMOUNT : amountT  @Common.Label: '{i18n>GROSS_AMOUNT}';
    NET_AMOUNT   : amountT  @Common.Label: '{i18n>NET_AMOUNT}';
    TAX_AMOUNT   : amountT  @Common.Label: '{i18n>TAX_AMOUNT}';
}

aspect Address {
    street   : Guid       @Common.Label: '{i18n>street}';
    landmark : String(40) @Common.Label: '{i18n>landmark}';
    country  : String(2)  @Common.Label: '{i18n>country}';
    city     : String(50) @Common.Label: '{i18n>city}';
}