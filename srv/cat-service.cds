using {
    pocap.db.master      as master,
    pocap.db.transaction as transaction
} from '../db/datamodel';

using {pocapp.common as c} from '../db/common';
using {Currency} from '@sap/cds/common';


service CatalogService @(path: '/catalogservice', requires:'authenticated-user') {

    entity BusinessPartnerService as projection on master.businesspartner;

    entity ProductInformation     as projection on master.product;

    @Capabilities: {
        InsertRestrictions: {
            $Type     : 'Capabilities.InsertRestrictionsType',
            Insertable: true
        },
        UpdateRestrictions: {
            $Type    : 'Capabilities.UpdateRestrictionsType',
            Updatable: true
        },
        DeleteRestrictions: {
            $Type    : 'Capabilities.DeleteRestrictionsType',
            Deletable: false
        }
    }
    entity EmployeeDetails @(restrict:[
        {
           grant:['READ'], to:'Viewer', where:'bankname = $user.bankname'
        },
        {
            grant:['WRITE'], to:'Admin'
        }
    ])  as projection on master.employees;

    @readonly
    entity AddressInfo @(restrict:[
        {
           grant:['READ'], to:'Viewer', where:'COUNTRY = $user.my.country'
        },
        {
            grant:['WRITE'], to:'Admin'
        }
    ])            as projection on master.address;

    entity PODetails @(odata.draft.enabled: true)       as
        projection on transaction.purchaseorder {
            *,
            // case OVERALL_STATUS
            //     when 'N' then 'New'
            //     when 'P' then 'Paid'
            //     when 'B' then 'Blocked'
            //     when 'R' then 'Returned'
            //     else 'Delivered'
            // end as Overall_status :String(10) @(title:'{i18n>OVERALL_STATUS}'),
            // case OVERALL_STATUS
            //     when 'N' then 0
            //     when 'P' then 1
            //     when 'B' then 2
            //     when 'R' then 1
            //     else 3
            // end as OSCriticality :Integer,
            // ITEMS : redirected to POItems
        }
        actions {
            @cds.odata.bindingparameter.name:'_priceHike'
            @Common.SideEffects: {
                TargetProperties:[
                    '_priceHike/GROSS_AMOUNT'
                ]
            }
            action   increasedPrice() returns array of PODetails;
            function largestOrder()   returns array of PODetails;
        };

    entity POItems      as projection on transaction.purchaseitems;

                        action createEmployee(
                        nameFirst: String(40),
                          nameMiddle: String(40),
                          nameLast: String(40),
                          nameInitials: String(40),
                          gender: c.Gender,
                          language: String(2),
                          phone: c.phoneNumber,
                          email: c.email,
                          loginName: String(15),
                          salaryAmount: c.amountT,
                          accountNumber: String(16),
                          bankId: String(12),
                          bankName: String(64)) returns EmployeeDetails;


            /* action createEmployee(
                input : EmployeeDetails
            )

            OR

            type employeeType{
                    nameFirst     : String(40),
                nameMiddle    : String(40),
                nameLast      : String(40),
                nameInitials  : String(40),
                gender        : c.Gender,
                language      : String(2),
                phone         : c.phoneNumber,
                email         : c.email,
                Currency      : Currency,
                loginName     : String(15),
                salaryAmount  : c.amountT,
                accountNumber : String(16),
                bankId        : String(12),
                bankName      : String(64)
                }
                action createEmployee( input : employeeType) returns EmployeeDetails;

            */

        function getProducts( CurrencyCode: String(3) ) returns ProductInformation;
}
