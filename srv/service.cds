using { BusinessPartnerA2X } from './external/BusinessPartnerA2X.cds';

using { Management as my } from '../db/schema.cds';

@path : '/service/ManagementService'
service ManagementService
{
    annotate Mitigations with @restrict :
    [
        { grant : [ '*' ], to : [ 'RIskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    annotate Risk with @restrict :
    [
        { grant : [ '*' ], to : [ 'RIskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    @odata.draft.enabled
    entity Risk as
        projection on my.Risk;

    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations
        {
            *,
            risks as Risk
        }
        excluding
        {
            risks
        };

    entity A_BusinessPartner as
        projection on BusinessPartnerA2X.A_BusinessPartner
        {
            BusinessPartner,
            Customer,
            Supplier,
            BusinessPartnerCategory,
            BusinessPartnerFullName,
            BusinessPartnerIsBlocked
        };
}

annotate ManagementService with @requires :
[
    'authenticated-user',
    'RiskViewer',
    'RIskManager'
];
